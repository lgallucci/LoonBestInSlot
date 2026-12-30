using AddonManager.Models;
using AngleSharp.Html.Dom;

namespace AddonManager.SixtySim;

public static class SixtySimGuideParser
{
    private static readonly Dictionary<string, string> SlotNames = new(StringComparer.OrdinalIgnoreCase)
    {
        { "Head", "Head" },
        { "Neck", "Neck" },
        { "Shoulder", "Shoulder" },
        { "Shoulders", "Shoulder" },
        { "Back", "Back" },
        { "Chest", "Chest" },
        { "Wrist", "Wrist" },
        { "Wrists", "Wrist" },
        { "Hands", "Hands" },
        { "Waist", "Waist" },
        { "Legs", "Legs" },
        { "Feet", "Feet" },
        { "Finger 1", "Ring" },
        { "Finger 2", "Ring" },
        { "Ring 1", "Ring" },
        { "Ring 2", "Ring" },
        { "Trinket 1", "Trinket" },
        { "Trinket 2", "Trinket" },
        { "Main hand", "Main Hand" },
        { "Off hand", "Off Hand" },
        { "Two hand", "Main Hand" },
        { "Two-hand", "Main Hand" },
        { "Ranged", "Ranged" }
    };

    private static readonly Dictionary<string, string[]> EnchantSlotNames = new()
    {
        { "Head", new[] { "Head", "Helm" } },
        { "Neck", new[] { "Neck", "Necklace" } },
        { "Shoulder", new[] { "Shoulder", "Shoulders" } },
        { "Back", new[] { "Back", "Cloak" } },
        { "Chest", new[] { "Chest" } },
        { "Wrist", new[] { "Wrist", "Bracer", "Bracers" } },
        { "Hands", new[] { "Hands", "Gloves" } },
        { "Waist", new[] { "Waist", "Belt" } },
        { "Legs", new[] { "Legs" } },
        { "Feet", new[] { "Feet", "Boots" } },
        { "Ring", new[] { "Ring" } },
        { "Main Hand", new[] { "Weapon", "2H Weapon", "Main Hand", "Main-Hand" } },
        { "Off Hand", new[] { "Weapon", "Off Hand", "Off-Hand", "Shield" } },
        { "Ranged", new[] { "Ranged", "Ranged Weapon" } }
    };

    public static (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) Parse(
        ClassGuideMapping classGuide, string gearSet, IHtmlDocument doc, Action<string> logFunc,
        IEnumerable<EnchantSource>? enchantCatalog = null)
    {
        var headingId = gearSet switch
        {
            "Raid" => "phase-1-gear",
            "PreRaid" => "pre-raid",
            _ => throw new ArgumentException($"Unsupported SixtySim gear set '{gearSet}'.", nameof(gearSet))
        };
        var heading = doc.QuerySelector($"h2#{headingId}")
            ?? throw new FormatException($"No SixtySim {gearSet} section found for {classGuide.WebAddress}.");
        var sectionElement = heading.NextElementSibling;
        while (sectionElement != null && sectionElement.LocalName != "h2" &&
            !sectionElement.Matches("ol.gd-gear") && sectionElement.QuerySelector("ol.gd-gear") == null)
            sectionElement = sectionElement.NextElementSibling;

        var gearList = sectionElement?.LocalName == "h2" ? null :
            sectionElement?.Matches("ol.gd-gear") == true ? sectionElement : sectionElement?.QuerySelector("ol.gd-gear");
        if (gearList == null)
            throw new FormatException($"No SixtySim {gearSet} gear list found for {classGuide.WebAddress}.");
        var items = new Dictionary<int, ItemSpec>();
        var enchants = new Dictionary<int, EnchantSpec>();
        var order = new Dictionary<string, int>();
        var enchantSources = enchantCatalog?.ToList() ?? new List<EnchantSource>();

        foreach (var slotElement in gearList.Children.Where(element => element.LocalName == "li"))
        {
            var slotText = slotElement.QuerySelector(".gd-gear-main .ds-item-slot")?.TextContent.Trim() ?? string.Empty;
            if (!SlotNames.TryGetValue(slotText, out var slot))
            {
                logFunc($"Skipped unknown SixtySim slot '{slotText}'.");
                continue;
            }

            var mainItem = slotElement.QuerySelector(".gd-gear-main a.ds-item-name") as IHtmlAnchorElement;
            if (mainItem == null)
                continue;

            var mainItemId = GetItemId(mainItem);
            if (mainItemId <= 0)
                continue;

            AddItem(mainItem, mainItemId, slot, "BIS", items, order);
            var enchantText = slotElement.QuerySelector(".gd-gear-main .ds-item-enchant")?.TextContent.Trim();
            if (!string.IsNullOrWhiteSpace(enchantText))
                AddEnchant(enchantText, slot, enchantSources, enchants, logFunc);

            foreach (var alternative in slotElement.QuerySelectorAll(".gd-gear-alts a.ds-item-name").OfType<IHtmlAnchorElement>())
            {
                var itemId = GetItemId(alternative);
                if (itemId > 0)
                    AddItem(alternative, itemId, slot, "Alt", items, order);
            }
        }

        if (items.Count == 0)
            throw new FormatException($"No guide items found for {classGuide.WebAddress}. The SixtySim guide format may have changed.");

        return (enchants, items);
    }

    private static void AddItem(IHtmlAnchorElement anchor, int itemId, string slot, string status,
        Dictionary<int, ItemSpec> items, Dictionary<string, int> order)
    {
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

    private static void AddEnchant(string enchantText, string slot, List<EnchantSource> enchantCatalog,
        Dictionary<int, EnchantSpec> enchants, Action<string> logFunc)
    {
        var matches = enchantCatalog
            .Where(source => string.Equals(source.Name, enchantText, StringComparison.OrdinalIgnoreCase))
            .ToList();
        if (matches.Count == 0)
        {
            matches = enchantCatalog
                .Where(source => MatchesEnchantSlot(source.Name, enchantText, slot))
                .ToList();
        }

        var qualifierStart = enchantText.LastIndexOf(" (", StringComparison.Ordinal);
        if (matches.Count == 0 && qualifierStart > 0 && enchantText.EndsWith(')'))
        {
            var displayName = enchantText[..qualifierStart].Trim();
            matches = enchantCatalog
                .Where(source => string.Equals(source.Name, displayName, StringComparison.OrdinalIgnoreCase) ||
                    MatchesEnchantSlot(source.Name, displayName, slot))
                .ToList();
        }

        if (slot == "Main Hand" && matches.Count == 2 &&
            matches.Count(source => source.Name.StartsWith("Enchant Weapon - ", StringComparison.OrdinalIgnoreCase)) == 1 &&
            matches.Count(source => source.Name.StartsWith("Enchant 2H Weapon - ", StringComparison.OrdinalIgnoreCase)) == 1)
        {
            matches = matches
                .Where(source => source.Name.StartsWith("Enchant 2H Weapon - ", StringComparison.OrdinalIgnoreCase))
                .ToList();
        }

        if (matches.Count != 1)
        {
            var reason = matches.Count == 0 ? "was not found" : "matched multiple enchant IDs";
            logFunc($"Skipped SixtySim enchant '{enchantText}' for {slot} because it {reason} in the enchant catalog.");
            return;
        }

        var source = matches[0];
        if (!enchants.TryGetValue(source.EnchantId, out var enchant))
        {
            enchants.Add(source.EnchantId, new EnchantSpec
            {
                EnchantId = source.EnchantId,
                Name = source.Name,
                TextureId = source.TextureId,
                Slot = slot
            });
        }
        else if (!enchant.Slot.Split('~').Contains(slot))
        {
            enchant.Slot = $"{enchant.Slot}~{slot}";
        }
    }

    private static bool MatchesEnchantSlot(string sourceName, string enchantName, string slot) =>
        EnchantSlotNames.TryGetValue(slot, out var names) &&
        names.Any(name => string.Equals(sourceName, $"Enchant {name} - {enchantName}",
            StringComparison.OrdinalIgnoreCase));

    private static int GetItemId(IHtmlAnchorElement anchor)
    {
        var href = anchor.GetAttribute("href") ?? string.Empty;
        var start = href.IndexOf("item=", StringComparison.OrdinalIgnoreCase);
        if (start < 0)
            return 0;

        start += "item=".Length;
        var end = start;
        while (end < href.Length && char.IsAsciiDigit(href[end]))
            end++;

        return int.TryParse(href.AsSpan(start, end - start), out var itemId) ? itemId : 0;
    }
}
