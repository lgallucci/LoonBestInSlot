using AddonManager.Models;
using AngleSharp.Html.Dom;
using AngleSharp.Html.Parser;

namespace AddonManager.Importers;

public class ReputationImporter : LootImporter
{
    private Dictionary<string, string> wowheadUriList = new Dictionary<string, string>
    {
        { "https://www.wowhead.com/forever/npc=263569/bryanna-embreeze#sells", "Theramore Expeditionary Force, A" },
        { "https://www.wowhead.com/forever/npc=263569/bryanna-embreeze#sells;50", "Theramore Expeditionary Force, A" },
        { "https://www.wowhead.com/forever/npc=263570/creeg-bothunk#sells", "Darkspear Raiders, H" },
        { "https://www.wowhead.com/forever/npc=263570/creeg-bothunk#sells;50", "Darkspear Raiders, H" }
    };

    public ReputationImporter(CancellationToken cancellationToken) : base(cancellationToken)
    {
    }

    internal override string FileName { get => "ReputationItemList"; }

    internal override async Task<DatabaseItems> InnerConvert(DatabaseItems items, Action<string> writeToLog)
    {
        var watchersRewards = items.Items.Where(item => item.Value.Source == "The Watchers").ToArray();
        items.Items.Clear();
        foreach (var reward in watchersRewards)
            items.Items.Add(reward.Key, reward.Value);

        writeToLog($"Preserved {watchersRewards.Length} guide-sourced The Watchers reputation rewards.");

        await Common.ReadWowheadSellsList(wowheadUriList.Keys.ToList(), (uri, row, itemId, item) =>
        {
            var standingColumn = row.Children[6];
            var itemName = item.TextContent;

            var isBlue = (item.ClassName?.Contains("q3") ?? false) || 
                            (item.ClassName?.Contains("q4") ?? false) || 
                            (item.ClassName?.Contains("q5") ?? false);
            if (!isBlue) return;

            if (standingColumn != null && !IsExcluded(itemName))
            {
                var reputation = standingColumn.TextContent;

                var sourceSplit = wowheadUriList[uri].Split(",");

                var (currencySource, currencyNumber) = EmblemImporter.GetSourceText(row.Children[12]);

                var sourceLocation = reputation == string.Empty ? $"{currencyNumber} {currencySource}" : currencySource != string.Empty ? $"{reputation} ({currencyNumber} {currencySource})" : reputation;
                var sourceType = reputation == string.Empty ? "Token" : "Reputation";

                var successfulAdd = items.Items.TryAdd(itemId, new DatabaseItem
                {
                    Name = itemName,
                    SourceNumber = "0",
                    Source = sourceSplit[0].Trim(),
                    SourceLocation = sourceLocation,
                    SourceType = sourceType,
                    SourceFaction = sourceSplit[1].Trim()
                });
            }
        }, writeToLog, _importCancelToken, true);

        return items;
    }

    private bool IsExcluded(string itemName)
    {
        if (itemName.StartsWith("Plans: ") ||
            itemName.StartsWith("Pattern: ") ||
            itemName.StartsWith("Recipe: ") ||
            itemName.StartsWith("Design: ") ||
            itemName.StartsWith("Schematic: ") ||
            itemName.StartsWith("Formula: ") ||
            itemName.StartsWith("Grand Armored ") ||
            itemName.StartsWith("Grand Commendation ") ||
            itemName.StartsWith("Reins of "))
        {
            return true;
        }
        return false;
    }
}