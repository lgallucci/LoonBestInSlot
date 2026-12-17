using AddonManager.Models;
using AngleSharp.Dom;
using AngleSharp.Html.Dom;

namespace AddonManager;

public class WowheadGuideParser
{
    private static readonly string[] ExcludedItemNames =
    {
        "of Shadow Wrath", "of Healing", "of Nature's Wrath", "of Nature Protection",
        "of the Tiger", "of Agility", "of the Squire"
    };

    private static readonly HashSet<int> ExcludedItemIds = new()
    {
        77544, 89783, 89230, 92522, 95559, 93220, 93215, 93224, 79323, 84196,
        83787, 83788, 89797, 89800, 97131, 89798, 85262, 89307, 89305, 89306,
        87781, 87783, 87782, 72104, 79324, 86369, 86368, 77545, 79325,
        87218, 87220, 86565, 89799, 77542, 77543, 82445, 93231
    };

    // Guide-specific corrections belong here, rather than in the HTML reader.
    private static readonly Dictionary<int, int[]> ItemSwaps = new()
    {
        { 0, new[] { 0 } }
    };

    private static readonly Dictionary<int, int> DuplicateItemIds = new()
    {
        { 0, 0 }
    };

    public (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) ParseWowheadGuide(
        ClassGuideMapping classGuide, IHtmlDocument doc, Action<string> logFunc)
    {
        var items = new Dictionary<int, ItemSpec>();
        var seenSlots = new HashSet<string>();
        var tableCount = 0;
        var rowCount = 0;

        foreach (var table in WowheadGuideFormat.FindItemTables(doc, logFunc))
        {
            tableCount++;
            var tableSlot = WowheadGuideFormat.GetTableSlot(table.Element);
            if (WowheadGuideFormat.IsExcludedSlot(tableSlot))
                continue;

            var itemOrder = 0;
            foreach (var row in WowheadGuideFormat.ReadRows(table))
            {
                rowCount++;
                var slot = WowheadGuideFormat.GetRowSlot(tableSlot, row.Rank);
                var bisStatus = WowheadGuideRanking.GetBisStatus(row.Rank, seenSlots.Add(slot), classGuide.GearSet);
                ParseItemCell(row.ItemCell, bisStatus, slot, items, itemOrder++, logFunc);
            }
        }

        if (tableCount == 0 || rowCount == 0 || !items.Keys.Any(id => id > 0))
            throw new FormatException($"No guide items found for {classGuide.WebAddress}. The Wowhead guide format may have changed.");

        // Enchant extraction is not currently enabled by the importer.
        return (new Dictionary<int, EnchantSpec>(), items);
    }

    public static IElement? FindPreviousHeader(IElement start) => WowheadGuideFormat.FindPreviousHeader(start);

    private static void ParseItemCell(IElement itemCell, string bisStatus, string slot,
        Dictionary<int, ItemSpec> items, int itemOrder, Action<string> logFunc)
    {
        var foundAnchor = false;
        Common.RecursiveBoxSearch(itemCell, anchor =>
        {
            foundAnchor = true;
            if (!anchor.PathName.Contains("/item="))
                return false;

            var itemName = anchor.TextContent.Trim();
            if (ExcludedItemNames.Any(name =>
                (anchor.NextSibling?.TextContent.Trim().EndsWith(name) ?? false) ||
                (anchor.NextSibling?.NextSibling?.TextContent.Trim().EndsWith(name) ?? false) ||
                itemName.EndsWith(name)))
                return false;

            var guideItemId = WowheadGuideFormat.GetItemId(anchor);
            var itemIds = ItemSwaps.TryGetValue(guideItemId, out var replacements)
                ? replacements : new[] { guideItemId };
            foreach (var itemId in itemIds)
            {
                if (ExcludedItemIds.Contains(itemId))
                    continue;

                if (!items.TryGetValue(itemId, out var item))
                {
                    items.Add(itemId, CreateItem(itemId, itemName, bisStatus, slot, itemOrder));
                    if (DuplicateItemIds.TryGetValue(itemId, out var duplicateId) && !items.ContainsKey(duplicateId))
                        items.Add(duplicateId, CreateItem(duplicateId, itemName, bisStatus, slot, itemOrder));
                }
                else if (!item.Slot.Contains(slot) && slot != "unknown")
                {
                    if (item.Slot.Contains("Off Hand") && slot.Contains("Main Hand"))
                        continue;
                    item.Slot = $"{item.Slot}~{slot}";
                    if (item.BisStatus != bisStatus)
                        item.BisStatus = $"{item.BisStatus}/{bisStatus}";
                }
            }
            return false;
        });

        if (!foundAnchor)
        {
            int itemId;
            do
                itemId = -Random.Shared.Next(10000, 99999);
            while (items.ContainsKey(itemId));
            logFunc($"Guide item cell has no links (slot: {slot}, rank: {itemOrder + 1}).");
            items.Add(itemId, CreateItem(itemId, "unknown", "unknown", slot, itemOrder));
        }
    }

    private static ItemSpec CreateItem(int id, string name, string bisStatus, string slot, int order) => new()
    {
        ItemId = id,
        Name = name,
        BisStatus = bisStatus,
        Slot = slot,
        ItemOrder = order
    };
}
