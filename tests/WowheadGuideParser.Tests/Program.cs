using AddonManager;
using AddonManager.FileManagers;
using AddonManager.MythicSim;
using AddonManager.Models;
using AddonManager.SixtySim;
using AngleSharp.Html.Parser;

var parser = new WowheadGuideParser();
var guide = new ClassGuideMapping("https://example.test/guide", "Spec", "Class") { GearSet = "4" };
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

var questDocument = new HtmlParser().ParseDocument("""
    <div id="tab-reward-from-q"><div class="listview-mode-default">
      <div class="listview-row"><span></span><span><a href="/forever/quest=123/first">First quest</a></span></div>
      <div class="listview-row"><span></span><span><a href="/quest=456">Second quest</a></span></div>
      <div class="listview-row"><span></span><span><a href="/quest=123/first">First quest</a></span></div>
      <div class="listview-row"><span></span><span><a href="/quest=789">First quest</a></span></div>
    </div></div>
    """);
var questLogs = new List<string>();
var rewardQuests = QuestSourceCatalog.ReadRewardQuests(questDocument, 77, questLogs.Add)
    ?? throw new Exception("Valid quest reward rows must be parsed.");
Assert(rewardQuests.SequenceEqual(new[] {
        new QuestSource(123, "First quest"), new QuestSource(456, "Second quest"), new QuestSource(789, "First quest")
    }), "Quest reward parsing must collect distinct IDs, including quests with the same name.");
var malformedQuestDocument = new HtmlParser().ParseDocument("""
    <div id="tab-reward-from-q"><div class="listview-mode-default">
      <div class="listview-row"><span></span><span><a href="/quest=123">First quest</a></span></div>
      <div class="listview-row"><span></span><span><a href="/item=999">Missing quest link</a></span></div>
    </div></div>
    """);
Assert(QuestSourceCatalog.ReadRewardQuests(malformedQuestDocument, 78, questLogs.Add) == null &&
    questLogs.Any(message => message.Contains("Item 78") && message.Contains("Missing quest link")),
    "Incomplete quest pages must be reported and left eligible for retry.");
var questCatalog = new SortedDictionary<int, List<QuestSource>>();
Assert(QuestSourceCatalog.Merge(questCatalog, 77, rewardQuests) &&
    !QuestSourceCatalog.Merge(questCatalog, 77, rewardQuests) &&
    !QuestSourceCatalog.Merge(questCatalog, 88, Array.Empty<QuestSource>()),
    "Quest catalog updates must preserve all IDs without duplicates or empty entries.");
var questItems = new SortedDictionary<int, ItemSource>
{
    [77] = new ItemSource { SourceType = "LBIS.L[\"Quest\"]" },
    [78] = new ItemSource { SourceType = "LBIS.L[\"Quest\"]" },
    [79] = new ItemSource { SourceType = "LBIS.L[\"Drop\"]" },
    [80] = new ItemSource { SourceType = "LBIS.L[\"Drop\"]..\"~\"..LBIS.L[\"Quest\"]" },
    [81] = new ItemSource { SourceType = "LBIS.L[\"Quest\"]" },
};
questCatalog[81] = new List<QuestSource>();
Assert(QuestSourceCatalog.FindPendingItems(questItems, questCatalog).SequenceEqual(new[] { 78, 80, 81 }),
    "Backfills must skip completed items but retry missing, mixed-source, and empty entries.");
var questCatalogPath = Path.GetTempFileName();
try
{
    QuestSourceCatalog.Write(questCatalog, questCatalogPath);
    var restored = QuestSourceCatalog.Read(questCatalogPath);
    Assert(restored[77].SequenceEqual(rewardQuests) &&
        QuestSourceCatalog.FindPendingItems(questItems, restored).SequenceEqual(new[] { 78, 80, 81 }),
        "Saved progress must survive regeneration and select only incomplete items on rerun.");
}
finally
{
    File.Delete(questCatalogPath);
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

var mythicSimGuide = new ClassGuideMapping("https://example.test/mysticsim", "Spec", "Class");
var mythicSimLogs = new List<string>();
const string mythicSimHtml = """
    <section id="raid">
      <div>
        <h3>Head</h3>
        <div>
          <div>
            <a href="https://www.wowhead.com/forever/item=201">BIS head</a>
            <span class="text-q-uncommon/90 block">Enchant Head - Intellect (+8 Intellect)</span>
          </div>
          <a href="https://www.wowhead.com/forever/item=202">Alternative head</a>
        </div>
      </div>
      <div>
        <h3>Wrists</h3>
        <div>
          <div>
            <a href="https://www.wowhead.com/forever/item=203">BIS wrists</a>
            <span class="text-q-uncommon/90 block">Greater Spellpower</span>
          </div>
        </div>
      </div>
      <div>
        <h3>Chest</h3>
        <div>
          <div>
            <a href="https://www.wowhead.com/forever/item=204">BIS chest</a>
            <span class="text-q-uncommon/90 block">Mystic Rugged Armor Kit</span>
          </div>
        </div>
      </div>
      <div>
        <h3>Feet</h3>
        <div>
          <div>
            <a href="https://www.wowhead.com/forever/item=205">BIS feet</a>
            <span class="text-q-uncommon/90 block">Mystic Rugged Armor Kit</span>
          </div>
        </div>
      </div>
    </section>
    """;
var enchantCatalog = new[]
{
    new EnchantSource { EnchantId = 301, Name = "Enchant Head - Intellect", TextureId = "texture301" },
    new EnchantSource { EnchantId = 302, Name = "Enchant Bracer - Greater Spellpower", TextureId = "texture302" },
    new EnchantSource { EnchantId = 303, Name = "Mystic Rugged Armor Kit", TextureId = "texture303" }
};
var parsedMythicSim = MythicSimGuideParser.Parse(mythicSimGuide, "Raid",
    new HtmlParser().ParseDocument(mythicSimHtml), mythicSimLogs.Add, enchantCatalog);
Assert(parsedMythicSim.Item1.Count == 3 &&
    parsedMythicSim.Item1[301].Slot == "Head" &&
    parsedMythicSim.Item1[301].Name == "Enchant Head - Intellect" &&
    parsedMythicSim.Item1[302].Slot == "Wrist" &&
    parsedMythicSim.Item1[303].Slot == "Chest~Feet",
    "MythicSim enchant labels should resolve through the catalog and use the gear slot.");
Assert(parsedMythicSim.Item2.Count == 5 &&
    parsedMythicSim.Item2[202].BisStatus == "Alt",
    "Alternative gear should remain imported as items without duplicating the BIS enchant.");

const string mythicSimNonEnchantHtml = """
    <section id="pre-raid">
      <div><h3>Head</h3><a href="/item=401">Head</a>
        <span class="text-q-uncommon/90">Lesser Arcanum of Voracity (+8 Intellect)</span></div>
      <div><h3>Legs</h3><a href="/item=402">Legs</a>
        <span class="text-q-uncommon/90">Lesser Arcanum of Voracity (+8 Agility)</span></div>
      <div><h3>Ranged</h3><a href="/item=403">Ranged</a>
        <span class="text-q-uncommon/90">Sniper Scope</span></div>
      <div><h3>Chest</h3><a href="/item=404">Chest</a>
        <span class="text-q-uncommon/90">Rugged Armor Kit</span></div>
      <div><h3>Feet</h3><a href="/item=405">Feet</a>
        <span class="text-q-uncommon/90">Unknown Armor Kit</span></div>
    </section>
    """;
var nonEnchantCatalog = new[]
{
    new EnchantSource { EnchantId = 15404, Name = "Lesser Arcanum of Voracity (+8 Intellect)" },
    new EnchantSource { EnchantId = 15402, Name = "Lesser Arcanum of Voracity (+8 Agility)" },
    new EnchantSource { EnchantId = 15400, Name = "Lesser Arcanum of Voracity" },
    new EnchantSource { EnchantId = 12460, Name = "Sniper Scope" },
    new EnchantSource { EnchantId = 19057, Name = "Rugged Armor Kit" }
};
mythicSimLogs.Clear();
var nonEnchants = MythicSimGuideParser.Parse(mythicSimGuide, "PreRaid",
    new HtmlParser().ParseDocument(mythicSimNonEnchantHtml), mythicSimLogs.Add, nonEnchantCatalog).Item1;
Assert(nonEnchants.Count == 4 && nonEnchants[15404].Slot == "Head" &&
    nonEnchants[15402].Slot == "Legs" && !nonEnchants.ContainsKey(15400) &&
    nonEnchants[12460].Slot == "Ranged" && nonEnchants[19057].Slot == "Chest",
    "Qualified arcanums, scopes, and armor kits should match their exact catalog entries.");
Assert(mythicSimLogs.Any(log => log.Contains("Unknown Armor Kit") && log.Contains("not found") && log.Contains("Feet")),
    "Unknown enchant labels and their slots should be reported.");

const string slotEnchantsHtml = """
    <section id="pre-raid">
      <div><h3>Neck</h3><a href="/item=501">Neck</a>
        <span class="text-q-uncommon/90">Agility</span></div>
      <div><h3>Back</h3><a href="/item=502">Back</a>
        <span class="text-q-uncommon/90">Agility</span></div>
      <div><h3>Hands</h3><a href="/item=503">Hands</a>
        <span class="text-q-uncommon/90">Greater Agility</span></div>
      <div><h3>Feet</h3><a href="/item=504">Feet</a>
        <span class="text-q-uncommon/90">Greater Agility</span></div>
      <div><h3>Wrists</h3><a href="/item=505">Wrists</a>
        <span class="text-q-uncommon/90">Agility (+5 Agility)</span></div>
      <div><h3>Chest</h3><a href="/item=506">Chest</a>
        <span class="text-q-uncommon/90">Greater Agility</span></div>
      <div><h3>Main hand</h3><a href="/item=507">Weapon</a>
        <span class="text-q-uncommon/90">Agility</span></div>
    </section>
    """;
var slotEnchantCatalog = new[]
{
    new EnchantSource { EnchantId = 1249059, Name = "Enchant Necklace - Agility" },
    new EnchantSource { EnchantId = 1219587, Name = "Enchant Cloak - Agility" },
    new EnchantSource { EnchantId = 20012, Name = "Enchant Gloves - Greater Agility" },
    new EnchantSource { EnchantId = 20023, Name = "Enchant Boots - Greater Agility" },
    new EnchantSource { EnchantId = 13815, Name = "Enchant Gloves - Agility" },
    new EnchantSource { EnchantId = 13882, Name = "Enchant Bracer - Agility" },
    new EnchantSource { EnchantId = 23800, Name = "Enchant Weapon - Agility" },
    new EnchantSource { EnchantId = 27837, Name = "Enchant 2H Weapon - Agility" }
};
mythicSimLogs.Clear();
var slotEnchants = MythicSimGuideParser.Parse(mythicSimGuide, "PreRaid",
    new HtmlParser().ParseDocument(slotEnchantsHtml), mythicSimLogs.Add, slotEnchantCatalog).Item1;
Assert(slotEnchants.Count == 6 && slotEnchants[1249059].Slot == "Neck" &&
    slotEnchants[1219587].Slot == "Back" && slotEnchants[20012].Slot == "Hands" &&
    slotEnchants[20023].Slot == "Feet" && slotEnchants[13882].Slot == "Wrist" &&
    slotEnchants[27837].Slot == "Main Hand" && !slotEnchants.ContainsKey(23800),
    "Abbreviated enchant names should resolve using the gear slot, including with a qualifier.");
Assert(mythicSimLogs.Any(log => log.Contains("Chest") && log.Contains("not found")) &&
    !mythicSimLogs.Any(log => log.Contains("Main Hand") && log.Contains("multiple")),
    "Incompatible slot matches should be reported, while a Main Hand agility enchant should prefer the 2H entry.");

const string marksmanshipEnchantsHtml = """
    <section id="pre-raid">
      <div><h3>Main hand</h3><a href="/item=280068">Bloody Claws of Attack</a>
        <span class="text-q-uncommon/90">Superior Agility</span></div>
      <div><h3>Off hand</h3><a href="/item=12590">Felstriker</a>
        <span class="text-q-uncommon/90">Mighty Intellect</span></div>
    </section>
    """;
mythicSimLogs.Clear();
var marksmanshipEnchants = MythicSimGuideParser.Parse(mythicSimGuide, "PreRaid",
    new HtmlParser().ParseDocument(marksmanshipEnchantsHtml), mythicSimLogs.Add,
    ItemSourceFileManager.ReadEnchantSources(Path.Combine(AppContext.BaseDirectory, "EnchantSources.lua")).Values).Item1;
Assert(marksmanshipEnchants.Count == 1 && marksmanshipEnchants[23804].Slot == "Off Hand" &&
    marksmanshipEnchants[23804].Name == "Enchant Weapon - Mighty Intellect",
    "Mighty Intellect should resolve for an off-hand weapon using the actual enchant catalog.");
Assert(mythicSimLogs.Any(log => log.Contains("Superior Agility") && log.Contains("Main Hand") && log.Contains("not found")),
    "Superior Agility must not be assigned to a weapon without a matching weapon enchant.");
Console.WriteLine("MythicSim guide parser tests passed.");

var sixtySimGuide = new ClassGuideMapping(
    "https://sixtysim.com/guides/warrior/fury/gear/?fight=bench3&gear=phase1", "Fury", "Warrior");
var sixtySimLogs = new List<string>();
const string sixtySimHtml = """
    <h2 id="phase-1-gear">Phase 1 gear</h2>
    <ol class="gd-gear">
      <li>
        <div class="gd-gear-main">
          <div class="ds-item">
            <span class="ds-item-slot">Head</span>
            <span class="ds-item-text">
              <span class="ds-item-line"><a class="ds-item-name" href="https://www.wowhead.com/forever/item=601">Lionheart Helm</a></span>
            </span>
          </div>
        </div>
        <ul class="gd-gear-alts">
          <li><a class="ds-item-name" href="https://www.wowhead.com/forever/item=602">Alternative Helm</a></li>
        </ul>
      </li>
      <li>
        <div class="gd-gear-main">
          <div class="ds-item">
            <span class="ds-item-slot">Finger 1</span>
            <span class="ds-item-text">
              <span class="ds-item-line"><a class="ds-item-name" href="https://www.wowhead.com/forever/item=603">Ring of Power</a></span>
              <span class="ds-item-sub"><span class="ds-item-enchant">Enchant Ring - Strength</span></span>
            </span>
          </div>
        </div>
      </li>
    </ol>
    <h2 id="pre-raid">Pre-raid gear</h2>
    <p>Pre-raid introduction</p>
    <figure><ol class="gd-gear">
      <li>
        <div class="gd-gear-main">
          <span class="ds-item-slot">Head</span>
          <a class="ds-item-name" href="https://www.wowhead.com/forever/item=605">Pre-raid Helm</a>
          <span class="ds-item-enchant">Enchant Ring - Strength</span>
        </div>
        <ul class="gd-gear-alts">
          <li><a class="ds-item-name" href="https://www.wowhead.com/forever/item=606">Pre-raid Alternative</a></li>
        </ul>
      </li>
    </ol></figure>
    """;
var parsedSixtySim = SixtySimGuideParser.Parse(sixtySimGuide, "Raid",
    new HtmlParser().ParseDocument(sixtySimHtml), sixtySimLogs.Add,
    new[]
    {
        new EnchantSource { EnchantId = 604, Name = "Enchant Ring - Strength", TextureId = "texture604" }
    });
Assert(parsedSixtySim.Item2.Count == 3 &&
    parsedSixtySim.Item2[601].Slot == "Head" &&
    parsedSixtySim.Item2[601].BisStatus == "BIS" &&
    parsedSixtySim.Item2[602].BisStatus == "Alt" &&
    parsedSixtySim.Item2[603].Slot == "Ring" &&
    parsedSixtySim.Item1[604].Slot == "Ring",
    "SixtySim gear pages should import BIS items, alternatives, normalized slots, and enchants.");
var parsedSixtySimPreRaid = SixtySimGuideParser.Parse(sixtySimGuide, "PreRaid",
    new HtmlParser().ParseDocument(sixtySimHtml), sixtySimLogs.Add,
    new[] { new EnchantSource { EnchantId = 604, Name = "Enchant Ring - Strength", TextureId = "texture604" } });
Assert(parsedSixtySimPreRaid.Item2.Count == 2 &&
    parsedSixtySimPreRaid.Item2[605].BisStatus == "BIS" &&
    parsedSixtySimPreRaid.Item2[606].BisStatus == "Alt" &&
    parsedSixtySimPreRaid.Item1[604].Slot == "Head",
    "SixtySim PreRaid imports should use the items and enchants under the Pre-raid heading.");
var missingPreRaidList = new HtmlParser().ParseDocument("""
    <h2 id="pre-raid">Pre-raid gear</h2><p>No list yet</p>
    <h2>Other gear</h2><ol class="gd-gear"></ol>
    """);
try
{
    SixtySimGuideParser.Parse(sixtySimGuide, "PreRaid", missingPreRaidList, sixtySimLogs.Add);
    throw new Exception("A missing PreRaid list should fail instead of using another section.");
}
catch (FormatException ex) when (ex.Message.Contains("PreRaid gear list"))
{
}
var sixtySimMappings = SixtySimImporter.GetMappings("Raid");
var sixtySimPreRaidMappings = SixtySimImporter.GetMappings("PreRaid");
Assert(sixtySimMappings.Any(mapping => mapping.ClassName == "Warrior" && mapping.SpecName == "Fury" &&
    mapping.WebAddress == "https://sixtysim.com/guides/warrior/fury/gear/?fight=bench3&gear=phase1"),
    "SixtySim mappings should use the selected fight and Phase 1 gear page.");
Assert(sixtySimPreRaidMappings.Any(mapping => mapping.ClassName == "Warrior" && mapping.SpecName == "Fury" &&
    mapping.GearSet == "PreRaid" &&
    mapping.WebAddress == "https://sixtysim.com/guides/warrior/fury/gear/?fight=bench3&gear=phase1"),
    "SixtySim PreRaid mappings should use the page containing both gear sets.");
Assert(SixtySimImporter.GearSets.Contains("PreRaid") && SixtySimImporter.GearSets.Contains("Raid") &&
    SixtySimImporter.SpecNames.Contains("PriestDiscipline") &&
    sixtySimMappings.Any(mapping => mapping.ClassName == "Priest" && mapping.SpecName == "Discipline" &&
        mapping.GearSet == "Raid" &&
        mapping.WebAddress == "https://sixtysim.com/guides/priest/discipline/gear/?fight=bench3&gear=phase1"),
    "SixtySim should offer Discipline Priest and its Phase 1 gear page.");
Console.WriteLine("SixtySim guide parser tests passed.");

if (args.Contains("--sixtysim-live"))
{
    var liveMappings = SixtySimImporter.GetMappings("Raid")
        .Where(mapping => (mapping.ClassName == "Druid" && mapping.SpecName == "Restoration") ||
            (mapping.ClassName == "Priest" && mapping.SpecName == "Discipline") ||
            (mapping.ClassName == "Shaman" && mapping.SpecName == "Restoration"))
        .ToDictionary(mapping => mapping.WebAddress);
    Assert(liveMappings.Count == 3, "All three SixtySim live test mappings should exist.");
    var loadedAddresses = new HashSet<string>();
    await Common.LoadFromWebPages(liveMappings.Keys, (address, doc) =>
    {
        var mapping = liveMappings[address];
        var catalog = ItemSourceFileManager.ReadEnchantSources(Path.Combine(AppContext.BaseDirectory, "EnchantSources.lua"));
        var raid = SixtySimGuideParser.Parse(mapping, "Raid", doc, Console.WriteLine, catalog.Values).Item2;
        var preRaid = SixtySimGuideParser.Parse(mapping, "PreRaid", doc, Console.WriteLine, catalog.Values).Item2;
        Assert(raid.Values.Any(item => item.Slot == "Head" && item.BisStatus == "BIS") &&
            preRaid.Values.Any(item => item.Slot == "Head" && item.BisStatus == "BIS") &&
            preRaid.Values.Any(item => item.BisStatus == "Alt") &&
            !raid.Values.Where(item => item.BisStatus == "BIS").Select(item => item.ItemId).ToHashSet()
                .SetEquals(preRaid.Values.Where(item => item.BisStatus == "BIS").Select(item => item.ItemId)),
            $"The SixtySim loader should retrieve distinct Raid and PreRaid lists for {mapping.ClassName} {mapping.SpecName}.");
        loadedAddresses.Add(address);
    }, Console.WriteLine);
    Assert(loadedAddresses.Count == liveMappings.Count, "All SixtySim live pages should load.");
    Console.WriteLine("SixtySim live page loader test passed.");
}

var guidePath = Path.GetTempFileName();
try
{
    ItemSpecFileManager.WriteItemSpec(guidePath, "Druid", "Balance",
        new Dictionary<string, List<EnchantSpec>>
        {
            ["Raid"] = new() { new EnchantSpec { EnchantId = 301, Name = "Enchant", Slot = "Head" } }
        },
        new Dictionary<string, List<ItemSpec>>
        {
            ["PreRaid"] = new() { new ItemSpec { ItemId = 201, Name = "Item", Slot = "Head", BisStatus = "BIS" } }
        });
    var generated = File.ReadAllText(guidePath);
    Assert(generated.Contains("local specPreRaid = LBIS:RegisterSpec(LBIS.L[\"Druid\"], LBIS.L[\"Balance\"], LBIS.L[\"PreRaid\"])") &&
        generated.Contains("local specRaid = LBIS:RegisterSpec(LBIS.L[\"Druid\"], LBIS.L[\"Balance\"], LBIS.L[\"Raid\"])") &&
        generated.Contains("LBIS:AddEnchant(specRaid,") && generated.Contains("LBIS:AddItem(specPreRaid,"),
        "Generated guides must register each gear set used by items or enchants.");
}
finally
{
    File.Delete(guidePath);
}

var localizationTestPath = Path.Combine(Path.GetTempPath(), $"lbis-localization-{Guid.NewGuid():N}");
Assert(LocalizationFileManager.FormatLocalizationAssignment("Eric \"The Swift\"", "Eric \"El Veloz\"") ==
    "  LBIS.L[\"Eric \\\"The Swift\\\"\"] = \"Eric \\\"El Veloz\\\"\";\n" &&
    LocalizationFileManager.FormatLocalizationAssignment("Path\\Name", "one\ntwo") ==
    "  LBIS.L[\"Path\\\\Name\"] = \"one\\ntwo\";\n",
    "Generated localization keys and values must escape quotes, backslashes, and newlines.");
try
{
    Directory.CreateDirectory(Path.Combine(localizationTestPath, "DB"));
    Directory.CreateDirectory(Path.Combine(localizationTestPath, "UI"));
    Directory.CreateDirectory(Path.Combine(localizationTestPath, "Localization"));
    File.WriteAllText(Path.Combine(localizationTestPath, "Localization", "localization.zones.lua"), """
        local clientAreas = {
            { "Client Zone", 123 },
            { "Shared Zone", 456 },
        };
        """);
    var itemSourcePath = Path.Combine(localizationTestPath, "DB", "roundtrip-items.lua");
    var itemSources = new SortedDictionary<int, ItemSource>
    {
        [1] = new ItemSource
        {
            Name = "Item", SourceType = "LBIS.L[\"Drop\"]", Source = "LBIS.L[\"Boss\"]",
            SourceNumber = "0", SourceLocation = "\"LBIS.L[example]\"..\"~\"..LBIS.L[\"Alcaz Prison\"]"
        }
    };
    ItemSourceFileManager.WriteItemSources(itemSources, itemSourcePath);
    var generatedSources = File.ReadAllText(itemSourcePath);
    Assert(generatedSources.Contains("Source = LBIS.L[\"Boss\"]") &&
        generatedSources.Contains("SourceLocation = \"LBIS.L[example]\"..\"~\"..LBIS.Z[\"Alcaz Prison\"]"),
        "Generated item source locations must use zone lookup without altering source names or string literals.");
    ItemSourceFileManager.WriteItemSources(ItemSourceFileManager.ReadItemSources(itemSourcePath), itemSourcePath);
    Assert(File.ReadAllText(itemSourcePath) == generatedSources, "Item source zone lookups must survive regeneration.");

    var localizedQuestSources = new SortedDictionary<int, ItemSource>
    {
        [77] = new ItemSource
        {
            Name = "Quest item", SourceType = "LBIS.L[\"Quest\"]",
            Source = "LBIS.L[\"First quest\"]..\" & \"..LBIS.L[\"Second quest\"]",
            SourceNumber = "0", SourceLocation = "\"\""
        },
        [78] = new ItemSource
        {
            Name = "Mixed item", SourceType = "LBIS.L[\"Drop\"]..\"~\"..LBIS.L[\"Quest\"]",
            Source = "LBIS.L[\"Same\"]..\"~\"..LBIS.L[\"Same\"]..\" & \"..LBIS.L[\"A=B\"]",
            SourceNumber = "0~0", SourceLocation = "\"\""
        },
        [79] = new ItemSource
        {
            Name = "Quoted quest", SourceType = "LBIS.L[\"Quest\"]",
            Source = "LBIS.L[\"Eric \\\"The Swift\\\"\"]", SourceNumber = "0", SourceLocation = "\"\""
        }
    };
    var localizedQuestCatalog = new SortedDictionary<int, List<QuestSource>>
    {
        [77] = rewardQuests,
        [78] = new() { new QuestSource(100, "Same"), new QuestSource(101, "A=B") },
        [79] = new() { new QuestSource(103, "Eric \"The Swift\"") }
    };
    var questNamesPath = Path.Combine(localizationTestPath, "Localization", "questnames.lua");
    ItemSourceFileManager.WriteItemSources(localizedQuestSources, itemSourcePath, localizedQuestCatalog, questNamesPath);
    generatedSources = File.ReadAllText(itemSourcePath);
    Assert(generatedSources.Contains("LBIS.L[\"First quest\"]..\" & \"..LBIS.Q[456]") &&
        generatedSources.Contains("LBIS.L[\"Same\"]..\"~\"..LBIS.Q[100]..\" & \"..LBIS.Q[101]") &&
        generatedSources.Contains("Source = LBIS.Q[103]") &&
        File.ReadAllText(questNamesPath).Contains("[103] = \"Eric \\\"The Swift\\\"\""),
        "Only unambiguous matching quest segments may use client quest titles.");
    ItemSourceFileManager.WriteItemSources(ItemSourceFileManager.ReadItemSources(itemSourcePath), itemSourcePath, localizedQuestCatalog);
    Assert(File.ReadAllText(itemSourcePath) == generatedSources,
        "Quest source expressions, including equals signs, must survive regeneration.");
    localizedQuestCatalog[78].Add(new QuestSource(102, "Same"));
    ItemSourceFileManager.WriteItemSources(ItemSourceFileManager.ReadItemSources(itemSourcePath), itemSourcePath, localizedQuestCatalog);
    Assert(!File.ReadAllText(itemSourcePath).Contains("LBIS.Q[100]"),
        "Regeneration must stop using a quest ID if its name becomes ambiguous.");
    localizedQuestSources[77].Source = "LBIS:QuestSource(77, function() return LBIS:QuestName(456, LBIS.L[\"Second quest\"]) end)";
    ItemSourceFileManager.WriteItemSources(new SortedDictionary<int, ItemSource> { [77] = localizedQuestSources[77] },
        itemSourcePath, new SortedDictionary<int, List<QuestSource>>(), questNamesPath);
    Assert(File.ReadAllText(itemSourcePath).Contains("LBIS.Q[456]") &&
        File.ReadAllText(questNamesPath).Contains("[456] = \"Second quest\""),
        "Legacy quest fallbacks must migrate even when their catalog entry is unavailable.");
    try
    {
        ItemSourceFileManager.WriteItemSources(ItemSourceFileManager.ReadItemSources(itemSourcePath), itemSourcePath,
            new SortedDictionary<int, List<QuestSource>>(), questNamesPath);
        throw new Exception("Missing English quest names must prevent generation.");
    }
    catch (InvalidDataException)
    {
    }

    var enchantSourcePath = Path.Combine(localizationTestPath, "DB", "roundtrip-enchants.lua");
    var enchantSources = new SortedDictionary<int, EnchantSource>
    {
        [2] = new EnchantSource
        {
            Name = "Enchant", DesignId = 10, Source = "LBIS.L[\"Vendor\"]",
            SourceLocation = "LBIS.L[\"Stormwind City\"]..\" & \"..LBIS.L[\"Alcaz Prison\"]", TextureId = "10"
        }
    };
    ItemSourceFileManager.WriteEnchantSources(enchantSources, enchantSourcePath);
    var generatedEnchants = File.ReadAllText(enchantSourcePath);
    Assert(generatedEnchants.Contains("SourceLocation = LBIS.Z[\"Stormwind City\"]..\" & \"..LBIS.Z[\"Alcaz Prison\"]"),
        "Generated enchant source locations must use zone lookups.");
    ItemSourceFileManager.WriteEnchantSources(ItemSourceFileManager.ReadEnchantSources(enchantSourcePath), enchantSourcePath);
    Assert(File.ReadAllText(enchantSourcePath) == generatedEnchants, "Enchant zone lookups must survive regeneration.");
    File.Delete(itemSourcePath);
    File.Delete(questNamesPath);
    File.Delete(enchantSourcePath);

    var roundTripPath = Path.Combine(localizationTestPath, "Localization", "roundtrip.lua");
    File.WriteAllText(roundTripPath, "if GetLocale() then\n" +
        LocalizationFileManager.FormatLocalizationAssignment("Eric \"The Swift\"", "Eric \"El Veloz\"") +
        LocalizationFileManager.FormatLocalizationAssignment("Path\\Name", "one\ntwo") + "end");
    var roundTrip = LocalizationFileManager.ReadExistingTranslations(roundTripPath);
    Assert(roundTrip["Eric \"The Swift\""] == "Eric \"El Veloz\"" && roundTrip["Path\\Name"] == "one\ntwo",
        "Existing localization assignments must preserve escaped keys and values when regenerated.");
    File.WriteAllText(Path.Combine(localizationTestPath, "DB", "ItemSources.lua"), """
        LBIS.L["Translated"] = LBIS.L["Missing"]
        LBIS.L["Same"] = LBIS.Z["Empty"]
        LBIS.L["Eric \"The Swift\""] = LBIS.L['Single']
        LBIS.L["Druid"] = LBIS.L[dynamicKey]
        LBIS:QuestName(123, "Client Quest")
        -- LBIS.L["Commented"]
        --[=[ LBIS.L["BlockComment"] ]=]
        local text = "LBIS.L[\"StringLiteral\"]"
        local longText = [=[ LBIS.L["LongString"] ]=]
        """);
    File.WriteAllText(Path.Combine(localizationTestPath, "UI", "Test.lua"), """local x = LBIS.L["Missing"]""");
    var locale = """
        if GetLocale() then
          LBIS.L["Translated"] = "Translation";
          LBIS.L["Same"] = "Same";
          LBIS.L["Eric \"The Swift\""] = "Eric";
          LBIS.L["Empty"] = "";
        -- LBIS.L["Missing"] = "Commented translation";
          LBIS.L["Broken\"] = "invalid";
        end
        """;
    foreach (var language in new[] { "deDE", "esES", "esMX", "frFR", "koKR", "ruRU", "zhCN", "zhTW" })
        File.WriteAllText(Path.Combine(localizationTestPath, "Localization", $"localization.{language}.lua"), locale);

    try
    {
        LocalizationFileManager.ReadExistingTranslations(Path.Combine(localizationTestPath, "Localization", "localization.deDE.lua"));
        throw new Exception("Invalid localization assignments must be reported before regeneration.");
    }
    catch (InvalidDataException)
    {
    }

    var before = File.ReadAllText(Path.Combine(localizationTestPath, "Localization", "localization.deDE.lua"));
    var localizationReport = LocalizationReport.Generate(localizationTestPath);
    Assert(localizationReport.Contains("deDE: 3/6 present; 3 missing") &&
        localizationReport.Contains("  Missing [DB/ItemSources.lua, UI/Test.lua]") &&
        localizationReport.Contains("  Empty [DB/ItemSources.lua]") &&
        localizationReport.Contains("  Single [DB/ItemSources.lua]") &&
        localizationReport.Contains("localization.deDE.lua at lines 7") &&
        !localizationReport.Contains("  Commented [") &&
        !localizationReport.Contains("  BlockComment [") &&
        !localizationReport.Contains("  StringLiteral [") &&
        !localizationReport.Contains("  LongString [") &&
        !localizationReport.Contains("  Client Quest [") &&
        !localizationReport.Contains("  Druid [") &&
        before == File.ReadAllText(Path.Combine(localizationTestPath, "Localization", "localization.deDE.lua")),
        "Localization reports must count static keys, flag invalid assignments, and leave locale files unchanged.");

    File.WriteAllText(Path.Combine(localizationTestPath, "UI", "Test.lua"), """
        LBIS.Z["Client Zone"]
        LBIS.Z["Shared Zone"]
        LBIS.L["Shared Zone"]
        LBIS.Z["Unknown Zone"]
        """);
    var zoneReport = LocalizationReport.Generate(localizationTestPath);
    Assert(!zoneReport.Contains("  Client Zone [") &&
        zoneReport.Contains("  Shared Zone [UI/Test.lua]") &&
        zoneReport.Contains("  Unknown Zone [UI/Test.lua]"),
        "Only mapped zone references should be excluded; direct legacy and unmapped zone references still need translations.");

    var professionKeys = new[] { "Engineering (125)", "Engineering (130)", "Engineering (140)", "Missing" };
    var professionLabels = new Dictionary<string, string> { ["Engineering"] = "Ingenieurskunst" };
    var exceptions = new Dictionary<string, string> { ["Engineering (130)"] = "Special translation" };
    var generatedLocale = LocalizationFileManager.GenerateLocalizationFile("deDE", professionKeys, exceptions,
        professionLabels, new Dictionary<string, string>());
    Assert(generatedLocale.Contains("LBIS.ProfessionLabels[\"Engineering\"] = \"Ingenieurskunst\";") &&
        generatedLocale.Contains("LBIS.L[\"Engineering (130)\"] = \"Special translation\";") &&
        !generatedLocale.Contains("LBIS.L[\"Engineering (125)\"]") &&
        !generatedLocale.Contains("LBIS.L[\"Engineering (140)\"]") &&
        !generatedLocale.Contains("LBIS.L[\"Missing\"]") && !generatedLocale.Contains("--"),
        "Generated catalogs must retain compact profession labels and explicit exceptions without missing-entry comments.");
    File.WriteAllText(roundTripPath, generatedLocale);
    var (roundTripTranslations, roundTripProfessions) = LocalizationFileManager.ReadExistingCatalog(roundTripPath);
    Assert(LocalizationFileManager.GenerateLocalizationFile("deDE", professionKeys, roundTripTranslations,
        roundTripProfessions, new Dictionary<string, string>()) == generatedLocale,
        "Regenerating a compact catalog must preserve profession labels and exceptions.");
    File.WriteAllText(Path.Combine(localizationTestPath, "DB", "ItemSources.lua"), """
        LBIS.L["Engineering (125)"]
        LBIS.L["Engineering (130)"]
        LBIS.L["Engineering (140)"]
        LBIS.L["Missing"]
        """);
    File.WriteAllText(Path.Combine(localizationTestPath, "UI", "Test.lua"), "");
    foreach (var language in new[] { "deDE", "esES", "esMX", "frFR", "koKR", "ruRU", "zhCN", "zhTW" })
        File.WriteAllText(Path.Combine(localizationTestPath, "Localization", $"localization.{language}.lua"), generatedLocale);
    var compactReport = LocalizationReport.Generate(localizationTestPath);
    Assert(compactReport.Contains("deDE: 3/4 present; 1 missing") &&
        compactReport.Contains("  Missing [DB/ItemSources.lua]") &&
        !compactReport.Contains("  Engineering (125) [") && !compactReport.Contains("WARNING"),
        "The localization report must recognize compact profession translations and still report missing keys.");
    exceptions["Engineering (140)"] = "";
    File.WriteAllText(Path.Combine(localizationTestPath, "Localization", "localization.deDE.lua"),
        LocalizationFileManager.GenerateLocalizationFile("deDE", professionKeys, exceptions,
            professionLabels, new Dictionary<string, string>()));
    compactReport = LocalizationReport.Generate(localizationTestPath);
    Assert(compactReport.Contains("deDE: 2/4 present; 2 missing") &&
        compactReport.Contains("  Engineering (140) [DB/ItemSources.lua]"),
        "An explicit empty translation must take precedence over a profession label in the report.");
    Console.WriteLine("Localization report tests passed.");
}
finally
{
    Directory.Delete(localizationTestPath, true);
}

if (args.Contains("--localization-report"))
    Console.WriteLine(LocalizationReport.Generate(Path.GetFullPath("LoonBestInSlot")));
