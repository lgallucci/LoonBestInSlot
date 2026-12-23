﻿using AddonManager.Models;
using System.Text.RegularExpressions;

namespace AddonManager.FileManagers;

public static class ItemSourceFileManager
{
    public static SortedDictionary<int, ItemSource> ReadItemSources(string? path = null)
    {
        SortedDictionary<int, ItemSource> items = new SortedDictionary<int, ItemSource>();

        string[] itemSources = System.IO.File.ReadAllLines(path ?? Constants.CombinePath(Constants.AddonPath, @$"\DB\ItemSources.lua"));

        foreach (var itemSource in itemSources)
        {
            if (itemSource == "LBIS.ItemSources =" ||
                itemSource == "LBIS:PrepareQuestSources(LBIS.ItemSources);" ||
                itemSource == "{" ||
                itemSource == "}" ||
                itemSource == String.Empty ||
                itemSource.Trim().StartsWith("--"))
            {
                continue;
            }

            var openBracket = itemSource.IndexOf("[") + 1;
            var closeBracket = itemSource.IndexOf("]");

            var itemId = Int32.Parse(itemSource.Substring(openBracket, closeBracket - openBracket));

            items.Add(itemId, SplitItemLine(itemId, itemSource));
        }

        return items;
    }

    // Only strips quotes from a lone string literal; concatenations like "123".."~"..LBIS.L["X"] are kept intact.
    private static string TrimLiteral(string value) =>
        value.Length >= 2 && value[0] == '"' && value[^1] == '"' && !value.Contains("\"..") && !value.Contains("..\"")
            ? value.Substring(1, value.Length - 2)
            : value;

    private static ItemSource SplitItemLine(int itemId, string itemSource)
    {
        var nameIndex = itemSource.IndexOf("Name =");
        var sourceTypeIndex = itemSource.IndexOf("SourceType =");
        var sourceIndex = itemSource.IndexOf("Source =");
        var sourceNumberIndex = itemSource.IndexOf("SourceNumber =");
        var sourceLocationIndex = itemSource.IndexOf("SourceLocation =");
        var sourceFactionIndex = itemSource.IndexOf("SourceFaction =");

        var name = itemSource.Substring(nameIndex, sourceTypeIndex - nameIndex).Split("=")[1].Trim().Trim(',').Trim('"');
        var sourceType = itemSource.Substring(sourceTypeIndex, sourceIndex - sourceTypeIndex).Split("=")[1].Trim().Trim(',').Trim('"'); ;
        var source = itemSource.Substring(sourceIndex + "Source =".Length, sourceNumberIndex - sourceIndex - "Source =".Length).Trim().Trim(',');
        source = TrimLiteral(source);
        var sourceNumber = itemSource.Substring(sourceNumberIndex, sourceLocationIndex - sourceNumberIndex).Split("=")[1].Trim().Trim(',').Trim('"');
        var sourceLocation = itemSource.Substring(sourceLocationIndex, sourceFactionIndex - sourceLocationIndex).Split("=")[1].Trim().Trim(',');
        sourceLocation = TrimLiteral(sourceLocation);
        var sourceFaction = itemSource.Substring(sourceFactionIndex, itemSource.Length - sourceFactionIndex - 3).Split("=")[1].Trim().Trim('"');

        if (string.IsNullOrWhiteSpace(source))
            source = "\"\"";
        else if (Int32.TryParse(source, out int result))
            source = $"\"{source}\"";

        if (string.IsNullOrWhiteSpace(sourceLocation))
            sourceLocation = "\"\"";
        else if (Int32.TryParse(sourceLocation, out int result))
            sourceLocation = $"\"{sourceLocation}\"";

        return new ItemSource
        {
            ItemId = itemId,
            Name = name,
            SourceType = sourceType,
            Source = source,
            SourceNumber = sourceNumber,
            SourceLocation = sourceLocation,
            SourceFaction = sourceFaction
        };
    }


    public static SortedDictionary<int, EnchantSource> ReadEnchantSources(string? path = null)
    {
        SortedDictionary<int, EnchantSource> enchants = new SortedDictionary<int, EnchantSource>();

        string[] enchantSources = System.IO.File.ReadAllLines(path ?? Constants.CombinePath(Constants.AddonPath, @$"\DB\EnchantSources.lua"));

        foreach (var enchantSource in enchantSources)
        {
            if (enchantSource == "LBIS.EnchantSources =" ||
                enchantSource == "{" ||
                enchantSource == "}" ||
                enchantSource == String.Empty ||
                enchantSource.Trim().StartsWith("--"))
            {
                continue;
            }

            var openBracket = enchantSource.IndexOf("[") + 1;
            var closeBracket = enchantSource.IndexOf("]");

            var enchantId = Int32.Parse(enchantSource.Substring(openBracket, closeBracket - openBracket));

            enchants.Add(enchantId, SplitEnchantLine(enchantId, enchantSource.Trim()));
        }

        return enchants;
    }

    private static EnchantSource SplitEnchantLine(int enchantId, string enchantSource)
    {
        var nameIndex = enchantSource.IndexOf("Name =");
        var designIndex = enchantSource.IndexOf("DesignId =");
        var sourceIndex = enchantSource.IndexOf("Source =");
        var sourceLocationIndex = enchantSource.IndexOf("SourceLocation =");
        var textureIdIndex = enchantSource.IndexOf("TextureId =");

        var name = enchantSource.Substring(nameIndex, designIndex - nameIndex).Split("=")[1].Trim().Trim(',').Trim('"');
        var designId = enchantSource.Substring(designIndex, sourceIndex - designIndex).Split("=")[1].Trim().Trim(',').Trim('"');
        var source = enchantSource.Substring(sourceIndex, sourceLocationIndex - sourceIndex).Split("=")[1].Trim().Trim(',');
        source = TrimLiteral(source);
        var sourceLocation = enchantSource.Substring(sourceLocationIndex, textureIdIndex - sourceLocationIndex).Split("=")[1].Trim().Trim(',');
        sourceLocation = TrimLiteral(sourceLocation);
        var textureId = enchantSource.Substring(textureIdIndex, enchantSource.Length - textureIdIndex - 3).Split("=")[1].Trim().Trim('"');

        if (string.IsNullOrWhiteSpace(source))
            source = "\"\"";
        else if (Int32.TryParse(source, out int result))
            source = $"\"{source}\"";

        if (string.IsNullOrWhiteSpace(sourceLocation))
            sourceLocation = "\"\"";
        else if (Int32.TryParse(sourceLocation, out int result))
            sourceLocation = $"\"{sourceLocation}\"";

        return new EnchantSource
        {
            EnchantId = enchantId,
            Name = name,
            DesignId = Int32.Parse(designId),
            Source = source,
            SourceLocation = sourceLocation,
            TextureId = textureId
        };
    }

    public static SortedDictionary<int, TierSource> ReadTierSources()
    {
        SortedDictionary<int, TierSource> tiers = new SortedDictionary<int, TierSource>();

        string[] tierSources = System.IO.File.ReadAllLines(Constants.CombinePath(Constants.AddonPath, @$"\DB\TierSources.lua"));

        foreach (var tierSource in tierSources)
        {
            if (tierSource == "LBIS.TierSources =" ||
                tierSource == "{" ||
                tierSource == "}" ||
                tierSource == String.Empty ||
                tierSource.Trim().StartsWith("--"))
            {
                continue;
            }

            var openBracket = tierSource.IndexOf("[") + 1;
            var closeBracket = tierSource.IndexOf("]");

            var tierId = Int32.Parse(tierSource.Substring(openBracket, closeBracket - openBracket));

            var openCurlies = tierSource.IndexOf("{") + 1;
            var closeCurlies = tierSource.IndexOf("}") + 1;

            var itemIds = tierSource.Substring(openCurlies, closeCurlies - openCurlies).Split(",");
            var tier = new TierSource { TierId = tierId };

            foreach(var itemId in itemIds)
            {
                tier.ItemIds.Add(Int32.Parse(itemId.Trim()));
            }
        }

        return tiers;
    }

    private static readonly Regex SourceLocationTokens = new(
        """(?<reference>(?<!\w)LBIS\.L\s*\[)|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'""",
        RegexOptions.Compiled);

    private static string FormatSourceLocation(string sourceLocation) =>
        SourceLocationTokens.Replace(sourceLocation,
            match => match.Groups["reference"].Success ? "LBIS.Z[" : match.Value);

    private static readonly Regex QuestSourceWrapper = new(
        """^LBIS:QuestSource\(\d+, function\(\) return (?<source>.*) end\)$""", RegexOptions.Compiled);
    private static readonly Regex LegacyQuestNameCall = new(
        """LBIS:QuestName\((?<id>\d+), (?:LBIS\.L\[)?(?<name>"(?:\\.|[^"\\])*")(?:\])?\)""", RegexOptions.Compiled);
    private static readonly Regex SourceTokens = new(
        """(?<quest>LBIS\.Q\[(?<id>\d+)\])|(?<reference>LBIS\.L\["(?<key>(?:\\.|[^"\\])*)"\])|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'""",
        RegexOptions.Compiled);

    private static string FormatQuestSource(int itemId, ItemSource item, IReadOnlyDictionary<int, List<QuestSource>> catalog,
        IReadOnlyDictionary<int, string> questNames)
    {
        var wrapper = QuestSourceWrapper.Match(item.Source);
        var existingSource = wrapper.Success ? wrapper.Groups["source"].Value : item.Source;
        existingSource = LegacyQuestNameCall.Replace(existingSource, match => $"LBIS.Q[{match.Groups["id"].Value}]");
        if (!catalog.TryGetValue(itemId, out var quests) || quests.Count == 0)
            return existingSource;

        var sourceTypes = item.SourceType.Split("..\"~\"..");
        var parts = existingSource.Split("..\"~\"..");
        if (sourceTypes.Length != 1 && sourceTypes.Length != parts.Length)
            return existingSource;

        var byName = quests.GroupBy(quest => quest.Name, StringComparer.Ordinal)
            .Where(group => group.Select(quest => quest.Id).Distinct().Count() == 1)
            .ToDictionary(group => group.Key, group => group.First().Id, StringComparer.Ordinal);
        for (var index = 0; index < parts.Length; index++)
        {
            if (sourceTypes[sourceTypes.Length == 1 ? 0 : index] != "LBIS.L[\"Quest\"]")
                continue;
            parts[index] = SourceTokens.Replace(parts[index], match =>
            {
                string name;
                if (match.Groups["quest"].Success)
                {
                    var id = int.Parse(match.Groups["id"].Value);
                    if (!questNames.TryGetValue(id, out var questName))
                        throw new System.IO.InvalidDataException($"No English name for quest {id}.");
                    name = questName;
                }
                else if (match.Groups["reference"].Success)
                    name = LocalizationReport.DecodeLuaString(match.Groups["key"].Value);
                else
                    return match.Value;
                if (byName.TryGetValue(name, out var questId))
                    return $"LBIS.Q[{questId}]";
                return match.Groups["quest"].Success
                    ? $"LBIS.L[\"{LocalizationFileManager.EscapeLuaString(name)}\"]"
                    : match.Value;
            });
        }
        return string.Join("..\"~\"..", parts);
    }

    public static void WriteItemSources(SortedDictionary<int, ItemSource> sources, string? path = null,
        IReadOnlyDictionary<int, List<QuestSource>>? questSources = null, string? questNamesPath = null)
    {
        questSources ??= QuestSourceCatalog.Read();
        var questNames = new SortedDictionary<int, string>();
        foreach (var quest in questSources.Values.SelectMany(quests => quests))
        {
            if (questNames.TryGetValue(quest.Id, out var name) && name != quest.Name)
                throw new System.IO.InvalidDataException($"Conflicting English names for quest {quest.Id}.");
            questNames[quest.Id] = quest.Name;
        }
        foreach (var source in sources.Values)
        {
            foreach (Match match in LegacyQuestNameCall.Matches(source.Source))
            {
                var id = int.Parse(match.Groups["id"].Value);
                if (!questNames.ContainsKey(id))
                    questNames[id] = LocalizationReport.DecodeLuaString(match.Groups["name"].Value[1..^1]);
            }
        }
        StringBuilder itemSourceSB = new StringBuilder();

        itemSourceSB.AppendLine("LBIS.ItemSources =");
        itemSourceSB.AppendLine("{");
        foreach (var source in sources)
        {
            itemSourceSB.AppendLine($"    [{source.Key}] = {{ " +
                    $"Name = \"{source.Value.Name}\", " +
                    $"SourceType = {source.Value.SourceType}, " +
                    $"Source = {FormatQuestSource(source.Key, source.Value, questSources, questNames)}, " +
                    $"SourceNumber = \"{source.Value.SourceNumber}\", " +
                    $"SourceLocation = {FormatSourceLocation(source.Value.SourceLocation)}, " +
                    $"SourceFaction = \"{source.Value.SourceFaction}\" }},");
        }
        itemSourceSB.AppendLine("}");
        itemSourceSB.AppendLine("LBIS:PrepareQuestSources(LBIS.ItemSources);");
        foreach (Match match in SourceTokens.Matches(itemSourceSB.ToString()))
        {
            if (match.Groups["quest"].Success && !questNames.ContainsKey(int.Parse(match.Groups["id"].Value)))
                throw new System.IO.InvalidDataException($"No English name for quest {match.Groups["id"].Value}.");
        }
        if (path == null || questNamesPath != null)
        {
            var names = new StringBuilder("LBIS.QuestNames = {\n");
            foreach (var quest in questNames)
                names.AppendLine($"    [{quest.Key}] = \"{LocalizationFileManager.EscapeLuaString(quest.Value)}\",");
            names.AppendLine("};");
            System.IO.File.WriteAllText(questNamesPath ?? Constants.CombinePath(Constants.AddonPath, @"\Localization\localization.questnames.lua"), names.ToString());
        }
        System.IO.File.WriteAllText(path ?? Constants.CombinePath(Constants.AddonPath, @$"\\DB\\ItemSources.lua"), itemSourceSB.ToString());
    }

    public static void WriteEnchantSources(SortedDictionary<int, EnchantSource> sources, string? path = null)
    {
        StringBuilder itemSourceSB = new StringBuilder();

        itemSourceSB.AppendLine("LBIS.EnchantSources =");
        itemSourceSB.AppendLine("{");
        foreach (var source in sources)
        {
            itemSourceSB.AppendLine($"    [{source.Key}] = {{ " +
                    $"Name = \"{source.Value.Name}\", " +
                    $"DesignId = \"{source.Value.DesignId}\", " +
                    $"Source = {source.Value.Source}, " +
                    $"SourceLocation = {FormatSourceLocation(source.Value.SourceLocation)}, " +
                    $"TextureId = \"{source.Value.TextureId}\" }},");
        }
        itemSourceSB.AppendLine("}");
        System.IO.File.WriteAllText(path ?? Constants.CombinePath(Constants.AddonPath, @$"\\DB\\EnchantSources.lua"), itemSourceSB.ToString());
    }

    public static void WriteTierSources(SortedDictionary<int, TierSource> sources)
    {
        StringBuilder tierSourceSB = new StringBuilder();

        tierSourceSB.AppendLine("LBIS.TierSources =");
        tierSourceSB.AppendLine("{");
        foreach (var source in sources)
        {
            tierSourceSB.AppendLine($"    [{source.Key}] = {{ " +
                string.Join(", ", source.Value.ItemIds) +
                " },");
        }
        tierSourceSB.AppendLine("}");
        System.IO.File.WriteAllText(Constants.CombinePath(Constants.AddonPath, @$"\\DB\\TierSources.lua"), tierSourceSB.ToString());
    }
}