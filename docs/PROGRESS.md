# Development progress

## Current state

v0.4.0 is packaged and installed in the verified redirected Documents Mods folder. The current ZIP, source and installed files match byte for byte. Four development ZIPs are under dist. The latest has both screen adapters. No remote or publication. Attended testing is underway.

## Completed

- Verified Steam build 26595377, executable 1.0.12.74 (1331792), the Workshop manifests, UI templates, schemas and redirected Documents. Initialized local Git.
- v0.1.0 introduced live localized ReligionScreen search and packaging. v0.2.0 added class-preserving sorting and reset. v0.3.0 added data-driven topic filters. v0.4.0 added the separate PantheonChooser notification and launch bar path.
- XML, manifest file coverage, localized keys, installed control IDs and Lua 5.3 compilation passed. Mock tests ran installed population routines and chooser selection and cancellation with stand-in controls. Search, zero results, sorting, reset, combined filters and unknown fallback passed.
- Offline catalog tests passed on 60 base rows and 98 combined rows, including direct evidence checks with English hints disabled. The English runs found 21 and 22 topics respectively, with one and two unclassified rows. These are snapshot results.
- Existing database localization duplicate errors predate deployment.

## Attended testing · 2026-12-21

- The player enabled the mod and reached the map with all three target mods active. Modding.log recorded the imports, localization and both UI replacement actions.
- The player saved and quicksaved before opening the pantheon drawer. Screenshots show 37 of 37 beliefs initially and Dance of the Aurora alone at 1 of 37 after a mixed-case search. The player confirmed live updates and reported appropriate results for culture, faith, tile and military. No new entries appeared in Lua.log, Database.log or Modding.log during those searches.

- The player confirmed multi-term searches including reversed word order and combined name and description terms. The screenshot showed “No beliefs match” with an empty list. Clear restored all 37 beliefs. All three logs remained unchanged.

- The player confirmed A–Z, Z–A and restoration of game order, each with 37 of 37 beliefs. The A–Z screenshot shows Religion Expanded entries including Animal Worship and Desert Miracles. All three logs remained unchanged.

- The filter panel opened at 37 of 37 with eight topics and Next 1/3. Faint overlapping text was absent from the next screenshot.
- Faith alone displayed a checkmark and 13 of 37. All 13 visible descriptions mention Faith. This checks relevance of returned rows only. All three logs remained unchanged.

- Faith and Terrain together showed both checkmarks and exactly 3 of 37 results, Dance of the Aurora, Desert Folklore and Desert Miracles. All three logs remained unchanged.

- With Faith and Terrain active, searching for desert returned Desert Folklore and Desert Miracles (2 of 37). Clear restored 3 of 37 and kept both filters. The player confirmed Reset restored defaults. All three logs remained unchanged.

- The three pages displayed 8, 8 and 5 topics. Labels fit at the tested resolution and the count stayed at 37 of 37. The player confirmed Next 3/3 returned to page 1. All three logs remained unchanged.

- Details restored the native header and retained the filtered list. The player confirmed that returning preserved the tundra search and both matches. Other / unclassified also retained Religious Settlements and Sacred Emissaries in Details. All three logs remained unchanged.

- The selection screenshot confirmed Dance of the Aurora highlighted with its matching icon and description, both tundra results retained, finder controls hidden and native Found This Pantheon and Reselect Pantheon buttons visible. Logs were unchanged at the selection checkpoint.

- Reselect Pantheon restored the finder with tundra preserved, 2 of 37 results and neither row highlighted. All three logs remained unchanged.

- The player confirmed Dance of the Aurora after reselecting. My Pantheon showed the correct name and tundra adjacency effect with no finder overlay. Lua, Modding and Database logs remained unchanged through confirmation.

- The player saved before Great Prophet activation. The founding screen opened with 18 of 18 beliefs in two columns, an empty pending area and Dance of the Aurora visible. No new Lua errors. Modding and Database logs were unchanged.

- Follower searches passed, including multi-term and zero results. Housing showed Holy Sanctuaries and Feed the World side by side (2 of 18). Clear restored 18. All three logs remained unchanged.

- The Housing filter with Name A–Z showed Feed the World followed by Holy Sanctuaries (2 of 18). The player confirmed Reset restored all 18. All three logs remained unchanged.

- Feed the World appeared in the pending area without overlap. The query cleared, Game order and Filters (0) were visible, and the list changed to 48 of 48 with worship beliefs visible. Dance of the Aurora remained visible. All three logs were unchanged.

- Feed the World remained pending during searches. Feed the World, Warrior Monks and Holy Sanctuaries returned no matches. Cathedral and faith returned expected results. Clear restored 48 of 48. All three logs remained unchanged.

- Removing Feed the World restored all 18 follower choices. The screenshot shows the pending area empty and Feed the World available again as the sole result for feed. All three logs remained unchanged.

- The founding confirmation screen showed Feed the World, Tithe and Dance of the Aurora, the selected religion and all three native buttons. Finder controls were hidden. No new log entries. The religion is still unconfirmed.

- Reselect Beliefs cleared both pending choices and restored 18 of 18 followers, an empty query, Filters (0) and Game order. Dance of the Aurora remained visible. All three logs were unchanged.

- The player founded the religion. The overview showed Feed the World, Tithe, Dance of the Aurora and two locked slots with no finder overlay. All three logs remained unchanged.

## Attended testing · 2026-12-22

- After two Apostle evangelizations the add-beliefs layout opened at 30 of 30. Feed the World, Tithe and Dance of the Aurora remained visible. No Lua errors. All four mod actions applied. Startup XML warnings referenced other content and duplicate localization keys persisted.
- Both offline suites passed. The current cache already has 103 beliefs including Religion Expanded, so both catalog passes cover the same 103 distinct types. Neither is a clean vanilla comparison. The cache contains 16 worship and 16 enhancer types before eligibility checks.

- Selecting Mosque narrowed 30 choices to 16, matching the cached enhancer count. The visible rows are enhancers. The query cleared, Filters (0) and Game order returned, and the upper scrollbar showed Tithe and Mosque at the bottom. All three logs were unchanged.

- The player verified Feed the World by scrolling and found no matches for mosque after selecting it. The confirmation screen showed Mosque, Holy Order and Dance of the Aurora with the finder hidden and native Reselect Belief and Confirm buttons visible.
- After confirmation the overview showed Feed the World, Tithe, Mosque, Holy Order and Dance of the Aurora. No locked slots or finder overlay remained. All three logs were unchanged through confirmation.

- BeliefFinder-Test-Completed reloaded with all four BF actions applied. The overview retained the religion, four beliefs and pantheon without a finder overlay. No BF-specific errors. Earlier mod browser, DLC XML and localization issues recurred.

- BeliefFinder-Test-Completed loaded with only Belief Finder disabled. The latest Modding.log listed its four actions only in the previously applied set, absent from target actions and component application. The player confirmed all four beliefs and the pantheon persisted. No automatic reactivation on this load.

- The disabled Evangelize load applied 352 components with no BF actions. The screenshot shows the original chooser without finder controls. After re-enabling, the reported BeliefFinder-Test-WithoutMod load applied 356 components including all four BF actions. The completed religion retained all four beliefs and the pantheon. The Lua and Database log timestamps predated this last load, so activation was verified from Modding.log.

- On the re-enabled Evangelize checkpoint, Details and return preserved faith, Name A–Z and 18 of 30 results. All four actions applied. No finder-specific errors appeared. The known pencil overlap is visible here too.

- The player reported that reopening the Evangelize screen restored all 30 choices, cleared the query and restored Game order while retaining Feed the World and Tithe. All three logs were unchanged.

- Reselect Belief removed both pending additions, Mosque and Holy Order. The screenshot confirms 30 of 30 choices, an empty query, Game order, Filters (0), Feed the World, Tithe and Dance of the Aurora. No new log entries. This completes the core combined-mod run across the three selection layouts.

## Follow-up items from attended testing

- Visual defect confirmed in the housing screenshot. The pencil overlaps the start of typed text. In BF_Panel.xml reserve space to the left of the text and caret and reduce the edit width accordingly. Retest both screens with short and long queries.
- Future feature request. Show Religious Settlements availability directly on the default pantheon screen without scrolling or searching. Use native eligibility, distinguish unavailable from missing in the ruleset, and preserve normal selection and confirmation. Consider a configurable favorite to avoid hardcoding a belief in the finder.

## Next steps and blockers

Next address the pencil overlap, then retest with the saved checkpoints at different resolutions and UI scales. The baseline without other mods remains pending. Do not launch unattended. Review compatibility and licensing before any separately authorized publication.
