using AddonManager.Models;
using AngleSharp.Html.Dom;

namespace AddonManager.MythicSim;

public static class MythicSimGuideParser
{
    private static readonly Dictionary<string, string> SlotNames = new(StringComparer.OrdinalIgnoreCase)
    {
        { "Head", "Head" },
        { "Neck", "Neck" },
        { "Shoulders", "Shoulder" },
        { "Back", "Back" },
        { "Chest", "Chest" },
        { "Wrists", "Wrist" },
        { "Hands", "Hands" },
        { "Waist", "Waist" },
        { "Legs", "Legs" },
        { "Feet", "Feet" },
        { "Ring 1", "Ring" },
        { "Ring 2", "Ring" },
        { "Trinket 1", "Trinket" },
        { "Trinket 2", "Trinket" },
        { "Main hand", "Main Hand" },
        { "Off hand", "Off Hand" },
        { "Two hand", "Main Hand" },
        { "Ranged", "Ranged" }
    };

    public static string GetSectionId(string gearSet) =>
        string.Equals(gearSet, "PreRaid", StringComparison.OrdinalIgnoreCase) ? "pre-raid" : "raid";

    public static (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) Parse(
        ClassGuideMapping classGuide, string gearSet, IHtmlDocument doc, Action<string> logFunc)
    {
        var sectionId = GetSectionId(gearSet);
        var section = doc.QuerySelector($"section#{sectionId}")
            ?? throw new FormatException($"No '{sectionId}' section found for {classGuide.WebAddress}. The guide may not have this gear set yet.");

        var items = new Dictionary<int, ItemSpec>();
        var order = new Dictionary<string, int>();

        foreach (var heading in section.QuerySelectorAll("h3"))
        {
            var slotText = heading.TextContent.Trim();
            if (!SlotNames.TryGetValue(slotText, out var slot))
            {
                logFunc($"Skipped unknown MythicSim slot '{slotText}'.");
                continue;
            }

            var slotElement = heading.ParentElement;
            if (slotElement == null)
                continue;

            // The first link is the best in slot item, the rest are alternatives listed under it.
            var firstLink = true;
            foreach (var anchor in slotElement.QuerySelectorAll("a[href*='/item=']").OfType<IHtmlAnchorElement>())
            {
                var itemId = GetItemId(anchor);
                if (itemId <= 0)
                    continue;

                var status = firstLink ? "BIS" : "Alt";
                firstLink = false;

                if (!items.TryGetValue(itemId, out var item))
                {
                    order[slot] = order.GetValueOrDefault(slot);
                    items.Add(itemId, new ItemSpec
                    {
                        ItemId = itemId,
                        Name = anchor.TextContent.Trim(),
                        Slot = slot,
                        BisStatus = status,
                        ItemOrder = order[slot]++
                    });
                }
                else if (!item.Slot.Split('~').Contains(slot))
                {
                    item.Slot = $"{item.Slot}~{slot}";
                    if (item.BisStatus != status)
                        item.BisStatus = $"{item.BisStatus}/{status}";
                }
                else if (status == "BIS" && item.BisStatus == "Alt")
                {
                    item.BisStatus = status;
                }
            }
        }

        if (items.Count == 0)
            throw new FormatException($"No guide items found for {classGuide.WebAddress}. The MythicSim guide format may have changed.");

        return (new Dictionary<int, EnchantSpec>(), items);
    }

    private static int GetItemId(IHtmlAnchorElement anchor)
    {
        const string marker = "/item=";
        var href = anchor.Href;
        var start = href.IndexOf(marker, StringComparison.Ordinal) + marker.Length;
        var end = href.IndexOfAny(new[] { '/', '&', '?', '#' }, start);
        var text = end < 0 ? href[start..] : href[start..end];
        return int.TryParse(text, out var id) ? id : 0;
    }
}
