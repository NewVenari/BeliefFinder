"""Run with python tests/check.py from the repository root."""
import sys
from pathlib import Path
import xml.etree.ElementTree as ET

sys.path.insert(0, ".tools")
from lupa.lua53 import LuaRuntime

src = Path("src")
manifest = ET.parse(src / "BeliefFinder.modinfo")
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
lua.execute(Path("tests/screen.lua").read_text())
print("Installed population routine with mock controls passed")
