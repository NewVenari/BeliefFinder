# Integration notes

The optional Religious Settlements shortcut matches the standard localization key against active pantheons, then checks the resulting belief type against the complete native eligible list on each population. Renaming that key can make the indicator report Not in game even when a replacement exists. Eligibility does not depend on the current query or selected topics. The shortcut uses the localized name as a normal search, so similar names can also match.

Inspected Steam app 289070, manifest build 26595377 and CivilizationVI.exe 1.0.12.74 (1331792). Target is standard Gathering Storm with official packs. Scenario overrides are outside the target.

Base/Assets/UI/InGame.xml identifies ReligionScreen. Its Lua and XML share SelectBeliefs for pantheons and founding, and use AddBeliefs for evangelizing. PopulateAvailableBeliefs filters GameInfo.Beliefs by class, already selected classes, IsInSomePantheon, IsInSomeReligion and IsTooManyForReligion. Founding starts with follower. Other eligible classes follow in descending class order. No unavailable rows remain to toggle. OnBeliefSelected updates pending instances and either repopulates or enters confirmation. ResetState also runs before confirmation.

Use ReplaceUIScript and include the installed ReligionScreen.lua (as in the installed builder charges wrapper pattern). Observe SetBeliefIcon during population only. Both native BeliefSlot templates place the icon directly under BeliefButton. Keep each original button and callback. Load a small child context via LoadNewContext as used by Expansion 2 CityPanelOverview. The 980 by 250 header has a left illustration, a right pending list and a lower pantheon strip. Keep the latter two and the entire scrolling grid intact. Restore the left information on reset.

Workshop checks by item ID and manifest
- 2749991372 Better Balanced Starts 2.2.8, root version 2028, internal Version 2027.
- 870850597 Tomatekh's Historical Religions, manifest version 1.
- 1178185727 Religion Expanded, manifest version 1.

None declares a ReligionScreen or PantheonChooser replacement. Manifest numbers need not be public release numbers. Recheck after updates. Other replacements of either context can win load order or change the observed functions. Combine wrappers manually if necessary. No Firaxis or Workshop file belongs in a distribution. MIT applies only to original code. The game supplies UI assets and the base script at runtime.

An early debug gameplay snapshot contained 60 beliefs. Counts vary with the most recently loaded rules and mods. BeliefModifiers links BeliefType to Modifiers via ModifierId. ModifierArguments supplies Name/Value pairs. Owner and subject sets link through RequirementSetRequirements to Requirements and RequirementArguments. Cache contents are a snapshot, never runtime authority. Earlier Database.log already contains duplicate localization keys. Check fresh logs for mod-specific errors.

## Dedicated pantheon chooser

Expansion2/UI/Replacements/InGame.xml registers both screens. LaunchBar.OnOpenReligion and Panels/NotificationPanel.OnChoosePantheonActivate normally route eligible players to Choosers/PantheonChooser. Its Realize calls CanSelectBelief, which excludes claimed entries and other classes. BF_Pantheon includes this installed script and observes Realize. The 459 by 230 TopGrid leaves room below the banner for the same controls. The actual stack ID is BeliftStack. RealizeCurrentSelection restores the native summary during selection and brings search back on cancellation. ConfirmPantheon stays entirely native.

BF_List passes only type keys and ranks through channel-specific LuaEvents. BF_Panel runs under the native parent. Native buttons retain their callback closures. SortChildren places hidden pooled buttons last and the scroll area is recalculated. LoadNewContext parenting, event dispatch, focus, hit testing and scaling require engine checks. Scenario scripts such as the Indonesia and Khmer scenario can replace ReligionScreen.

## Classification limits

The child indexes gameplay tables once per context. It follows ModifierId attachments with cycle detection and reads direct positive requirements, argument types and selected effect names. English-only description hints supplement these links. A topic can refer to a prerequisite, cost or affected object. It does not predict the net benefit. Nested requirement sets, negative conditions, Lua-driven effects, indirect building benefits and mod-specific vocabulary may be missed. Text can produce false positives. Other / unclassified catches rows with no recognized evidence. Missing topics are omitted per eligible list. Add localized rows to BF_Text.xml and a language dictionary to BF_Filters.lua for translation. Search already uses Locale.Lookup and Locale.ToLower.

The offline catalog combines the current cache with five core belief SQL files and English text from Religion Expanded in a disposable in-memory schema. It does not replay every expansion patch, mod load order, or live game rule. Unclassified entries remain searchable. The tests assert selected examples and invariants, not the accuracy of every topic.
