"""Exercise the real Lua classifier against local data without writing to game files."""
from pathlib import Path
import sqlite3
import sys

sys.path.insert(0, ".tools")
from lupa.lua53 import LuaRuntime

cache = Path.home() / "AppData/Local/Firaxis Games/Sid Meier's Civilization VI/Cache"
mod = Path("G:/SteamLibrary/steamapps/workshop/content/289070/1178185727/Core")
tables = ("Beliefs", "BeliefModifiers", "Modifiers", "ModifierArguments",
          "RequirementSetRequirements", "Requirements", "RequirementArguments")
db = sqlite3.connect(":memory:")
db.row_factory = sqlite3.Row


def snapshot(name):
    uri = (cache / ("Debug" + name + ".sqlite")).as_uri()
    return sqlite3.connect(uri + "?mode=ro&immutable=1", uri=True)


with snapshot("Gameplay") as game:
    for table in tables + ("Types", "RequirementSets"):
        rows = game.execute("SELECT * FROM " + table)
        fields = ", ".join('"' + col[0] + '"' for col in rows.description)
        db.execute(f"CREATE TABLE {table} ({fields})")
        params = ",".join("?" for _ in rows.description)
        db.executemany(f"INSERT INTO {table} VALUES ({params})", rows)

db.execute("CREATE TABLE LocalizedText(Language, Tag PRIMARY KEY, Text)")
with snapshot("Localization") as loc:
    db.executemany("INSERT OR REPLACE INTO LocalizedText VALUES (?,?,?)", loc.execute(
        "SELECT Language, Tag, Text FROM LocalizedText WHERE Language='en_US' AND Tag LIKE 'LOC_BELIEF_%'"))


def check(expanded):
    lua = LuaRuntime()
    lua.execute("""
        GameInfo={}
        Locale={ToLower=string.lower,GetCurrentLanguage=function() return {Type=lang} end}
        Locale.Lookup=function(tag) return translations[tag] or tag end
        function iterator(t)
            return setmetatable(t,{__call=function()
                local key
                return function()
                    local value
                    key,value=next(t,key)
                    return value
                end
            end})
        end
    """)
    g = lua.globals()
    for table in tables:
        data = [dict(row) for row in db.execute("SELECT * FROM " + table)]
        if table == "Beliefs":
            data = {row["BeliefType"]: row for row in data}
            g.kinds = lua.table_from(list(data))
        g.GameInfo[table] = g.iterator(lua.table_from(data, recursive=True))
    g.translations = lua.table_from(dict(db.execute("SELECT Tag,Text FROM LocalizedText WHERE Language='en_US'")))
    for name in ("Search", "Filters"):
        lua.execute(Path(f"src/BF_{name}.lua").read_text(encoding="utf8"))
    g.expanded = expanded
    lua.execute("""
        lang="data-only"
        local rows=BF.index(kinds)
        local key="LOC_BELIEF_RELIGIOUS_SETTLEMENTS_NAME"
        assert(BF.featuredPantheon(rows,key)==true)
        assert(BF.featuredPantheon({},key)==false)
        local function find(key)
            for _,r in ipairs(rows) do if r.kind==key then return r end end
            error(key)
        end
        BF.classify(rows)
        local base=find("BELIEF_DESERT_FOLKLORE")
        assert(base.tags.FAITH and base.tags.TERRAIN)
        assert(BF.matches(base,"desert FAITH"))
        if expanded then
            local tundra=find("BELIEF_P0K_TUNDRA_SPIRITS")
            assert(tundra.tags.CULTURE and tundra.tags.TERRAIN)
            assert(BF.matches(tundra,"SPIRITS culture",{TERRAIN=true,CULTURE=true}))
            assert(not BF.matches(tundra,"",{FAITH=true}))
            assert(find("BELIEF_P0K_ANIMAL_WORSHIP").tags.IMPROVEMENT)
        end
        lang="en_US"
        local options=BF.classify(rows)
        local unknown=0
        for _,r in ipairs(rows) do
            assert(BF.matches(r,"") and next(r.tags))
            if r.tags.OTHER then unknown=unknown+1 end
        end
        print(#rows,"rows",#options,"topics",unknown,"unclassified")
    """)


check(False)
# Accept only data operations in this isolated, disposable schema.
allowed = (sqlite3.SQLITE_INSERT, sqlite3.SQLITE_READ, sqlite3.SQLITE_SELECT,
           sqlite3.SQLITE_TRANSACTION, sqlite3.SQLITE_UPDATE, sqlite3.SQLITE_DELETE)
db.set_authorizer(lambda op, *args: sqlite3.SQLITE_OK if op in allowed else sqlite3.SQLITE_DENY)
for name in ("Pantheons", "Follower_Beliefs", "Enhancer_Beliefs", "Founder_Beliefs", "Worship_Beliefs"):
    db.executescript((mod / "Gameplay" / (name + ".sql")).read_text(encoding="utf-8-sig"))
db.executescript((mod / "Localisation/Religion_Text.sql").read_text(encoding="utf-8-sig"))
check(True)
