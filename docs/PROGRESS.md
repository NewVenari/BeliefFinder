# Development progress

## Current state

v0.4.0 is packaged and installed in the verified redirected Documents Mods folder. The current ZIP, source and installed files match byte for byte. Four historical and current development ZIPs are under dist. The latest has both screen adapters. No remote or publication. No game launch or attended results.

## Completed

- Verified Steam build 26595377, executable 1.0.12.74 (1331792), the Workshop manifests, UI templates, schemas and redirected Documents. Initialized local Git.
- v0.1.0 introduced live localized ReligionScreen search and packaging. v0.2.0 added class-preserving sorting and reset. v0.3.0 added data-driven topic filters. v0.4.0 added the separate PantheonChooser notification and launch bar path.
- XML, manifest file coverage, localized keys, installed control IDs and Lua 5.3 compilation passed. Mock tests ran installed population routines and chooser selection and cancellation with stand-in controls. Search, zero results, sorting, reset, combined filters and unknown fallback passed.
- Offline catalog tests passed on 60 base rows and 98 combined rows, including direct evidence checks with English hints disabled. The English runs found 21 and 22 topics respectively, with one and two unclassified rows. These are snapshot results.
- Earlier Lua and modding logs had no Belief Finder entries. Existing database localization duplicate errors predate deployment. Fresh logs require an attended launch.

## Next steps and blockers

No outstanding file access blocker. Attended testing is the next step. Follow Testing.md, starting with Additional Content discovery, both panel layouts and a filtered confirmation. Verify the required mods together, save loading and scaling. Record results before describing the build as game-tested. Do not launch unattended. Review compatibility and licensing before any separately authorized publication.
