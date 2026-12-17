using AddonManager.Models;
using AngleSharp.Dom;
using System.Text.RegularExpressions;

namespace AddonManager.FileManagers;

public static class ItemSpecFileManager
{
    public static void WriteItemSpec(string path, string className, string specName,
        Dictionary<string, List<EnchantSpec>> enchantsList,
        Dictionary<string, List<ItemSpec>> itemsList)
    {
        var itemSB = new StringBuilder();

        itemSB.AppendLine($"function LBIS:Load{className.Replace(" ", "")}{specName.Replace(" ", "")}()");
        var gearSets = enchantsList.Keys.Union(itemsList.Keys)
            .OrderBy(set => set == "PreRaid" ? 0 : 1).ThenBy(set => set, StringComparer.Ordinal);
        foreach (var gearSet in gearSets)
            itemSB.AppendLine($"    local spec{gearSet} = LBIS:RegisterSpec(LBIS.L[\"{className}\"], LBIS.L[\"{specName}\"], LBIS.L[\"{gearSet}\"])");

        itemSB.AppendLine();
        foreach (var phaseEnchants in enchantsList)
        {
            var enchants = phaseEnchants.Value;
            enchants.Sort();

            foreach (var enchant in enchants)
            {
                itemSB.AppendLine($"    LBIS:AddEnchant(spec{phaseEnchants.Key}, \"{enchant.EnchantId}\", {FormatSlot(enchant.Slot)}) --{enchant.Name}");
            }
        }

        foreach (var phaseItems in itemsList)
        {
            itemSB.AppendLine();
            var items = phaseItems.Value;
            items.Sort();

            foreach (var item in items)
            {
                itemSB.AppendLine($"    LBIS:AddItem(spec{phaseItems.Key}, \"{item.ItemId}\", {FormatSlot(item.Slot)}, \"{item.BisStatus}\") --{item.Name}");
            }
        }

        itemSB.AppendLine($"end");
        System.IO.File.WriteAllText(path, itemSB.ToString());
    }

    private static readonly Regex EnchantLine = new(@"^\s*LBIS:AddEnchant\(spec(\w+), ""(\d+)"", (.+)\) --(.*)$");
    private static readonly Regex ItemLine = new(@"^\s*LBIS:AddItem\(spec(\w+), ""(\d+)"", (.+?), ""([^""]*)""\) --(.*)$");
    private static readonly Regex LocalizedSlot = new(@"LBIS\.L\[""([^""]*)""\]");

    // Multi-slot entries are written as LBIS.L["A"].."~"..LBIS.L["B"] and held as "A~B".
    private static string FormatSlot(string slot) =>
        string.Join("..\"~\"..", slot.Split('~').Select(s => $"LBIS.L[\"{s}\"]"));

    private static string ParseSlot(string slotExpression) =>
        string.Join("~", LocalizedSlot.Matches(slotExpression).Select(m => m.Groups[1].Value));

    public static Tuple<Dictionary<string, List<EnchantSpec>>, Dictionary<string, List<ItemSpec>>> ReadGuide(string path)
    {
        var enchants = new Dictionary<string, List<EnchantSpec>>();
        var items = new Dictionary<string, List<ItemSpec>>();

        string[] itemSpecLines = System.IO.File.ReadAllLines(path);

        int count = 0;        
        foreach (var itemSpecLine in itemSpecLines)
        {
            if (itemSpecLine.Contains("local spec") || itemSpecLine.StartsWith("function LBIS:Load") || itemSpecLine == "end")
            {
                continue;
            }

            var enchantMatch = EnchantLine.Match(itemSpecLine);
            if (enchantMatch.Success)
            {
                var gearSet = enchantMatch.Groups[1].Value;
                if (!enchants.ContainsKey(gearSet))
                    enchants.Add(gearSet, new List<EnchantSpec>());

                enchants[gearSet].Add(new EnchantSpec
                {
                    EnchantId = Int32.Parse(enchantMatch.Groups[2].Value),
                    Name = enchantMatch.Groups[4].Value,
                    Slot = ParseSlot(enchantMatch.Groups[3].Value)
                });
                continue;
            }

            var itemMatch = ItemLine.Match(itemSpecLine);
            if (itemMatch.Success)
            {
                var gearSet = itemMatch.Groups[1].Value;
                if (!items.ContainsKey(gearSet))
                    items.Add(gearSet, new List<ItemSpec>());

                items[gearSet].Add(new ItemSpec
                {
                    ItemId = Int32.Parse(itemMatch.Groups[2].Value),
                    Slot = ParseSlot(itemMatch.Groups[3].Value),
                    Name = itemMatch.Groups[5].Value,
                    BisStatus = itemMatch.Groups[4].Value,
                    ItemOrder = count
                });
                count++;
            }
        }

        return new Tuple<Dictionary<string, List<EnchantSpec>>, Dictionary<string, List<ItemSpec>>>(enchants, items);

    }
}
