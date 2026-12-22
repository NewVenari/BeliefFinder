# Integration notes

Inspected Steam app 289070, manifest build 26595377 and CivilizationVI.exe 1.0.12.74 (1331792). Target is standard Gathering Storm with official packs. Scenario overrides are outside the target.

Base/Assets/UI/InGame.xml identifies ReligionScreen. Its Lua and XML share SelectBeliefs for pantheons and founding, and use AddBeliefs for evangelizing. PopulateAvailableBeliefs filters GameInfo.Beliefs by class, already selected classes, IsInSomePantheon, IsInSomeReligion and IsTooManyForReligion. Founding starts with follower. Other eligible classes follow in descending class order. No unavailable rows remain to toggle. OnBeliefSelected updates pending instances and either repopulates or enters confirmation. ResetState also runs before confirmation.

Use ReplaceUIScript and include the installed ReligionScreen.lua (as in the installed builder charges wrapper pattern). Observe SetBeliefIcon and SetBeliefSlotDisabled during population only. Keep each original button and callback. Load a small child context via LoadNewContext as used by Expansion 2 CityPanelOverview. The 980 by 250 header has a left illustration, a right pending list and a lower pantheon strip. Keep the latter two and the entire scrolling grid intact. Restore the left information on reset.

Workshop checks by item ID and manifest
- 2749991372 Better Balanced Starts 2.2.8, root version 2028, internal Version 2027.
- 870850597 Tomatekh's Historical Religions, manifest version 1.
- 1178185727 Religion Expanded, manifest version 1.

None declares a ReligionScreen replacement. Manifest numbers need not be public release numbers. Recheck after updates. Other replacements of this context can win load order or change the observed functions. Combine wrappers manually if necessary. No Firaxis or Workshop file belongs in a distribution. MIT applies only to original code. The game supplies UI assets and the base script at runtime.

The local debug gameplay cache has 60 beliefs. BeliefModifiers links BeliefType to Modifiers via ModifierId. ModifierArguments supplies Name/Value pairs. Owner and subject sets link through RequirementSetRequirements to Requirements and RequirementArguments. Cache contents are a snapshot, never runtime authority. Earlier Database.log already contains duplicate localization keys. Check fresh logs for mod-specific errors.
