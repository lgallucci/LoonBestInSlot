using AddonManager.FileManagers;
using AddonManager.Models;
using Newtonsoft.Json;
using System.IO;
using System.Security;
using AngleSharp.Html.Dom;
using AngleSharp.Dom;
using System.Text.RegularExpressions;

namespace AddonManager;

public class SlotSwaps
{
    private Dictionary<string, string> _slotSwaps = new Dictionary<string, string>()
    {
    };
    
    // Setting up indexers
    public string this[string i]
    {
        // get indexer allows square brackets to read data
        get
        {
            if (this._slotSwaps.ContainsKey(i))
                return _slotSwaps[i];
            else if (string.IsNullOrWhiteSpace(i))
                return "unknown";
            throw new KeyNotFoundException($"Slot '{i}' not found in slot swaps.");
        }
    }

    public string GetSlot(string slotName)
    {
        if (this._slotSwaps.ContainsKey(slotName))
            return _slotSwaps[slotName];
        else if (string.IsNullOrWhiteSpace(slotName))
            return "unknown";
        else 
            return string.Empty;
    }
}

public class WowheadImporter : GuideImporter
{
    private static SlotSwaps _slotSwaps = new SlotSwaps();
    private class ImportItemSource
    {
        public string SourceType { get; set; } = string.Empty;
        public string Source { get; set; } = string.Empty;
        public string SourceNumber { get; set; } = string.Empty;
        public string SourceLocation { get; set; } = string.Empty;
        public string SourceFaction { get; set; } = "B";
    }

    private class CsvLootTable
    {
        public int ItemId { get; set; }
        public List<ImportItemSource> ItemSource { get; private set; } = new List<ImportItemSource>();
        public string Name { get; set; } = string.Empty;
        public bool IsLegacy { get; set; }

        internal void AddItem(ImportItemSource importItemSource)
        {
            if (!ItemSource.Any(i => i.Source == importItemSource.Source))
            {
                ItemSource.Add(importItemSource);
            }
        }
    }

    private static List<string> _allowedSlots = new List<string>()
    { "Head", "Shoulder", "Back", "Chest", "Wrist", "Hands", "Waist", "Legs", "Feet", "Neck", "Ring",
    "Trinket", "Main Hand", "Off Hand", "Main Hand~Off Hand", "Ranged"};

    private static HashSet<int> _tierTokens = new HashSet<int>
    {
        279024, 279025, 279026,
        279028, 279029, 279030,
        279031, 279032, 279033,
        279034, 279035, 279036,
        279037, 279038, 279039,
        279040, 279041, 279042,
    };

    public override bool VerifyGuide(List<ItemSpec> items)
    {
        bool verificationSucceeded = true;
        var requiredWords = new string[] { "BIS", "Alt" };
        var allowableWords = new string[] { "Stam", "Mit", "Thrt", "FFB", "Melee", "Ranged" };

        foreach (var item in items)
        {
            if (!_allowedSlots.Contains(item.Slot))
                throw new VerificationException($"Item ({item.Name}) created with slot ({item.Slot})");

            foreach (var bisSlashSplit in item.BisStatus.Split("/"))
            {
                var firstWord = true;
                foreach (var bisWord in bisSlashSplit.Split(" "))
                {
                    if (firstWord)
                    {
                        if (bisWord != null && !requiredWords.Any((w) => w == bisWord))
                            throw new VerificationException($"Item ({item.Name}) created with word ({bisWord})");
                        firstWord = false;
                    }
                    else
                    {
                        if (bisWord != null && !allowableWords.Any((w) => w == bisWord))
                            throw new VerificationException($"Item ({item.Name}) created with word ({bisWord})");
                    }
                }
            }
        }
        return verificationSucceeded;
    }

    public override async Task ImportClasses(IEnumerable<ClassGuideMapping> specList, string gearSet, CancellationToken cancelToken, Action<string> logFunc)
    {
        var addresses = new List<string>();
        var addressToSpec = new Dictionary<string, List<ClassGuideMapping>>();
        foreach (var specMapping in specList)
        {
            if (!addresses.Contains(specMapping.WebAddress))
            {
                addresses.Add(specMapping.WebAddress);
                addressToSpec.Add(specMapping.WebAddress, new List<ClassGuideMapping> { specMapping });
            } else
            {
                addressToSpec[specMapping.WebAddress].Add(specMapping);
            }            
        }

        await Common.LoadFromWebPages(addresses, async (address, doc) =>
        {
            var addressSpecList = addressToSpec[address];
            foreach(var spec in addressSpecList)
            {
                try
                {
                    string result = await ImportClassInternal(spec, gearSet, doc, (s) => { }, cancelToken,
                        message => logFunc($"{spec.ClassName} {spec.SpecName} ({gearSet}): {message}"));

                    logFunc($"{spec.ClassName} {spec.SpecName} Completed! - Verification Passed!");
                }
                catch (VerificationException vex)
                {
                    logFunc($"{spec.ClassName} {spec.SpecName} Completed! - Verification Failed! - {vex.Message.Substring(0, vex.Message.Length > 150 ? 150 : vex.Message.Length - 1)}...");
                }
                catch (ParseException ex)
                {
                    logFunc($"{spec.ClassName} {spec.SpecName} Failed! - {ex.Message.Substring(0, 150)}...");
                }
            }
        }, logFunc, cancelToken);

        logFunc($"Done!");
    }

    public override async Task<string> ImportClass(ClassGuideMapping classGuide,string gearSet, CancellationToken cancelToken, Action<string> logFunc)
    {
        var result = string.Empty;

        var doc = await Common.LoadFromWebPage(classGuide.WebAddress, logFunc, cancelToken);

        if (doc != null)
            result = await ImportClassInternal(classGuide, gearSet, doc, logFunc, cancelToken);

        return result;
    }

    protected virtual (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) ParseGuide(
        ClassGuideMapping classGuide, string gearSet, IHtmlDocument doc, Action<string> logFunc)
        => new WowheadGuideParser().ParseWowheadGuide(classGuide, doc, logFunc);

    private async Task<string> ImportClassInternal(ClassGuideMapping classGuideMapping, string gearSet, IHtmlDocument doc,
        Action<string> logFunc, CancellationToken cancelToken, Action<string>? parserLogFunc = null)
    {
        var sb = new StringBuilder();
        (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) itemsAndEnchants;
        try
        {
            var className = $"{classGuideMapping.ClassName.Replace(" ", "")}{classGuideMapping.SpecName}";
            if (classGuideMapping != null && classGuideMapping.WebAddress != "do_not_use")
            {
                var guide = ItemSpecFileManager.ReadGuide(Constants.CombinePath(Constants.AddonPath, $@"\Guides\{className.Replace(" ", "")}.lua"));

                itemsAndEnchants = ParseGuide(classGuideMapping, gearSet, doc, parserLogFunc ?? logFunc);

                var jsonFileString = File.ReadAllText(Constants.CombinePath(Constants.ItemDbPath, @$"\ItemSlots.json"));
                var itemSlots = JsonConvert.DeserializeObject<Dictionary<int, string>>(jsonFileString) ?? new Dictionary<int, string>();
                foreach (var item in itemsAndEnchants.Item2)
                {
                    if (cancelToken.IsCancellationRequested)
                        break;

                    if (item.Value.Slot == "unknown")
                    {
                        if (itemSlots.ContainsKey(item.Value.ItemId))
                        {
                            item.Value.Slot = itemSlots[item.Value.ItemId];
                        }
                        else
                        {
                            item.Value.Slot = await GetSlotFromItemId(item.Value.ItemId, logFunc);
                            itemSlots.TryAdd(item.Value.ItemId, item.Value.Slot);
                        }
                    }
                }
                File.WriteAllText(Constants.CombinePath(Constants.ItemDbPath, @$"\ItemSlots.json"), JsonConvert.SerializeObject(itemSlots, Formatting.Indented));

                guide.Item1[gearSet] = itemsAndEnchants.Item1.Values.ToList();

                if (!guide.Item2.ContainsKey(gearSet))
                    guide.Item2.Add(gearSet, new List<ItemSpec>());
                else
                    guide.Item2[gearSet].Clear();
                guide.Item2[gearSet].AddRange(itemsAndEnchants.Item2.Values.ToList());

                WriteEnchantsInternal(guide.Item1[gearSet], logFunc);
                WriteItemsInternal(guide.Item2[gearSet], logFunc);
                ItemSpecFileManager.WriteItemSpec(Constants.CombinePath(Constants.AddonPath, $@"\Guides\{className.Replace(" ", "")}.lua"), 
                    classGuideMapping.ClassName, classGuideMapping.SpecName,
                    guide.Item1, guide.Item2);
            }
            else
            {
                throw new ParseException($"Couldn't find spec: {className}");
            }
        }
        catch (Exception ex)
        {
            throw new ParseException(ex.ToString(), ex);
        }
        VerifyGuide(itemsAndEnchants.Item2.Values.ToList());
        return sb.ToString();
    }

    private static async Task<string> GetSlotFromItemId(int itemId, Action<string> writeToLog)
    {
        var doc = await Common.LoadFromWebPage($"https://www.wowhead.com/forever/item={itemId}", writeToLog);

        if (doc == null)
        {
            throw new InvalidOperationException($"Failed to load item page for item ID {itemId}.");
        }

        var breadcrumb = doc.QuerySelector(".breadcrumb");
        if (breadcrumb == null)
        {
            throw new InvalidOperationException($"Failed to load item page for item ID {itemId}.");
        }

        var lastBreadcrumb = breadcrumb.LastElementChild;
        if (lastBreadcrumb == null)
        {
            throw new InvalidOperationException($"Failed to load item page for item ID {itemId}.");
        }
        
        if (lastBreadcrumb.TextContent.Contains("..."))
        {
            lastBreadcrumb = lastBreadcrumb.PreviousElementSibling;
        }

        return _slotSwaps[lastBreadcrumb?.TextContent?.Trim() ?? ""];
    }

    private static void WriteItemsInternal(List<ItemSpec> items, Action<string> logFunc)
    {
        var itemSources = ItemSourceFileManager.ReadItemSources();

        foreach (var item in items)
        {
            if (items.Count(i => i.Slot == item.Slot) == 1)
            {
                if (!itemSources.ContainsKey(item.ItemId) && item.ItemId > 0)
                {
                    itemSources.Add(item.ItemId, new ItemSource
                    {
                        ItemId = item.ItemId,
                        Name = item.Name,
                        SourceType = "LBIS.L[\"unknown\"]",
                        Source = "LBIS.L[\"unknown\"]",
                        SourceNumber = "0",
                        SourceLocation = "LBIS.L[\"unknown\"]"
                    });
                }
                item.BisStatus = "BIS";

                logFunc($"{item.ItemId}: {item.Name} - {item.Slot} - {item.BisStatus}");
            }
            if (!itemSources.ContainsKey(item.ItemId) && item.ItemId > 0)
            {
                itemSources.Add(item.ItemId, new ItemSource
                {
                    ItemId = item.ItemId,
                    Name = item.Name,
                    SourceType = "LBIS.L[\"unknown\"]",
                    Source = "LBIS.L[\"unknown\"]",
                    SourceNumber = "0",
                    SourceLocation = "LBIS.L[\"unknown\"]"
                });
            }

            logFunc($"{item.ItemId}: {item.Name} - {item.Slot} - {item.BisStatus}");
        }

        ItemSourceFileManager.WriteItemSources(itemSources);
    }

    private static void WriteEnchantsInternal(List<EnchantSpec> enchants, Action<string> logFunc)
    {
        var enchantSources = ItemSourceFileManager.ReadEnchantSources();

        foreach (var enchant in enchants)
        {
            if (!enchantSources.ContainsKey(enchant.EnchantId) && enchant.EnchantId > 0)
            {
                enchantSources.Add(enchant.EnchantId, new EnchantSource
                {
                    EnchantId = enchant.EnchantId,
                    DesignId = 99999,
                    Name = enchant.Name,
                    Source = "\"unknown\"",
                    SourceLocation = "\"unknown\"",
                    TextureId = enchant.TextureId
                });
            }

            logFunc($"{enchant.EnchantId}: {enchant.Name} - {enchant.Slot}");
        }

        ItemSourceFileManager.WriteEnchantSources(enchantSources);
    }

    public override void RefreshItems()
    {
        var itemSources = ItemSourceFileManager.ReadItemSources();
        var csvLootTable = new Dictionary<int, CsvLootTable>();

        GetItems(csvLootTable, "DungeonItemList");
        GetItems(csvLootTable, "RaidItemList");
        GetItems(csvLootTable, "EmblemItemList");
        GetItems(csvLootTable, "PvPItemList");
        GetItems(csvLootTable, "ReputationItemList");
        GetItems(csvLootTable, "ProfessionItemList");
        GetItems(csvLootTable, "VendorItemList");

        UpdateTierPieces(csvLootTable, itemSources);

        foreach (var csvItem in csvLootTable)
        {
            if (!itemSources.ContainsKey(csvItem.Key))
            {
                itemSources.Add(csvItem.Key, new ItemSource
                {
                    ItemId = csvItem.Value.ItemId,
                    Name = csvItem.Value.Name,
                    SourceType = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.SourceType)).Distinct()),
                    Source = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.Source))),
                    SourceNumber = string.Join("~", csvItem.Value.ItemSource.Select(s => s.SourceNumber)),
                    SourceLocation = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.SourceLocation))),
                    SourceFaction = string.Join("..\"~\"..", csvItem.Value.ItemSource.First().SourceFaction)
                });
            }
            else
            {
                if (itemSources[csvItem.Key].SourceType == "LBIS.L[\"PvP\"]")
                {
                    itemSources[csvItem.Key].Source = AddLocalizeText("Unavailable");
                    itemSources[csvItem.Key].SourceLocation = AddLocalizeText("Unavailable");
                }
                else if (itemSources[csvItem.Key].SourceType.Contains("PvP"))
                {
                    itemSources[csvItem.Key].SourceType = AddLocalizeText("unknown");
                    itemSources[csvItem.Key].SourceNumber = "unknown";
                    itemSources[csvItem.Key].Source = AddLocalizeText("unknown");
                    itemSources[csvItem.Key].SourceLocation = AddLocalizeText("unknown");
                }

                //TODO ADD THE LBIS.L HERE AND NOWHERE ELSE !
                if (csvItem.Value.IsLegacy)
                {
                    itemSources[csvItem.Key].SourceType = "LBIS.L[\"Legacy\"]";
                    itemSources[csvItem.Key].Source = "\"\""; //string.Join("..\"~\"..", csvItem.ItemSource.Select(s => AddLocalizeText(s.Source)));
                    itemSources[csvItem.Key].SourceNumber = ""; //string.Join("~", csvItem.ItemSource.Select(s => s.SourceNumber));
                    itemSources[csvItem.Key].SourceLocation = "\"\""; //string.Join("..\"~\"..", csvItem.ItemSource.Select(s => AddLocalizeText(s.SourceLocation)));
                }
                else
                {
                    itemSources[csvItem.Key].SourceType = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.SourceType)).Distinct());
                    itemSources[csvItem.Key].Source = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.Source)));
                    itemSources[csvItem.Key].SourceNumber = string.Join("~", csvItem.Value.ItemSource.Select(s => s.SourceNumber));
                    itemSources[csvItem.Key].SourceLocation = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.SourceLocation)));
                    itemSources[csvItem.Key].SourceFaction = string.Join("..\"~\"..", csvItem.Value.ItemSource.First().SourceFaction);
                }
            }
            if (_tierTokens.Contains(csvItem.Key))
            {
                itemSources[csvItem.Key].SourceType = "LBIS.L[\"Token\"]";
            }
        }

        ItemSourceFileManager.WriteItemSources(itemSources);
    }

    private static List<string> _dungeons = new List<string>() { "zul'gurub", "zul'aman", };

    private static bool IsDungeonName(string location)
    {
        return _dungeons.Contains(location.ToLower());
    }

    private static string AddLocalizeText(string source)
    {
        if (string.IsNullOrWhiteSpace(source))
            return "\"\"";
        else if (Int32.TryParse(source, out int result))
            return $"\"{source}\"";

        StringBuilder sb = new StringBuilder();
        if (source.Contains("&"))
        {
            var stringSplit = source.Split('&');

            var first = true;
            foreach (var split in stringSplit)
            {
                if (first != true)
                    sb.Append("..\" & \"..");

                sb.Append($"LBIS.L[\"{split.Replace("\"", "\\\"").Trim()}\"]");

                first = false;
            }
        }
        else
        {
            var stringSplit = source.Split("~");
            var first = true;
            foreach (var split in stringSplit)
            {
                if (first != true)
                    sb.Append("..\"~\"..");

                sb.Append($"LBIS.L[\"{split.Replace("\"", "\\\"").Trim()}\"]");

                first = false;
            }
        }

        return sb.ToString();
    }

    private static void UpdateTierPieces(Dictionary<int, CsvLootTable> csvLootTable, SortedDictionary<int, ItemSource> itemSources)
    {
        var jsonFileString = File.ReadAllText(Constants.CombinePath(Constants.ItemDbPath, @$"\TierSetList.json"));
        DatabaseItems tierPieces = JsonConvert.DeserializeObject<DatabaseItems>(jsonFileString) ?? new DatabaseItems();

        foreach (var tierPiece in tierPieces.Items)
        {
            int tokenKey = -99;
            var tokenKeys = tierPiece.Value.SourceNumber.Split("~");
            foreach (var key in tokenKeys)
            {
                var intKey = Int32.Parse(key);
                if (_tierTokens.Contains(intKey))
                    tokenKey = intKey;
                continue;
            }

            if (itemSources.ContainsKey(tierPiece.Key) && _tierTokens.Contains(tokenKey))
            {
                if (csvLootTable.ContainsKey(tierPiece.Key))
                {
                    if (!csvLootTable[tierPiece.Key].IsLegacy)
                    {
                        //only if tokenKey is actual token
                        foreach (var source in csvLootTable[tokenKey].ItemSource)
                        {
                            csvLootTable[tierPiece.Key].AddItem(new ImportItemSource
                            {
                                SourceType = tierPiece.Value.SourceType,
                                Source = source.Source,
                                SourceNumber = tierPiece.Value.SourceNumber,
                                SourceLocation = source.SourceLocation,
                                SourceFaction = tierPiece.Value.SourceFaction
                            });
                        }
                    }
                }
                else
                {
                    var newLootTable = new CsvLootTable
                    {
                        ItemId = tierPiece.Key,
                        Name = itemSources[tierPiece.Key].Name
                    };
                    foreach (var source in csvLootTable[tokenKey].ItemSource)
                    {
                        var sourceText = source.Source;
                        if (source.SourceType == "Dungeon Token")
                        { 
                            sourceText = sourceText + " (" + source.SourceNumber + ")";
                        }

                        newLootTable.AddItem(new ImportItemSource
                        {
                            SourceType = tierPiece.Value.SourceType,
                            Source = sourceText,
                            SourceNumber = tierPiece.Value.SourceNumber,
                            SourceLocation = source.SourceLocation,
                            SourceFaction = tierPiece.Value.SourceFaction
                        });
                    }
                    csvLootTable.Add(tierPiece.Key, newLootTable);
                }
            }
        }
    }

    public override void ImportNewItems()
    {
        var itemSources = ItemSourceFileManager.ReadItemSources();
        var csvLootTable = new Dictionary<int, CsvLootTable>();

        GetItems(csvLootTable, "DungeonItemList");
        GetItems(csvLootTable, "RaidItemList");
        GetItems(csvLootTable, "EmblemItemList");
        GetItems(csvLootTable, "PvPItemList");
        GetItems(csvLootTable, "ReputationItemList");
        GetItems(csvLootTable, "ProfessionItemList");

        foreach (var csvItem in csvLootTable)
        {
            if (!itemSources.ContainsKey(csvItem.Key))
            {
                itemSources.Add(csvItem.Key, new ItemSource
                {
                    ItemId = csvItem.Value.ItemId,
                    Name = csvItem.Value.Name,
                    SourceType = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.SourceType)).Distinct()),
                    Source = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.Source))),
                    SourceNumber = string.Join("~", csvItem.Value.ItemSource.Select(s => s.SourceNumber)),
                    SourceLocation = string.Join("..\"~\"..", csvItem.Value.ItemSource.Select(s => AddLocalizeText(s.SourceLocation))),
                    SourceFaction = string.Join("..\"~\"..", csvItem.Value.ItemSource.First().SourceFaction)
                });
            }
        }

        ItemSourceFileManager.WriteItemSources(itemSources);
    }

    private static void GetItems(Dictionary<int, CsvLootTable> csvLootTable, string fileName)
    {
        //Read file into dictionary
        DatabaseItems dbItem;
        var jsonFileString = File.ReadAllText(Constants.CombinePath(Constants.ItemDbPath, @$"\{fileName}.json"));
        dbItem = JsonConvert.DeserializeObject<DatabaseItems>(jsonFileString) ?? new DatabaseItems();

        AddToCsvLootTable(dbItem, csvLootTable);
    }

    private static void AddToCsvLootTable(DatabaseItems dbItem, Dictionary<int, CsvLootTable> csvLootTable)
    {
        foreach (var item in dbItem.Items)
        {
            var sourceSplit = item.Value.Source.Split("~");
            var sourceNumberSplit = item.Value.SourceNumber.Split("~");
            var sourceLocationSplit = item.Value.SourceLocation.Split("~");

            for (int i = 0; i < sourceSplit.Length; i++)
            {
                if (csvLootTable.ContainsKey(item.Key))
                {
                    csvLootTable[item.Key].AddItem(new ImportItemSource
                    {
                        SourceType = item.Value.SourceType,
                        Source = sourceSplit[i],
                        SourceNumber = sourceNumberSplit[i],
                        SourceLocation = sourceLocationSplit[i],
                        SourceFaction = item.Value.SourceFaction
                    });
                }
                else
                {
                    csvLootTable.Add(item.Key, new CsvLootTable
                    {
                        ItemId = item.Key,
                        Name = item.Value.Name,
                        ItemSource = { new ImportItemSource
                        {
                            SourceType = item.Value.SourceType,
                            Source = sourceSplit[i],
                            SourceNumber = sourceNumberSplit[i],
                            SourceLocation = sourceLocationSplit[i],
                            SourceFaction = item.Value.SourceFaction
                        } }
                    });
                }
            }
        }
    }

    public override async Task UpdateItemsFromWowhead(CancellationToken cancelToken, Action<string> writeToLog)
    {
        var itemSources = ItemSourceFileManager.ReadItemSources();
        var questSources = QuestSourceCatalog.Read();
        var questSourcesChanged = false;

        var sources = new Dictionary<int, List<(string, string)>>();

        var webAddresses = itemSources.Where((i) => i.Value.SourceType == @"LBIS.L[""unknown""]")
                                           .Select((i) => $"https://www.wowhead.com/forever/item={i.Key}/");
        try
        {
            await Common.LoadFromWebPages(webAddresses, (uri, doc) =>
            {
                var name = doc.Title?.Replace(" - Item - WoW Forever", "").Trim() ?? "\"unknown\"";
                var itemId = Int32.Parse(uri.Replace("https://www.wowhead.com/forever/item=", "").TrimEnd('/'));
                var rowElements = doc.QuerySelectorAll("#tab-dropped-by .listview-mode-default .listview-row");

                itemSources[itemId].Name = name;
                if (rowElements != null && rowElements.Length > 0)
                {
                    var source = rowElements[0].Children[1].TextContent.Trim();
                    var location = rowElements[0].Children[3].TextContent.Trim();

                    if (rowElements.Length == 1)
                    {
                        itemSources[itemId].SourceType = AddLocalizeText("Drop");
                        itemSources[itemId].Source = AddLocalizeText(source);
                        itemSources[itemId].SourceNumber = "0";
                        itemSources[itemId].SourceLocation = AddLocalizeText(location);
                        itemSources[itemId].SourceFaction = "B";
                    }
                    else if (rowElements.All(r => r.Children[3].TextContent.Trim() == location))
                    {
                        if (IsDungeonName(location))
                            itemSources[itemId].Source = AddLocalizeText("Trash Mobs");
                        else
                            itemSources[itemId].Source = AddLocalizeText("World Drop");

                        itemSources[itemId].SourceType = AddLocalizeText("Drop");
                        itemSources[itemId].SourceNumber = "0";
                        itemSources[itemId].SourceLocation = AddLocalizeText(location);
                        itemSources[itemId].SourceFaction = "B";
                    }
                    else
                    {
                        itemSources[itemId].SourceType = AddLocalizeText("Drop");
                        itemSources[itemId].Source = AddLocalizeText("World Drop");
                        itemSources[itemId].SourceNumber = "0";
                        itemSources[itemId].SourceLocation = string.Empty;
                        itemSources[itemId].SourceFaction = "B";
                    }
                }
                else
                {
                    rowElements = doc.QuerySelectorAll("#tab-reward-from-q .listview-mode-default .listview-row");
                    if (rowElements != null && rowElements.Length > 0)
                    {
                        var quests = QuestSourceCatalog.ReadRewardQuests(doc, itemId, writeToLog);
                        if (quests != null)
                            questSourcesChanged |= QuestSourceCatalog.Merge(questSources, itemId, quests);
                        var source = string.Empty;
                        var faction = string.Empty;
                        var sourceLocation = string.Empty;
                        foreach (var row in rowElements)
                        {
                            if (row.Children[4].Children.Length > 0 && row.Children[4].Children[0].ClassName == "icon-alliance" && string.IsNullOrWhiteSpace(faction))
                                faction = "A";
                            else if (row.Children[4].Children.Length > 0 && row.Children[4].Children[0].ClassName == "icon-horde" && string.IsNullOrWhiteSpace(faction))
                                faction = "H";
                            else
                                faction = "B";

                            if (row.Children[1].TextContent.Trim() != source)
                            {
                                if (!string.IsNullOrWhiteSpace(source))
                                    source += " & ";
                                source += row.Children[1].TextContent.Trim();
                            }

                            if (row.Children[8].TextContent.Trim() != sourceLocation)
                            {
                                if (!string.IsNullOrWhiteSpace(sourceLocation))
                                    sourceLocation += " & ";
                                sourceLocation += row.Children[8].TextContent.Trim();
                            }
                        }

                        itemSources[itemId].SourceType = AddLocalizeText("Quest");
                        itemSources[itemId].Source = AddLocalizeText(source);
                        itemSources[itemId].SourceNumber = "0";
                        itemSources[itemId].SourceLocation = AddLocalizeText(sourceLocation);
                        itemSources[itemId].SourceFaction = faction;
                    }
                }
            }, writeToLog, cancelToken, loadQuestRewards: true);

        }
        catch (Exception ex)
        {
            writeToLog($"Error updating items from Wowhead: {ex.Message}");
        }
        if (questSourcesChanged)
            QuestSourceCatalog.Write(questSources);
        ItemSourceFileManager.WriteItemSources(itemSources, questSources: questSources);
    }

    public static async Task<bool> BackfillQuestIds(CancellationToken cancelToken, Action<string> writeToLog)
    {
        var itemSources = ItemSourceFileManager.ReadItemSources();
        var questSources = QuestSourceCatalog.Read();
        ItemSourceFileManager.WriteItemSources(itemSources, questSources: questSources);
        var addresses = QuestSourceCatalog.FindPendingItems(itemSources, questSources)
            .Select(itemId => $"https://www.wowhead.com/forever/item={itemId}/")
            .ToList();
        if (addresses.Count == 0)
        {
            writeToLog("No quest items need backfilling.");
            return true;
        }

        var updated = 0;
        var loaded = 0;
        var missing = 0;
        var incomplete = 0;
        try
        {
            await Common.LoadFromWebPages(addresses, (uri, doc) =>
            {
                loaded++;
                var itemId = int.Parse(uri.Replace("https://www.wowhead.com/forever/item=", "").TrimEnd('/'));
                var quests = QuestSourceCatalog.ReadRewardQuests(doc, itemId, writeToLog);
                if (quests == null)
                {
                    incomplete++;
                    return;
                }
                if (quests.Count == 0)
                {
                    missing++;
                    writeToLog($"Item {itemId}: no quest IDs found.");
                    return;
                }
                if (QuestSourceCatalog.Merge(questSources, itemId, quests))
                {
                    QuestSourceCatalog.Write(questSources);
                    updated++;
                }
            }, writeToLog, cancelToken, loadQuestRewards: true);
        }
        finally
        {
            if (updated > 0)
                ItemSourceFileManager.WriteItemSources(itemSources, questSources: questSources);
        }
        writeToLog($"Quest ID backfill {(cancelToken.IsCancellationRequested ? "cancelled" : "finished")}: " +
            $"{updated} item entries updated; {missing} loaded pages had no quest IDs; " +
            $"{incomplete} pages had invalid quest rows; {addresses.Count - loaded} pages were not loaded.");
        return !cancelToken.IsCancellationRequested && loaded == addresses.Count && missing == 0 && incomplete == 0;
    }

    public override async Task UpdateEnchantsFromWowhead(CancellationToken cancelToken, Action<string> writeToLog)
    {
        var enchantSources = ItemSourceFileManager.ReadEnchantSources();

        var sources = new Dictionary<int, List<(string, string)>>();
        var webAddresses = enchantSources.Where((i) => i.Value.Source == "unknown")
                                     .Select((i) => $"https://www.wowhead.com/forever/spell={i.Key}/");

        var scrollAddresses = new Dictionary<string, int>();

        try
        {
            await Common.LoadFromWebPages(webAddresses, (uri, doc) =>
            {
                var name = doc.Title?.Replace(" - Spell - WoW Forever", "").Trim() ?? "\"unknown\"";
                var spellId = Int32.Parse(uri.Replace("https://www.wowhead.com/forever/spell=", "").TrimEnd('/'));
                var taughtElements = doc.QuerySelectorAll("#tab-taught-by-npc .listview-mode-default .listview-row");
                var taughtItemElements = doc.QuerySelectorAll("#tab-taught-by-item .listview-mode-default .listview-row");
                var usedByElements = doc.QuerySelectorAll("#tab-used-by-item .listview-mode-default .listview-row");
                var recipeElements = doc.QuerySelectorAll("#tab-recipes .listview-mode-default .listview-row");

                enchantSources[spellId].Name = name;

                if (taughtItemElements.Any(re => re.Children[10].TextContent.Trim().Contains("Enchanting Formula")))
                {
                    Common.RecursiveBoxSearch(taughtItemElements[0].Children[3], (anchor) =>
                    {
                        var item = anchor.PathName.Replace("/forever/", "/").Replace("/item=", "").Replace("/spell=", "");
                        var itemIdIndex = item.IndexOf("/");
                        if (itemIdIndex == -1)
                            itemIdIndex = item.IndexOf("&");
                        item = item.Substring(0, itemIdIndex);
                        var designId = Int32.Parse(item);

                        scrollAddresses.Add(anchor.Href, spellId);

                        enchantSources[spellId].DesignId = designId;
                        enchantSources[spellId].TextureId = designId.ToString();
                        return true;
                    });
                } 
                else if (taughtElements.Any(re => re.Children[1].TextContent.Trim().Contains("Engineering Trainer") ||
                                                    re.Children[1].TextContent.Trim().Contains("Inscription Trainer") ||
                                                    re.Children[1].TextContent.Trim().Contains("Tailoring Trainer") ||
                                                    re.Children[1].TextContent.Trim().Contains("Engineering Trainer")||
                                                    re.Children[1].TextContent.Trim().Contains("Enchanting Trainer")))
                {
                    var source = taughtElements[0].Children[1].TextContent.Trim().Contains("Leatherworking") ? "Leatherworking Trainer" : "";
                    source = taughtElements[0].Children[1].TextContent.Trim().Contains("Inscription") ? "Inscription Trainer" : source;
                    source = taughtElements[0].Children[1].TextContent.Trim().Contains("Tailoring") ? "Tailoring Trainer" : source;
                    source = taughtElements[0].Children[1].TextContent.Trim().Contains("Engineering") ? "Engineering Trainer" : source;
                    source = taughtElements[0].Children[1].TextContent.Trim().Contains("Enchanting") ? "Enchanting Trainer" : source;

                    enchantSources[spellId].Source = AddLocalizeText(source);
                    enchantSources[spellId].SourceLocation = AddLocalizeText("Faction Capital");
                    enchantSources[spellId].DesignId = 99999;
                    enchantSources[spellId].TextureId = "";
                }
                else if (usedByElements.Any(re => re.Children[9].TextContent.Trim().Contains("Leatherworking") ||
                                                    re.Children[9].TextContent.Trim().Contains("Inscription") ||
                                                    re.Children[9].TextContent.Trim().Contains("Tailoring") ||
                                                    re.Children[9].TextContent.Trim().Contains("Engineering")||
                                                    re.Children[9].TextContent.Trim().Contains("Enchanting")))
                {
                    Common.RecursiveBoxSearch(usedByElements[0].Children[3], (anchor) =>
                    {
                        var item = anchor.PathName.Replace("/forever/", "/").Replace("/item=", "").Replace("/spell=", "");
                        var itemIdIndex = item.IndexOf("/");
                        if (itemIdIndex == -1)
                            itemIdIndex = item.IndexOf("&");
                        item = item.Substring(0, itemIdIndex);
                        var designId = Int32.Parse(item);

                        var source = usedByElements[0].Children[9].TextContent.Trim().Contains("Leatherworking") ? "Leatherworking Trainer" : "";
                        source = usedByElements[0].Children[9].TextContent.Trim().Contains("Inscription") ? "Inscription Trainer" : source;
                        source = usedByElements[0].Children[9].TextContent.Trim().Contains("Tailoring") ? "Tailoring Trainer" : source;
                        source = usedByElements[0].Children[9].TextContent.Trim().Contains("Engineering") ? "Engineering Trainer" : source;
                        source = usedByElements[0].Children[9].TextContent.Trim().Contains("Enchanting") ? "Enchanting Trainer" : source;

                        enchantSources[spellId].Source = AddLocalizeText(source);
                        enchantSources[spellId].SourceLocation = AddLocalizeText("Faction Capital");
                        enchantSources[spellId].DesignId = designId;
                        enchantSources[spellId].TextureId = designId.ToString();
                        return true;
                    });
                } else if (recipeElements.Any(re => re.Children[5].TextContent.Trim().Contains("Engineering") ||
                                                    re.Children[5].TextContent.Trim().Contains("Inscription") ||
                                                    re.Children[5].TextContent.Trim().Contains("Tailoring") ||
                                                    re.Children[5].TextContent.Trim().Contains("Engineering")||
                                                    re.Children[5].TextContent.Trim().Contains("Enchanting")))
                {
                    
                        var source = recipeElements[0].Children[5].TextContent.Trim().Contains("Leatherworking") ? "Leatherworking Trainer" : "";
                        source = recipeElements[0].Children[5].TextContent.Trim().Contains("Inscription") ? "Inscription Trainer" : source;
                        source = recipeElements[0].Children[5].TextContent.Trim().Contains("Tailoring") ? "Tailoring Trainer" : source;
                        source = recipeElements[0].Children[5].TextContent.Trim().Contains("Engineering") ? "Engineering Trainer" : source;
                        source = recipeElements[0].Children[5].TextContent.Trim().Contains("Enchanting") ? "Engineering Trainer" : source;


                    enchantSources[spellId].Source = AddLocalizeText(source);
                    enchantSources[spellId].SourceLocation = AddLocalizeText("Faction Capital");
                    enchantSources[spellId].DesignId = 99999;
                    enchantSources[spellId].TextureId = "";
                }

            }, writeToLog, cancelToken);

            await Common.LoadFromWebPages(scrollAddresses.Keys, (uri, doc) =>
            {
                var spellId = scrollAddresses[uri];
                var dropElements = doc.QuerySelectorAll("#tab-dropped-by .listview-mode-default .listview-row");
                var soldByElements = doc.QuerySelectorAll("#tab-sold-by .listview-mode-default .listview-row");

                if (dropElements.Count() > 5)
                {
                    enchantSources[spellId].Source = AddLocalizeText("World Drop");
                    enchantSources[spellId].SourceLocation = "\"\"";
                }
                else if (dropElements.Count() == 1)
                {
                    enchantSources[spellId].Source = AddLocalizeText(dropElements[0].Children[1].TextContent.Trim());
                    enchantSources[spellId].SourceLocation = AddLocalizeText(dropElements[0].Children[3].TextContent.Trim());
                }
                else if (soldByElements.Count() > 0)
                {
                    enchantSources[spellId].Source = AddLocalizeText(soldByElements[0].Children[1].TextContent.Trim());
                    enchantSources[spellId].SourceLocation = AddLocalizeText(GetCostText(soldByElements[0].Children[5]));
                }
                else {
                    enchantSources[spellId].Source = AddLocalizeText("Enchanting Trainer");
                    enchantSources[spellId].SourceLocation = AddLocalizeText("Faction Capital");
                }

            }, writeToLog, cancelToken);
        } catch (Exception ex)
        {
            writeToLog($"Error ! {ex.Message}");
        }
        ItemSourceFileManager.WriteEnchantSources(enchantSources);
    }

    private static string GetCostText(AngleSharp.Dom.IElement element)
    {
        string currencyNumber = "";
        foreach(var currency in element.Children)
        {
            if (currency.ClassName == "moneygold") 
            {
                currencyNumber += $"{currency.TextContent.Trim()}g";
            } 
            else if (currency.ClassName == "moneysilver")
            {
                currencyNumber += $"{currency.TextContent.Trim()}s";
            } 
            else if (currency.ClassName == "moneycopper") 
            {
                currencyNumber += $"{currency.TextContent.Trim()}c";
            }
            else if (currency is IHtmlAnchorElement anchor)
            {
                currencyNumber += GetCurrencyName(anchor) + "(" + anchor.TextContent.Trim() + ")";
            }
        }

        // Implement the logic to extract cost text from the element
        return currencyNumber;
    }

    private static string GetCurrencyName(IHtmlAnchorElement anchor)
    {
        var sourceText = "unknown";
        bool success = false;
        var item = ((IHtmlAnchorElement)anchor).PathName.Replace("/forever", "").Replace("/currency=", "").Replace("/item=", "").Replace("/?item=", ""); ;

        var currencyIdIndex = item.IndexOf("/");
        if (currencyIdIndex == -1)
            currencyIdIndex = item.IndexOf("&");

        if (currencyIdIndex > -1)
        {
            item = item.Substring(0, currencyIdIndex);

            success = int.TryParse(item, out var currencyInteger);

            if (success)
            {
                sourceText = item == "101" ? "Emblem of Heroism" :
                    item == "102" ? "Emblem of Valor" :
                    item == "221" ? "Emblem of Conquest" :
                    item == "301" ? "Emblem of Triumph" :
                    item == "341" ? "Emblem of Frost" :
                    item == "416" ? "Mark of the World Tree" :
                    item == "2589" ? "Sidereal Essence" :
                    item == "2711" ? "Defiler's Scourgestone" :
                    item == "3402" ? "Merchant's Favor" :
                    item == "3469" ? "Tarnished Undermine Real" :
                    item == "226404" ? "Tarnished Undermine Real" :
                    item == "263439" ? "Deadwood Tribal Beads" : "unknown";
            }
        }

        // Implement the logic to extract the currency name from the anchor element
        return sourceText;
    }
}
