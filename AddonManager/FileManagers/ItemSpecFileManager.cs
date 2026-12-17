using AddonManager.Models;
using AngleSharp.Dom;

namespace AddonManager.FileManagers;

public static class ItemSpecFileManager
{
    public static void WriteItemSpec(string path, string className, string specName, string classUri,
        Dictionary<string, List<EnchantSpec>> enchantsList,
        Dictionary<string, List<ItemSpec>> itemsList)
    {
        var itemSB = new StringBuilder();

        itemSB.AppendLine($"function LBIS:Load{className.Replace(" ", "")}{specName.Replace(" ", "")}()");
        itemSB.AppendLine($"    local specPreRaid = LBIS:RegisterSpec(LBIS.L[\"{className}\"], LBIS.L[\"{specName}\"], \"0\", \"{classUri}\")");
        itemSB.AppendLine($"    local spec1 = LBIS:RegisterSpec(LBIS.L[\"{className}\"], LBIS.L[\"{specName}\"], \"1\", \"{classUri}\")");
        itemSB.AppendLine($"    local spec2 = LBIS:RegisterSpec(LBIS.L[\"{className}\"], LBIS.L[\"{specName}\"], \"2\", \"{classUri}\")");
        itemSB.AppendLine($"    local spec3 = LBIS:RegisterSpec(LBIS.L[\"{className}\"], LBIS.L[\"{specName}\"], \"3\", \"{classUri}\")");
        itemSB.AppendLine($"    local spec4 = LBIS:RegisterSpec(LBIS.L[\"{className}\"], LBIS.L[\"{specName}\"], \"4\", \"{classUri}\")");
        itemSB.AppendLine($"    local spec5 = LBIS:RegisterSpec(LBIS.L[\"{className}\"], LBIS.L[\"{specName}\"], \"5\", \"{classUri}\")");

        itemSB.AppendLine();
        foreach (var phaseEnchants in enchantsList)
        {
            var enchants = phaseEnchants.Value;
            enchants.Sort();

            foreach (var enchant in enchants)
            {
                itemSB.AppendLine($"    LBIS:AddEnchant(spec{phaseEnchants.Key}, \"{enchant.EnchantId}\", LBIS.L[\"{enchant.Slot}\"]) --{enchant.Name}");
            }
        }

        foreach (var phaseItems in itemsList)
        {
            itemSB.AppendLine();
            var items = phaseItems.Value;
            items.Sort();

            foreach (var item in items)
            {
                itemSB.AppendLine($"    LBIS:AddItem(spec{phaseItems.Key}, \"{item.ItemId}\", LBIS.L[\"{item.Slot}\"], \"{item.BisStatus}\") --{item.Name}");
            }
        }

        itemSB.AppendLine($"end");
        System.IO.File.WriteAllText(path, itemSB.ToString());
    }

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

            if (itemSpecLine.Contains("LBIS:AddEnchant(spec"))
            {
                var itemSplit = itemSpecLine.Replace("LBIS:AddEnchant(spec", "").Trim().Split('"');

                var enchantId = Int32.Parse(itemSplit[1]);
                var gearSet = itemSplit[0].Replace(", ", "");
                var slot = itemSplit[3];

                if (!enchants.ContainsKey(gearSet))
                    enchants.Add(gearSet, new List<EnchantSpec>());

                enchants[gearSet].Add(new EnchantSpec
                {
                    EnchantId = enchantId,
                    Name = itemSplit[4].Replace("]) --", ""),
                    Slot = slot                    
                });
            }
            
            if (itemSpecLine.Contains("LBIS:AddItem(spec"))
            {
                var itemSplit = itemSpecLine.Replace("LBIS:AddItem(spec", "").Trim().Split('"');

                var itemId = Int32.Parse(itemSplit[1]);
                var gearSet = itemSplit[0].Replace(", ", "");

                if (!items.ContainsKey(gearSet))
                    items.Add(gearSet, new List<ItemSpec>());

                items[gearSet].Add(new ItemSpec
                {
                    ItemId = itemId,
                    Slot = itemSplit[3],
                    Name = itemSplit[6].Replace(") --", ""),
                    BisStatus = itemSplit[5],
                    ItemOrder = count
                });
                count++;
            }
        }

        return new Tuple<Dictionary<string, List<EnchantSpec>>, Dictionary<string, List<ItemSpec>>>(enchants, items);

    }
}
