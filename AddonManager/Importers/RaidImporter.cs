using AddonManager.Models;
using AngleSharp.Dom;
using AngleSharp.Html.Dom;
using static System.Net.WebRequestMethods;

namespace AddonManager.Importers;

public class RaidImporter : LootImporter
{
    private Dictionary<string, string> wowheadUriList = new Dictionary<string, string>
    {
        //Hyjal Summit
        { @"https://www.wowhead.com/forever/npc=249790/bandalar-summit-guardian", "Bandalar, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250081/vaelorian", "Time-Lost Battalion, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250070/old-gloomlurker", "Old Gloomlurker, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250077/kathris", "Kathris the Haunted, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=253861/elder-minderel", "Elder Minderel, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250085/mave-whisperwind", "Council of Thorns, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250083/lady-starsong", "Council of Thorns, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250084/baelin-ashleaf", "Council of Thorns, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250082/elder-sendariel", "Council of Thorns, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250076/ancient-of-decay", "Ancient of Decay, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=257638/sylvestris-dusksong", "Sylvestris Dusksong, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250075/gharalis-the-abyssal", "Gharalis the Abyssal, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=249787/anara-chillwind", "Anara Chillwind, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250074/tracker-stillwind", "Tracker Stillwind, Hyjal Summit" },
        //{ @"https://www.wowhead.com/forever/npc=250078/nythus-the-dreambound", "Nythus the Dreambound, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=256466/the-wild-king", "The Wild King, Hyjal Summit" },
        { @"https://www.wowhead.com/forever/npc=250079/valdrus-blackthorne", "The Wild King, Hyjal Summit" },

        //Barrow Deeps
        { @"https://www.wowhead.com/forever/npc=259867/chillhowl", "Chillhowl, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259902/khalith-the-dreadspinner", "Khalith the Dreadspinner, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259907/amethrax", "Amethrax, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259904/elder-tangleclaw", "Elder Tangleclaw, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259866/well-of-sorrow", "Well of Sorrow, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259905/ravus", "Ravus and Darlissa, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259906/darlissa", "Ravus and Darlissa, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259911/dellynar-songwood", "Del'lynar Songwood, Barrow Deeps" },
        //{ @"https://www.wowhead.com/forever/npc=259912/sonya-darkhallow", "Sonya Darkhallow, Barrow Deeps" },
        { @"https://www.wowhead.com/forever/npc=259913/umbrinoth", "Umbrinoth, Barrow Deeps" },

        //Onyxia's Lair
        { @"https://www.wowhead.com/forever/npc=10184/onyxia#drops;mode:40player", "Onyxia, Onyxia's Lair" },
        { @"https://www.wowhead.com/forever/npc=10184/onyxia#drops;mode:40player;50", "Onyxia, Onyxia's Lair" },
        { @"https://www.wowhead.com/forever/npc=10184/onyxia#drops;mode:40player;100", "Onyxia, Onyxia's Lair" },
        { @"https://www.wowhead.com/forever/npc=10184/onyxia#drops;mode:40player;150", "Onyxia, Onyxia's Lair" },
        { @"https://www.wowhead.com/forever/npc=10184/onyxia#drops;mode:40player;200", "Onyxia, Onyxia's Lair" },
    };

    private Dictionary<string, string> wowheadContainsUriList = new Dictionary<string, string>
    {
        {@"https://www.wowhead.com/forever/object=673725/dreambound-cache#contains", "Nythus the Dreambound, Hyjal Summit"},
        {@"https://www.wowhead.com/forever/object=651023/cache-of-the-warden#contains", "Sonya Darkhallow, Barrow Deeps"},
        {@"https://www.wowhead.com/forever/object=665113/dellynars-effects#contains", "Del'lynar Songwood, Barrow Deeps"}
    };

    private Dictionary<int, DatabaseItem> trashDrops = new Dictionary<int, DatabaseItem>()
    {
        { 279511, new DatabaseItem() {
      Name = "Rootsilk Cuffs",
      Source = "Trash Mobs",
      SourceType = "Drop",
      SourceNumber = "0",
      SourceLocation = "Barrow Deeps",
      SourceFaction = "B"
    }},
    { 279512, new DatabaseItem {
      Name = "Ring of Feral Hunger",
      Source = "Trash Mobs",
      SourceType = "Drop",
      SourceNumber = "0",
      SourceLocation = "Barrow Deeps",
      SourceFaction = "B"
    }},
    { 279513, new DatabaseItem {
      Name = "Dream's Divide",
      Source = "Trash Mobs",
      SourceType = "Drop",
      SourceNumber = "0",
      SourceLocation = "Hyjal Summit",
      SourceFaction = "B"
    }},
    { 279514, new DatabaseItem {
      Name = "Springtide Sash",
      Source = "Trash Mobs",
      SourceType = "Drop",
      SourceNumber = "0",
      SourceLocation = "Hyjal Summit",
      SourceFaction = "B"
    }},
    { 279515, new DatabaseItem {
      Name = "Howling Peak Helm",
      Source = "Trash Mobs",
      SourceType = "Drop",
      SourceNumber = "0",
      SourceLocation = "Hyjal Summit",
      SourceFaction = "B"
    }},
    { 279516, new DatabaseItem {
      Name = "Overgrowth Leggings",
      Source = "Trash Mobs",
      SourceType = "Drop",
      SourceNumber = "0",
      SourceLocation = "Hyjal Summit",
      SourceFaction = "B"
    }},
    { 279517, new DatabaseItem {
      Name = "Frost Giant Belt",
      Source = "Trash Mobs",
      SourceType = "Drop",
      SourceNumber = "0",
      SourceLocation = "Hyjal Summit",
      SourceFaction = "B"
    }}
    };

    private List<string> excludedWords = new List<string>()
    {
        "Reins of the",
        "Plans: ",
        "Pattern: ",
        "Formula: ",
        "Trophy of the Crusade",
        "Large Satchel",
        "Dragon Hide Bag",
        "Shadowfrost Shard",
        "Sigil of Power",
        "Sigil of Wisdom",
        "Draconic for Dummies",
        "Mature Black Dragon Sinew"
    };

    public RaidImporter(CancellationToken cancellationToken) : base(cancellationToken)
    {
    }

    internal override string FileName { get => "RaidItemList"; }
    internal override async Task<DatabaseItems> InnerConvert(DatabaseItems items, Action<string> writeToLog)
    {
        items.Items.Clear();

        await Common.ReadWowheadDropsList(wowheadUriList.Keys.ToList(), (webAddress, row, itemId, item) =>
        {
            InternalItemsParse(wowheadUriList, webAddress, row, itemId, item, items);
        }, writeToLog, _importCancelToken);

        await Common.ReadWowheadContainsList(wowheadContainsUriList.Keys.ToList(), (webAddress, row, itemId, item) =>
        { 
            InternalItemsParse(wowheadContainsUriList, webAddress, row, itemId, item, items);
        }, writeToLog, _importCancelToken);

        foreach (var trashDrop in trashDrops)
        {
            items.AddItem(trashDrop.Key, trashDrop.Value);
        }

        return items;
    }

    private void InternalItemsParse(Dictionary<string, string> uriList, string webAddress, IElement row, int itemId, IElement item, DatabaseItems items)
    {
        var itemName = item.TextContent;
        var isPurple = (item.ClassName?.Contains("q4") ?? false) || (item.ClassName?.Contains("q5") ?? false);
        if (!isPurple) return;
        if (excludedWords.Any(w => itemName.Contains(w))) return;

        var sourceFaction = "B";
        if (row.Children[7].Children.Count() > 0)
        {
            var factionColumn = (IElement)row.Children[7].ChildNodes[0];
            if (factionColumn?.ClassName == "icon-horde")
                sourceFaction = "H";
            else if (factionColumn?.ClassName == "icon-alliance")
                sourceFaction = "A";
        }

        var sourceSplit = uriList[webAddress].Split(",");
        var sourceName = sourceSplit[0].Trim();

        items.AddItem(itemId, new DatabaseItem
        {
            Name = itemName,
            SourceNumber = "0",
            Source = sourceName,
            SourceLocation = sourceSplit[1].Trim(),
            SourceType = "Drop",
            SourceFaction = sourceFaction
        });
    }

    private IHtmlAnchorElement? RecursivelyFindFirstAnchor(IElement element)
    {
        IHtmlAnchorElement? result = null;
        if (element is IHtmlAnchorElement && element.ClassName != "toggler-off")
            result = element as IHtmlAnchorElement;
        else
        {
            foreach (var child in element.Children)
            {
                if (result == null)
                    result = RecursivelyFindFirstAnchor(child);
            }
        }
        return result;
    }
}
