"""Run with python tests/check.py from the repository root."""
import sys
from pathlib import Path
import xml.etree.ElementTree as ET

sys.path.insert(0, ".tools")
from lupa.lua53 import LuaRuntime

src = Path("src")
manifest = ET.parse(src / "BeliefFinder.modinfo")
assert manifest.getroot().get("id") == "a6bf87cd-56cb-4ee1-8f47-8e10f7749362"
assert manifest.findtext("./Properties/AffectsSavedGames") == "0"
assert manifest.findtext("./Properties/Authors") == "Venari"
actions = manifest.findall("./InGameActions/*")
assert sorted(a.tag for a in actions) == ["ImportFiles", "ReplaceUIScript", "ReplaceUIScript", "UpdateText"]
assert {a.findtext("Properties/LuaContext"): a.findtext("Properties/LuaReplace")
        for a in actions if a.tag == "ReplaceUIScript"} == {
    "PantheonChooser": "BF_Pantheon.lua", "ReligionScreen": "BF_Religion.lua"}
files = {f.text for f in manifest.findall("./Files/File")}
assert files == {p.name for p in src.glob("BF_*")}
assert files == {f.text for f in manifest.findall("./InGameActions/*/File")}
assert manifest.findtext(".//LuaReplace") in files
lua = LuaRuntime()
for p in src.glob("*.xml"):
    ET.parse(p)
for p in src.glob("*.lua"):
    lua.compile(p.read_text(encoding="utf8"))
lua.execute("Locale={ToLower=string.lower, Lookup=function(x) return x end}")
lua.execute((src / "BF_Search.lua").read_text())
lua.execute("""
GameInfo={Beliefs={A={Name="Sun",Description="[COLOR_X]Desert[ENDCOLOR] +2 [ICON_Faith] 10%"}}}
GameInfo.Beliefs.A.BeliefClassType="sample"
local row=BF.index({"A"})[1]
assert(BF.matches(row,"sun FAITH desert 10%"))
assert(BF.matches(row,"") and not BF.matches(row,"sun food"))
assert(not BF.matches(row,"color") and not BF.matches(row,".*"))
""")
print("Manifest, XML, Lua 5.3 compilation and search passed")

# Run just the installed population routine in memory with mocked dependencies.
import re
game = Path("G:/SteamLibrary/steamapps/common/Sid Meier's Civilization VI")
screen = (game / "Base/Assets/UI/ReligionScreen.lua").read_text(encoding="utf-8-sig")
routine = screen[screen.index("function PopulateAvailableBeliefs("):screen.index("function OnBeliefSelected(")]
lua.execute(re.sub(r"\s*:\s*(string|table|boolean)\b", "", routine))
chooser = (game / "Base/Assets/UI/Choosers/PantheonChooser.lua").read_text(encoding="utf-8-sig")
def native(start, end):
    body = chooser[chooser.index("function " + start + "("):chooser.index("function " + end + "(")]
    return re.sub(r"\s*:\s*(string|table|boolean)\b", "", body)

lua.globals().chooser_routines = native("Realize", "SetBeliefIcon") + native("OnBeliefSelected", "ConfirmPantheon")
lua.execute(Path("tests/screen.lua").read_text())
print("Installed population routine with mock controls passed")

# Check declarations and IDs separately from the mock's permissive controls.
assert {e.text for e in manifest.findall(".//LuaContext")} == {"ReligionScreen", "PantheonChooser"}
assert all(e.text in files for e in manifest.findall(".//LuaReplace"))
panel = ET.parse(src / "BF_Panel.xml")
field = panel.find(".//EditBox[@ID='Query']")
assert field.get("Offset") == "30,0" and field.get("Size") == "270,26" and field.get("Width") == "270"
ids = [e.get("ID") for e in panel.iter() if e.get("ID")]
assert len(ids) == len(set(ids))
refs = set(re.findall(r"Controls\.(\w+)", (src / "BF_Panel.lua").read_text()))
assert refs | {f"Choice{i}" for i in range(1, 9)} == set(ids)
texts = [r.get("Tag") for r in ET.parse(src / "BF_Text.xml").iter("Row")]
assert len(set(texts)) == len(texts)
for name in ("BF_Panel.xml", "BF_Panel.lua"):
    assert set(re.findall(r"LOC_BF_[A-Z][A-Z_]*", (src / name).read_text())) <= set(texts)
assert {"LOC_BF_" + k for k in lua.globals().BF.categories.values()} <= set(texts)
for name, xml in (("Religion", "ReligionScreen"), ("Pantheon", "Choosers/PantheonChooser")):
    layout = (game / f"Base/Assets/UI/{xml}.xml").read_text(encoding="utf-8-sig")
    refs = set(re.findall(r"Controls\.(\w+)", (src / f"BF_{name}.lua").read_text()))
    assert refs <= set(re.findall(r'ID="(\w+)"', layout))
    assert re.search(r'<GridButton\s+ID="BeliefButton"[^>]*>\s*<Image ID="BeliefIcon"', layout)
lua.execute("""
local grouped = {
    {name="Z",group=1,original=1},{name="B",group=1,original=2},
    {name="A",group=3,original=3},{name="A",group=3,original=4}
}
BF.sort(grouped,1)
assert(grouped[1].original==2 and grouped[3].original==3)
BF.sort(grouped,-1)
assert(grouped[1].original==1 and grouped[4].original==4)
local unknown={{kind="new",description="opaque"}}
assert(BF.classify(unknown)[1]=="OTHER" and BF.matches(unknown[1],""))
""")
print("Native template IDs, localized keys, grouped sorting and unknowns passed")
