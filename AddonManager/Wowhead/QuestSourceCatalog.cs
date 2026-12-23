using System.IO;
using System.Text.RegularExpressions;
using AngleSharp.Html.Dom;
using Newtonsoft.Json;

namespace AddonManager;

public record QuestSource(int Id, string Name);

public static class QuestSourceCatalog
{
    private static readonly Regex QuestLink = new(
        @"(?:^|/)quest=(?<id>[0-9]+)(?=[/?#&]|$)", RegexOptions.Compiled);

    public static string DefaultPath =>
        Constants.CombinePath(Constants.LocalizationPath, @"\questIds.json");

    public static SortedDictionary<int, List<QuestSource>> Read(string? path = null)
    {
        path ??= DefaultPath;
        if (!File.Exists(path))
            return new SortedDictionary<int, List<QuestSource>>();
        return JsonConvert.DeserializeObject<SortedDictionary<int, List<QuestSource>>>(File.ReadAllText(path))
            ?? throw new InvalidDataException($"Invalid quest source catalog: {path}");
    }

    public static void Write(SortedDictionary<int, List<QuestSource>> catalog, string? path = null)
    {
        path ??= DefaultPath;
        var temporaryPath = path + "." + Guid.NewGuid().ToString("N") + ".tmp";
        try
        {
            File.WriteAllText(temporaryPath, JsonConvert.SerializeObject(catalog, Formatting.Indented));
            File.Move(temporaryPath, path, true);
        }
        finally
        {
            if (File.Exists(temporaryPath))
                File.Delete(temporaryPath);
        }
    }

    public static List<int> FindPendingItems(
        IReadOnlyDictionary<int, ItemSource> items, IReadOnlyDictionary<int, List<QuestSource>> catalog) =>
        items.Where(item => item.Value.SourceType.Contains(@"LBIS.L[""Quest""]", StringComparison.Ordinal) &&
            (!catalog.TryGetValue(item.Key, out var quests) || quests is not { Count: > 0 }))
            .Select(item => item.Key)
            .ToList();

    public static List<QuestSource>? ReadRewardQuests(IHtmlDocument document, int itemId, Action<string> log)
    {
        var quests = new List<QuestSource>();
        var malformed = false;
        var rows = document.QuerySelectorAll("#tab-reward-from-q .listview-mode-default .listview-row");
        foreach (var row in rows)
        {
            if (row.Children.Length < 2)
            {
                log($"Item {itemId}: quest reward row has no name column.");
                malformed = true;
                continue;
            }

            var matches = row.Children[1].QuerySelectorAll("a[href]")
                .Select(anchor => (Anchor: anchor, Match: QuestLink.Match(anchor.GetAttribute("href") ?? "")))
                .Where(entry => entry.Match.Success)
                .ToList();
            if (matches.Count != 1 || !int.TryParse(matches[0].Match.Groups["id"].Value, out var questId) || questId <= 0)
            {
                log($"Item {itemId}: unable to identify quest ID for '{row.Children[1].TextContent.Trim()}'.");
                malformed = true;
                continue;
            }

            var name = matches[0].Anchor.TextContent.Trim();
            if (string.IsNullOrWhiteSpace(name))
            {
                log($"Item {itemId}: quest {questId} has no name.");
                malformed = true;
                continue;
            }

            if (!quests.Any(quest => quest.Id == questId))
                quests.Add(new QuestSource(questId, name));
        }
        return malformed ? null : quests;
    }

    public static bool Merge(SortedDictionary<int, List<QuestSource>> catalog, int itemId, IEnumerable<QuestSource> quests)
    {
        var additions = quests.ToList();
        if (additions.Count == 0)
            return false;
        if (!catalog.TryGetValue(itemId, out var existing) || existing == null)
        {
            catalog[itemId] = additions.OrderBy(quest => quest.Id).ToList();
            return true;
        }

        var changed = false;
        foreach (var quest in additions)
        {
            var index = existing.FindIndex(current => current.Id == quest.Id);
            if (index < 0)
            {
                existing.Add(quest);
                changed = true;
            }
            else if (existing[index] != quest)
            {
                existing[index] = quest;
                changed = true;
            }
        }
        if (changed)
            existing.Sort((left, right) => left.Id.CompareTo(right.Id));
        return changed;
    }
}
