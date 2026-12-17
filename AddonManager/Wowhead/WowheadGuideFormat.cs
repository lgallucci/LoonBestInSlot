using AngleSharp.Dom;
using AngleSharp.Html.Dom;

namespace AddonManager;

// All assumptions about the guide's HTML layout are kept here.
internal static class WowheadGuideFormat
{
    private const string TableSelector = ".markup-table-wrapper table";
    private static readonly string[] RankHeaders = { "Priority", "Rank" };
    private const string ItemHeader = "Item";
    private const string SourceHeader = "Source";
    private static readonly HashSet<string> ExcludedSlots = new()
    {
        "Quivers", "Ammo", "Arrows", "Bullets", "Ammunition"
    };
    private static readonly SlotSwaps SlotSwaps = new();

    internal sealed record ItemTable(IElement Element, IElement Header, int RankColumn, int ItemColumn);
    internal sealed record ItemRow(string Rank, IElement ItemCell);

    internal static IEnumerable<ItemTable> FindItemTables(IHtmlDocument doc, Action<string> logFunc)
    {
        foreach (var table in doc.QuerySelectorAll(TableSelector))
        {
            var itemTable = TryReadHeader(table);
            if (itemTable != null)
                yield return itemTable;
            else if (table.QuerySelector("a[href*='/item=']") != null)
                logFunc("Skipped a Wowhead table containing item links because its columns were not recognized.");
        }
    }

    private static IEnumerable<IElement> TableRows(IElement table) =>
        table.QuerySelectorAll("tr").Where(row => row.Closest("table") == table);

    private static ItemTable? TryReadHeader(IElement table)
    {
        var header = TableRows(table).FirstOrDefault();
        if (header == null)
            return null;

        var cells = header.Children.Select(cell => cell.TextContent.Trim()).ToList();
        var rank = cells.FindIndex(text => RankHeaders.Contains(text));
        var item = cells.IndexOf(ItemHeader);
        return rank >= 0 && item >= 0 && cells.Contains(SourceHeader)
            ? new ItemTable(table, header, rank, item)
            : null;
    }

    internal static IEnumerable<ItemRow> ReadRows(ItemTable table)
    {
        foreach (var row in TableRows(table.Element).SkipWhile(row => row != table.Header).Skip(1))
        {
            if (row.Children.Length <= Math.Max(table.RankColumn, table.ItemColumn))
                throw new FormatException("A Wowhead item table row is missing its rank or item column.");
            yield return new ItemRow(row.Children[table.RankColumn].TextContent.Trim(), row.Children[table.ItemColumn]);
        }
    }

    internal static int GetItemId(IHtmlAnchorElement anchor)
    {
        const string marker = "/item=";
        var path = anchor.PathName;
        var start = path.IndexOf(marker, StringComparison.Ordinal) + marker.Length;
        var end = path.IndexOfAny(new[] { '/', '&' }, start);
        var idText = end < 0 ? path[start..] : path[start..end];
        if (!int.TryParse(idText, out var itemId) || itemId <= 0)
            throw new FormatException($"Invalid Wowhead item link: {anchor.Href}");
        return itemId;
    }

    internal static bool IsExcludedSlot(string slot) => ExcludedSlots.Contains(slot);

    internal static string GetRowSlot(string slot, string rank)
    {
        if (slot == "Main Hand" && rank.ToUpper().Contains("OH") && !rank.Contains("MH"))
            return "Off Hand";
        if (slot == "Main Hand" && rank.ToUpper().Contains("2H") && !rank.Contains("MH"))
            return "Two Hand";
        return slot;
    }

    internal static string GetTableSlot(IElement table)
    {
        var header = table.ParentElement == null ? null : FindPreviousHeader(table.ParentElement);
        if (header == null)
            return "unknown";

        var text = header.TextContent.Replace("Best in Slot", "").Replace("Best-in-Slot", "")
            .Replace("Pre-Raid", "").Replace("Other", "").Replace("overall", "").Trim();
        var words = text.Split(" ");
        var slot = SlotSwaps.GetSlot(words[0]);
        if ((slot == "unknown" || string.IsNullOrEmpty(slot)) && words.Length > 1)
        {
            slot = SlotSwaps.GetSlot($"{words[0]} {words[1]}");
            if (slot == "unknown" || string.IsNullOrWhiteSpace(slot))
                slot = SlotSwaps.GetSlot(words[^1]);
        }
        if (slot == "unknown" || string.IsNullOrEmpty(slot))
            slot = SlotSwaps.GetSlot(text);
        return string.IsNullOrEmpty(slot) ? "unknown" : slot;
    }

    internal static IElement? FindPreviousHeader(IElement start)
    {
        if (start == null || IsItemTable(start))
            return null;

        for (var sibling = start.PreviousElementSibling; sibling != null; sibling = sibling.PreviousElementSibling)
        {
            if (IsItemTable(sibling))
                return null;
            if (IsHeader(sibling))
                return sibling;
            var descendant = FindLastHeaderInSubtree(sibling);
            if (descendant != null)
                return descendant;
        }

        var parent = start.ParentElement;
        return parent == null || IsItemTable(parent) ? null : FindPreviousHeader(parent);
    }

    private static IElement? FindLastHeaderInSubtree(IElement element)
    {
        if (IsItemTable(element))
            return null;
        for (var child = element.LastElementChild; child != null; child = child.PreviousElementSibling)
        {
            if (IsItemTable(child))
                return null;
            if (IsHeader(child))
                return child;
            var nested = FindLastHeaderInSubtree(child);
            if (nested != null)
                return nested;
        }
        return null;
    }

    private static bool IsHeader(IElement element) =>
        element.TagName.Length == 2 && element.TagName[0] == 'H' &&
        element.TagName[1] >= '2' && element.TagName[1] <= '5';

    private static bool IsItemTable(IElement element) =>
        element.TagName == "TABLE" && TryReadHeader(element) != null;
}
