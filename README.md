# Belief Finder

**v1.0.0 by Venari** · Civilization VI · Windows · Steam · Gathering Storm

Find a pantheon, found a religion or evangelize a belief without scrolling through every option. Type `desert faith` to find beliefs that mention both, or combine **Faith** and **Terrain** to browse by topic. Civilization VI still decides which beliefs you can choose and handles every confirmation.

## Installation

**Steam Workshop** — [Open Belief Finder on the Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3861994922), subscribe and enable it under **Additional Content → Mods**. Use only one installation method.

**Manual installation**

1. Close Civilization VI. Extract `BeliefFinder-1.0.0.zip` into **Documents → My Games → Sid Meier's Civilization VI → Mods → Belief Finder**. Use the Windows Documents location even if redirected to OneDrive.
2. Check that `BeliefFinder.modinfo` sits directly inside **Belief Finder**. Keep one copy. When updating a manual install, move the previous folder outside Mods first. Avoid combining a manual install with a Workshop subscription.
3. Open **Additional Content → Mods**, enable **Belief Finder** and load a game. The controls appear when you have a choice to make.

To uninstall, disable the mod and close the game. Remove only the dedicated manual installation folder or unsubscribe from the Workshop copy. The mod has no required save dependency. Keep any gameplay mods required by your save enabled.

## Using it

- The pantheon panel shows **Religious Settlements** availability before filtering. When available, click it to clear topic filters and fill the search box. Choose the matching row yourself. Unavailable means the game excluded it. Not in game means its usual name key was absent from the pantheon catalog.
- In **Details**, the Belief Finder button shows **Filtered** and the result count when search or topics are active. Hover to review active topics and search status. Click to return with the same results.

- Open the pantheon notification or choose beliefs while founding or enhancing a religion. Type part of a localized name or description. All space-separated terms must occur somewhere in the entry, in any order. Try `desert faith`. Terms are literal substrings.
- **Clear** removes the text. **Filters** shows available topics. Select several to require all of them. **Next** cycles pages. **Done** returns to search. Hover over Filters to review active topics. Tags can describe conditions as well as bonuses. Other includes unclassified entries.
- Click **Game order** to cycle through A–Z, Z–A and original order within classes. **Reset** clears everything. **Details** shows the underlying panel. Click **Belief Finder** to return.
- Choose a row and use the game's own confirmation or cancellation controls. The pantheon drawer hides the tools during confirmation. A fresh list resets the query, topics and sort so an earlier search cannot conceal the next required class. Claimed beliefs are excluded by the game.

## Compatibility

The test target is Windows 11 with Steam Gathering Storm 1.0.12.74. The finder works on its own with official content. Development builds also ran with Better Balanced Starts 2.2.8, Tomatekh's Historical Religions and Religion Expanded together. Other mods that replace the pantheon chooser or religion screen can conflict.

Search uses the game's localized names and descriptions. Finder labels and extra keyword rules are in US English. Up to 24 topics appear depending on the eligible choices. Complex or modded effects can be missed or tagged by a condition. Try **Reset** and a name search if a topic misses an entry.

## Build from source

From the project root in PowerShell 7 run `./Build.ps1` to make the ZIP in `dist`. Run `./Build.ps1 -Deploy` to also install into the resolved Documents folder. The script requires the existing Mods directory, checks the mod ID and files before updating, and verifies copied bytes. It refuses links, unexpected contents and running game processes. Keep edits in source because updates replace known runtime files. No administrator privileges are required.

After building, run `python tests/package.py` to compare each ZIP entry with its source and print the SHA-256 digest. Manifest revisions 1–5 map to 0.N.0. Revision 6 maps to 1.0.0. Update the explicit mapping and package check for each new revision.

For offline tests install Lupa locally with `python -m pip install --target .tools --only-binary=:all: lupa==2.9`. Run `python tests/check.py` and `python tests/catalog.py` from the project root. The tests use the target Steam library on G, the local debug caches and Workshop item 1178185727. Adjust test paths for another installation. No game files are included.

Read the [integration notes](docs/Compatibility.md), [manual test plan](docs/Testing.md), [development status](docs/PROGRESS.md) and [changelog](CHANGELOG.md). Original code is under the [MIT license](LICENSE). This unofficial project requires a separately installed game.
