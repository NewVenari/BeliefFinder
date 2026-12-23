# Belief Finder

A UI-only Civilization VI mod for searching, filtering and sorting the beliefs the game offers. Targets Windows 11, Steam and Gathering Storm 1.0.12.74. **v0.5.0 is ready for attended testing.** The previous build passed the core selection and save tests with all three target mods.

## Installation

With the game closed, extract the contents of `BeliefFinder-0.5.0.zip` into a dedicated `Belief Finder` folder under Windows Documents → My Games → Sid Meier's Civilization VI → Mods. Use the Windows Documents location even if redirected to OneDrive. The folder should directly contain `BeliefFinder.modinfo`. Install only one version. Open Additional Content → Mods and enable Belief Finder. To revert, disable it there. The mod needs no separate runtime or configuration changes.

## Using it

- The pantheon panel shows **Religious Settlements** availability before filtering. When available, click it to clear topic filters and fill the search box. Choose the matching row yourself. Unavailable means the game excluded it. Not in game means its usual name key was absent from the pantheon catalog.
- In **Details**, the Belief Finder button shows **Filtered** and the result count when search or topics are active. Hover to review active topics and search status. Click to return with the same results.

- Open the pantheon notification or choose beliefs while founding or enhancing a religion. Type part of a localized name or description. All space-separated terms must occur somewhere in the entry, in any order. Try `desert faith`. Terms are literal substrings.
- **Clear** removes the text. **Filters** shows available topics. Select several to require all of them. **Next** cycles pages. **Done** returns to search. Hover over Filters to review active topics. Tags can describe conditions as well as bonuses. Other includes unclassified entries.
- Click **Game order** to cycle through A–Z, Z–A and original order within classes. **Reset** clears everything. **Details** shows the underlying panel. Click **Belief Finder** to return.
- Choose a row and use the game's own confirmation or cancellation controls. The pantheon drawer hides the tools during confirmation. A fresh list resets the query, topics and sort so an earlier search cannot conceal the next required class. Claimed beliefs are excluded by the game.

## Build from source

From the project root in PowerShell 7 run `./Build.ps1` to make the ZIP in `dist`. Run `./Build.ps1 -Deploy` to also install into the resolved Documents folder. The script requires the existing Mods directory, checks the mod ID and files before updating, and verifies copied bytes. It refuses links, unexpected contents and running game processes. Keep edits in source because updates replace known runtime files. No administrator privileges are required.

For optional offline tests install Lupa locally with `python -m pip install --target .tools --only-binary=:all: lupa==2.9`. Run `python tests/check.py` and `python tests/catalog.py`. The tests use the target Steam library on G, the local debug caches and Workshop item 1178185727. Adjust test paths for another installation. No game files are included.

Read the [integration notes](docs/Compatibility.md), [manual test plan](docs/Testing.md), [development status](docs/PROGRESS.md) and [changelog](CHANGELOG.md). Original code is under the [MIT license](LICENSE). This unofficial project requires a separately installed game.
