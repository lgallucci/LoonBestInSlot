using AddonManager;
using AddonManager.Models;
using AngleSharp.Html.Parser;

var parser = new WowheadGuideParser();
var guide = new ClassGuideMapping("https://example.test/guide", "Spec", "Class", 4, "");
var logs = new List<string>();

Dictionary<int, ItemSpec> Parse(string html) =>
    parser.ParseWowheadGuide(guide, new HtmlParser().ParseDocument(html), logs.Add).Item2;

void Assert(bool condition, string message)
{
    if (!condition)
        throw new Exception(message);
}

void ExpectFormatError(string html)
{
    try
    {
        Parse(html);
    }
    catch (FormatException)
    {
        return;
    }
    throw new Exception("Expected a format error.");
}

const string html = """
    <h2>Head Best in Slot</h2>
    <div class="markup-table-wrapper">
      <table>
        <thead><tr><th>Priority</th><th>Item</th><th>Source</th></tr></thead>
        <tbody>
          <tr><td>First</td><td><span><a href="https://www.wowhead.com/forever/item=101/name">First item</a></span></td><td>Raid</td></tr>
          <tr><td>Recommended Phase 4</td><td><a href="https://www.wowhead.com/item=102">Current phase</a></td><td>Raid</td></tr>
          <tr><td>Best P5</td><td><a href="https://www.wowhead.com/item=103">Other phase</a></td><td>Raid</td></tr>
          <tr><td>Alt mitigation</td><td><a href="https://www.wowhead.com/item=104">Tank item</a></td><td>Raid</td></tr>
          <tr><td>Alt</td><td><a href="https://www.wowhead.com/item=77544">Excluded</a></td><td>Raid</td></tr>
        </tbody>
      </table>
    </div>
    <div class="markup-table-wrapper"><table><tr><th>Unrelated</th></tr><tr><td>Text</td></tr></table></div>
    """;
var items = Parse(html);
Assert(items.Count == 4, "Expected four non-excluded items.");
Assert(items[101].BisStatus == "BIS" && items[101].ItemOrder == 0, "First row should be BIS.");
Assert(items[102].BisStatus == "BIS" && items[102].ItemOrder == 1, "The current phase should not mark an item as an alternative.");
Assert(items[103].BisStatus == "Alt", "A different phase should mark an item as an alternative.");
Assert(items[104].BisStatus == "Alt Mit", "Ranking modifiers should be retained.");
Assert(Parse(html)[101].BisStatus == "BIS", "Parser state must not leak between guides.");

const string reordered = """
    <div class="markup-table-wrapper"><table>
      <tr><th>Source</th><th>Item</th><th>Rank</th></tr>
      <tr><td>Raid</td><td><a href="https://www.wowhead.com/item=105">Reordered</a></td><td>1</td></tr>
    </table></div>
    """;
Assert(Parse(reordered).ContainsKey(105), "Column order and table sections should not be hardcoded.");

logs.Clear();
var withMissingLink = reordered + """
    <div class="markup-table-wrapper"><table>
      <tr><th>Rank</th><th>Item</th><th>Source</th></tr>
      <tr><td>Alt</td><td>Missing item link</td><td>Raid</td></tr>
    </table></div>
    """;
var withPlaceholder = Parse(withMissingLink);
Assert(withPlaceholder.Values.Any(item => item.ItemId < 0 && item.Name == "unknown") &&
    logs.Any(log => log.Contains("no links")), "Missing links should retain a logged placeholder.");

logs.Clear();
var withUnrecognizedTable = reordered + """
    <div class="markup-table-wrapper"><table>
      <tr><th>Changed</th></tr>
      <tr><td><a href="https://www.wowhead.com/item=106">Item</a></td></tr>
    </table></div>
    """;
Assert(Parse(withUnrecognizedTable).ContainsKey(105) && logs.Any(log => log.Contains("not recognized")),
    "Unrecognized item tables should be reported.");

ExpectFormatError("<div class='markup-table-wrapper'><table><tr><th>New format</th></tr></table></div>");
ExpectFormatError("""
    <div class="markup-table-wrapper"><table>
      <tr><th>Rank</th><th>Item</th><th>Source</th></tr>
      <tr><td>1</td><td>Missing item link</td><td>Raid</td></tr>
    </table></div>
    """);
ExpectFormatError("""
    <div class="markup-table-wrapper"><table>
      <tr><th>Rank</th><th>Item</th><th>Source</th></tr><tr><td>1</td></tr>
    </table></div>
    """);
ExpectFormatError("""
    <div class="markup-table-wrapper"><table>
      <tr><th>Rank</th><th>Item</th><th>Source</th></tr>
      <tr><td>1</td><td><a href="https://www.wowhead.com/item=invalid">Invalid</a></td><td>Raid</td></tr>
    </table></div>
    """);

Console.WriteLine("Wowhead guide parser tests passed.");
