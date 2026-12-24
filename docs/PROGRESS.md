# Development progress

## Current state

v1.0.0 passed the attended release checks for the tested Windows Gathering Storm configurations. The [Steam Workshop listing](https://steamcommunity.com/sharedfiles/filedetails/?id=3861994922), [GitHub repository](https://github.com/NewVenari/BeliefFinder) and [v1.0.0 release](https://github.com/NewVenari/BeliefFinder/releases/tag/v1.0.0) are public. Signed-out checks verified both links through Steam’s external site notice and the GitHub README. The public release ZIP matched the local package by SHA-256.

Verified unauthenticated access to the repository, README Workshop link, latest release and ZIP. The tag matched release commit e4f2ca5. The downloaded ZIP passed integrity checks and matched the tested 10,054-byte package byte for byte.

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

## v0.5.0 · Attended testing

- Moved the shared edit box past the pencil, added the Religious Settlements availability and search shortcut, and added a filtered count and tooltip to the Details return button.
- Both Python suites passed. Mock controls covered available, excluded and missing states, shortcut safety, filter and query persistence, and normal selection after using the shortcut. The catalog iterator now handles string-keyed beliefs. Both catalog runs contained 103 distinct beliefs. No game launch during development.

- The previous pantheon checkpoint was unavailable. In a new game the drawer showed 36 of 36, red Religious Settlements Unavailable and its hover explanation. All four BF actions applied. No finder errors were observed. The available shortcut still needs a separate in-game case.

- The player confirmed the unavailable shortcut did nothing. Searching religious settlements returned no matches and the red status persisted. The screenshot shows clear spacing between pencil and text in the pantheon drawer. All three logs were unchanged.

- Details showed Filtered 2/36 for desert with Faith and Terrain. The tooltip read “Search active, Faith, Terrain” and both Desert Folklore and Desert Miracles remained visible. All three logs were unchanged.

- The player confirmed return preserved the query and filters. Clear left Filtered 3/36 with Faith and Terrain in the tooltip. Reset restored all 36 and the plain Belief Finder button. All three logs were unchanged.

- Founding screen search for housing showed Holy Sanctuaries and Feed the World (2 of 18), clear pencil spacing and no pantheon shortcut. Details showed Filtered 2/18 and Search active with the religion name readable. All four BF actions applied, with no BF-specific errors.

- Evangelization search for faith returned 18 of 30 with clear pencil spacing and no pantheon shortcut. Details showed Filtered 18/30 and Search active without obscuring the name, founder or holy city. All four actions applied without finder-specific errors.

- Baseline pantheon screen with official content and Belief Finder alone showed 23 of 23 choices and green Religious Settlements Available. All four finder actions applied. No installed Workshop mod appeared in the latest target actions and no finder errors were found.

- The available shortcut cleared Faith, replaced tundra with Religious Settlements and showed 1 of 23 without selecting or confirming. All three logs remained unchanged.

- The player confirmed normal selection from the shortcut, Reselect Pantheon preserving the query and 1 of 23, and Clear restoring 23. All three logs remained unchanged.

- At 2560×1440 and 150% in the baseline save, all four actions applied with no finder-specific errors. The pantheon header, 23 of 23 count and green shortcut fit. Input, filter pages and end-of-list scrolling still need checks at this scale.

- At 1920×1080 windowed, 100% scaling, the baseline screenshot shows the complete pantheon header, green shortcut, 23 of 23 and scroll bar within the window. All four actions applied with no finder-specific errors.

- The player confirmed filtering and scrolling at 1080p. At 1366×768 windowed, 100% scaling, the screenshot shows all eight first-page topics, Done, Next 1/3 and 23 of 23 within the panel. All four actions applied with no finder-specific errors.

- At 1366×768 the player verified filter pagination, search, reset, last-row scrolling and the Religious Settlements shortcut. The native confirmation screen showed both buttons fully accessible. No new entries in the three logs.

## v1.0.0 · Local release preparation

- The player restored the original graphics settings. The latest development logs show the finder actions and no finder-specific failure.
- Reviewed both UI wrappers, native button handling, class order, search, modifier traversal, fallback tags and English localization. No blocking issue found for the tested configuration. See [compatibility limits](Compatibility.md).
- Changed the author to Venari and incremented manifest revision 5 to 6. Preserved the mod ID, save flag and actions. The build now requires a known release mapping. Added tests for the manifest and packaged files.
- Static checks and mocked installed UI tests passed. The offline catalog covered 59 cached beliefs and 97 after adding Religion Expanded data, with 21 and 22 topics and zero and one unclassified respectively.
- All ten entries in the player ZIP matched source. Only the manifest differed from the v0.5.0 package. The ZIP contains six Lua files, two XML files, the manifest and MIT license.
- Prepared the [GitHub description and release notes](GitHub.md) and [Steam Workshop copy](SteamWorkshop.txt). The first Workshop line is the title. Use the remaining text for the description.

## Next steps and blockers

With player authorization, confirmed Civ VI was closed and ran Build.ps1 -Deploy. All ten files verified, the package checksum was unchanged and the installed manifest shows revision 6, Venari and AffectsSavedGames 0. Recorded the pre-launch log baseline. The 150% check covered the initial layout only. Smaller-window checks covered the pantheon drawer.

## v1.0.0 · Attended release check

The player confirmed one enabled entry by Venari with no visible warnings. Fresh logs show discovery of the expected manifest and ID. The Mods browser search context warning, DLC XML warnings and duplicate localization keys do not identify Belief Finder.

At the vanilla pantheon checkpoint, all four finder actions applied with no new Lua errors or finder-specific diagnostics. The player verified the Religious Settlements shortcut replaced tundra, cleared Faith and showed 1 of 23 without selecting the row. Pencil spacing was clear.

The player selected Religious Settlements and used Reselect Pantheon. The query and 1 of 23 result survived cancellation. Clear restored all 23. All three logs remained unchanged.

Religion founding with all three target mods loaded showed Holy Sanctuaries and Feed the World for housing. Details displayed Filtered 2/18 without the pantheon shortcut. All four finder actions applied with no finder-specific errors. The Mods browser search warning recurred.

The player confirmed Reselect Beliefs removed both pending choices and restored all 18 followers while retaining Dance of the Aurora. Lua, Modding and Database log sizes and timestamps were unchanged.

At the evangelization checkpoint, the player verified faith search and Name A–Z. Details showed Filtered 18/30 with Feed the World, Tithe and Dance of the Aurora intact. All four finder actions applied with the three target mods present. No new Lua errors or finder-specific diagnostics appeared.

Reselect Belief removed Mosque and Holy Order, restored all 30 choices and retained both founded beliefs and the pantheon. All three logs had unchanged timestamps and sizes. Static, mocked and package checks passed again. Both archive digests verified and all ten installed files matched the player ZIP byte for byte.

## GitHub draft

Saved Belief Finder v1.0.0 as an unpublished draft in the private repository targeting main. GitHub displayed one asset, BeliefFinder-1.0.0.zip, with a SHA-256 digest identical to the tested local package. The v1.0.0 tag is pending publication. No Steam Workshop changes.

## Workshop media prepared locally

Prepared an original square thumbnail by built-in image generation and five player-provided gameplay captures for review. The gallery combines v0.5.0 and v1.0.0 captures of the same interface. The largest capture was re-encoded as JPEG at its original dimensions. All six upload images are under 1 MB each. Review.html, originals and the thumbnail prompt are under dist/Review-1.0.0/Workshop-media. The separate BeliefFinder-Workshop-media.zip contains the gallery and upload images. No uploads, game launches or changes to the mod package.

Workshop review feedback: the temple in the lens suggests government. Consider a radiant faith symbol for the next preview. Keep the current artwork pending review. All ten staged files matched the release ZIP before uploader setup.

## Workshop uploader setup

Steam reports a complete Development Tools download on G (app 404350, build 4892607). Verified the SDK launcher, separate Firaxis.SteamWorkshop executable and Steam libraries are present. Rechecked the staged ten files against the tested v1.0.0 ZIP. Manual launch and uploader screen review are pending. Nothing uploaded to Steam.

The player confirmed the uploader passed all seven package checks and selected Private, UI, Gathering Storm and Religions. Prepared BeliefFinder-Dove-512.png locally with the original temple version preserved. Verified the 512 × 512 PNG and prepared a separate Review-Dove.html gallery and media ZIP. Preview selection and upload remain pending.

The player submitted with Private selected. Steam's Workshop log confirmed creation of item 3861994922, transfer of all ten content files and the dove preview, and successful completion at 18:54:41 on December 23, 2026. The Firaxis window remained at the preview step. The signed-in browser returned a generic error. Verify visibility through the owner's Steam client Workshop Items list. Do not create a duplicate submission.

The player saved the full description. The supplied view shows the bold introduction, headings and five bullets rendering correctly through the first compatibility paragraph.

After Save and Continue, the player's screenshot confirmed Hidden visibility, the white dove thumbnail, all five gallery images in order, the Housing search as the lead image and the UI, Gathering Storm and Religions tags. The local player ZIP still matches all ten source files and the GitHub draft asset digest. Public release awaits explicit authorization.

## Release links

Added the Steam Workshop item link to the README. The owner added the GitHub link to the hidden listing and the destination was verified in Steam.

## Future UI refinement

Label the active sort mode so Game order reads as the current state. Try a small muted “Current sort” caption centered above the sort button, separate from the count. Check spacing with the Religious Settlements indicator and at increased UI scale in both layouts. No runtime change in v1.0.0.
