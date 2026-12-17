# LoonBestInSlot
Loon Best in Slot addon for WOW TBC Classic

## Features

- BIS guides integrated in game
- Toggleable minimap button and tooltip integration
- Tooltip integration that shows item status in bis lists
- Fully functional loot browser that allows filtering by class / spec / gearset / slot / source / zone, including dungeons
- Browser filters and panels use the WoW Forever client UI.
- Use the Rank filter to show only items marked BIS in the selected gear set, or across all sets. Custom ranks match when they contain the word BIS, regardless of case.
- Show recommended enchants for your class and spec
- Create custom specs and name their first gear set from the spec menu, or edit a default spec on the Edit tab. Edit each item's rank; the browser and tooltips show it with the gear set name. Use the Edit tab's gear set menu to create or delete sets for that spec; deleting a set also deletes its items. Deleting an override restores the original guide and its sets.
- Loot browser will show you any item you are currently wearing or is in your bags.  With bagnon installed will also show what's in your bank.

## Slash Commands

/bis - Opens the loot browser window

## Maintaining the Wowhead guide parser

Guide HTML selectors, table columns, item links, and heading/slot discovery are in
`AddonManager/WowheadGuideFormat.cs`. Rank and phase wording is in
`AddonManager/WowheadGuideRanking.cs`; item exclusions and overrides are in
`AddonManager/WowheadGuideParser.cs`. Enchant extraction is not currently enabled.
If Wowhead changes its markup, update the relevant rules and add a representative
offline HTML case to `tests/WowheadGuideParser.Tests/Program.cs`. Tables with item
links but unrecognized columns are logged; an entirely unrecognized guide or a
malformed recognized row fails the import instead of replacing a guide with no items.

Run the parser checks with `dotnet run --project tests/WowheadGuideParser.Tests`.

Import All displays skipped enchant messages with their class, spec, gear set, and slot.
Its output is also appended to `AddonManager/ItemDatabase/GuideImport.log`.

## Raid source data

Forever raid sources include drops from the
[WoWSims Forever database](https://github.com/wowsims/forever/blob/90ac6342980a6248278ad1833b285864d84d47f9/assets/database/db.json)
and additional drops listed by [MythicSim](https://mythicsim.com/wow-forever).
These sources may not cover every drop. The legacy Raid Importer still targets older
raids and replaces `RaidItemList.json`; running it will overwrite these records.

The [WoWSims Forever MIT license](LoonBestInSlot/DB/LICENSE-WOWSIMS.txt) is
included with the addon.
