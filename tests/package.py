"""Verify the local player ZIP from the project root without extracting files."""
from hashlib import sha256
from pathlib import Path
from xml.etree import ElementTree
from zipfile import ZipFile

manifest = Path("src/BeliefFinder.modinfo")
root = ElementTree.parse(manifest).getroot()
assert root.get("version") == "6", "Update the release check for the new revision"
archive = Path("dist/BeliefFinder-1.0.0.zip")
expected = [manifest, Path("LICENSE")]
expected.extend(manifest.parent / f.text for f in root.findall("Files/File"))
assert len(expected) == len({p.name.lower() for p in expected})
with ZipFile(archive) as package:
    assert sorted(package.namelist()) == sorted(p.name for p in expected)
    for path in expected:
        assert package.read(path.name) == path.read_bytes(), path
        print(path.name, "verified")
print(sha256(archive.read_bytes()).hexdigest(), archive.name)
