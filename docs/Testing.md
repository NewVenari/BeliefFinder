# Attended test plan

See PROGRESS.md for completed steps in the combined-mod run. Open boxes include partial tests and repeats in other configurations. Record build, enabled mods, locale, resolution, scaling, expected and actual results. Use disposable games or separate saves. Keep existing saves intact.

## v1.0.0 release check

The player completed the core checks below on revision 6. The v1.0.0 ZIP contains the same Lua and XML as v0.5.0. Full confirmation and save round trips were tested on development builds. See [progress](PROGRESS.md) for the recorded results.

- [x] After authorized installation with the game closed, confirm a single entry by Venari. Open a pantheon choice, check the shortcut, select a row and cancel.
- [x] Load separate founding and evangelization checkpoints with their original gameplay mods. Check search, Details and return, pending selections and cancellation. Inspect the three fresh logs below.
- [ ] Remaining coverage includes interaction at 150% scaling, smaller-window religion layouts, non-English text and combinations with other screen replacements.

## Setup and discovery

- [ ] With the game closed install only v1.0.0. Launch manually. In Additional Content → Mods confirm one Belief Finder entry, enable it and check for incompatibility warnings.
- [ ] First use standard Gathering Storm with official content and only Belief Finder. Repeat with Religion Expanded, then all three target mods. Compare against the same ruleset with the finder disabled using a separate test session. Check counts against eligible rows, excluding claims and incompatible classes.
- [ ] Earn enough faith for a pantheon. Open from the notification, close without choosing and reopen via the religion launch bar. Verify the upper panel, scroll bar and bottom rows are accessible. Details and return should preserve results.

## Search and selection

- [ ] In each layout check the pencil, first character, caret and long text. Confirm text stays within the field through typing and clearing.
- [x] Load the pantheon checkpoint. Search tundra and apply Faith. Religious Settlements should still be available if offered by the game. Click its shortcut and verify the search changes, filters clear and no confirmation appears. Clear restores the full list. Check an unavailable game when possible. Confirm the shortcut is absent during founding and evangelization.
- [ ] Check Details without filters, with a query, with topics, and with both. Check the filtered count including zero, hover text and return. Reset should remove the indicator.

- [ ] Type an exact visible name in mixed case and erase one character at a time. Verify live counts. Try a description-only word, a terrain, a yield and a term matching an icon label. Try desert faith and reverse word order. Search for punctuation and a nonsense term. Expect no crash, a clear empty state and no pending selection.
- [ ] Clear restores all eligible rows. Choose two topics present in a description. Check the intersection, toggle one off and cycle pages. Confirm Clear preserves filters and Reset restores all rows and game order. Combine a filter and text with no common results.
- [ ] Record the initial order. Cycle both name orders and return to game order. Compare class boundaries and equal names. Scroll to the bottom before filtering and verify the first match appears. No action here should select or confirm anything.
- [ ] Select a filtered pantheon. Check the native summary and confirmation match that exact row. Cancel, verify the search returns and select another. Confirm once. Check the founded pantheon and normal post-confirmation view. With Religion Expanded try Tundra Spirits, terrain and culture when available.

## Religion and persistence

- [x] After using two Apostles before choosing either belief, select a worship belief. Check that only eligible enhancers remain and scroll the pending area to verify all three beliefs. Confirm the fourth choice only after checking the summary.

- [ ] Recruit a Great Prophet, activate it at an eligible location and choose a religion. Verify follower-first selection, search the list and select one. Confirm the next list resets and the follower stays pending. Check founder, enhancer and worship grouping where offered. Remove a pending belief and check the appropriate class returns.
- [ ] Choose a founder belief, cancel at confirmation, reselect and found the religion. Check its name, symbol and beliefs. Verify the normal religion overview has no overlay.
- [x] Evangelize using eligible Apostles for remaining enhancer and worship choices. Test search, sorting, Details, cancel, reopen and confirmation in the add-beliefs layout. Verify existing beliefs remain intact. If choices are claimed use another game.
- [ ] Load an existing compatible save with the same gameplay mods. Inspect the religion overview and use an available selection opportunity. Confirm no mandatory save dependency or changed gameplay. Avoid overwriting the original.
- [ ] Repeat both layouts at 1366×768 and 1920×1080 or higher, default and increased UI scale where supported. Check clipped text, hover tips, keyboard focus, Escape, confirmation controls and long modded descriptions.

## Diagnostics

After each run inspect Lua.log, Modding.log and Database.log under Windows Local AppData → Firaxis Games → Sid Meier's Civilization VI → Logs. Check the current session for Belief Finder, BF_, LOC_BF_, both context names, missing imports and runtime errors. Compare localization errors with a baseline. Record minimal redacted excerpts and reproduction steps. Keep logs and saves out of Git. No in-game result can be inferred from the Python tests.
