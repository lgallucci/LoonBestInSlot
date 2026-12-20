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

    public static string GetSectionId(string gearSet) =>
        string.Equals(gearSet, "PreRaid", StringComparison.OrdinalIgnoreCase) ? "pre-raid" : "raid";

    public static (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) Parse(
        ClassGuideMapping classGuide, string gearSet, IHtmlDocument doc, Action<string> logFunc,
        IEnumerable<EnchantSource>? enchantCatalog = null)
    {
        var sectionId = GetSectionId(gearSet);
        var section = doc.QuerySelector($"section#{sectionId}")
            ?? throw new FormatException($"No '{sectionId}' section found for {classGuide.WebAddress}. The guide may not have this gear set yet.");

        var items = new Dictionary<int, ItemSpec>();
        var enchants = new Dictionary<int, EnchantSpec>();
        var order = new Dictionary<string, int>();
        var enchantSources = enchantCatalog?.ToList() ?? new List<EnchantSource>();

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

            var enchantText = slotElement.QuerySelectorAll("[class]")
                .FirstOrDefault(element => element.ClassList.Contains("text-q-uncommon/90"))
                ?.TextContent.Trim();

            // The first link is the best in slot item, the rest are alternatives listed under it.
            var firstLink = true;
            foreach (var anchor in slotElement.QuerySelectorAll("a[href*='/item=']").OfType<IHtmlAnchorElement>())
            {
                var itemId = GetItemId(anchor);
                if (itemId <= 0)
                    continue;

                var status = firstLink ? "BIS" : "Alt";
                if (firstLink && !string.IsNullOrWhiteSpace(enchantText))
                    AddEnchant(enchantText, slot, enchantSources, enchants, logFunc);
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

        return (enchants, items);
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
                .Where(source => string.Equals(source.Name, displayName, StringComparison.OrdinalIgnoreCase))
                .ToList();
            if (matches.Count == 0)
            {
                matches = enchantCatalog
                    .Where(source => MatchesEnchantSlot(source.Name, displayName, slot))
                    .ToList();
            }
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
            logFunc($"Skipped MythicSim enchant '{enchantText}' for {slot} because it {reason} in the enchant catalog.");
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
        const string marker = "/item=";
        var href = anchor.Href;
        var start = href.IndexOf(marker, StringComparison.Ordinal) + marker.Length;
        var end = href.IndexOfAny(new[] { '/', '&', '?', '#' }, start);
        var text = end < 0 ? href[start..] : href[start..end];
        return int.TryParse(text, out var id) ? id : 0;
    }
}
