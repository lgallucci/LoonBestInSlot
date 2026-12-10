using AddonManager.Models;
using AngleSharp.Html.Dom;
using AngleSharp.Html.Parser;
using static System.Net.WebRequestMethods;

namespace AddonManager.Importers;

public class PvPImporter : LootImporter
{
    private Dictionary<string, string> wowheadUriList = new Dictionary<string, string>
    {
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;50", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;100", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;150", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;200", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;250", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;300", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;350", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;400", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12792/lady-palanseer#sells;450", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;50", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;100", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;150", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;200", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;250", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;300", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;350", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12777/captain-dirgehammer#sells;400", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=14581/sergeant-thunderhorn#sells", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=14581/sergeant-thunderhorn#sells;50", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12782/captain-oneal#sells", "PvP Vendor" },
        { @"https://www.wowhead.com/forever/npc=12782/captain-oneal#sells;50", "PvP Vendor" },
    };

    public PvPImporter(CancellationToken cancellationToken) : base(cancellationToken)
    {
    }

    internal override string FileName { get => "PvPItemList"; }

    internal override async Task<DatabaseItems> InnerConvert(DatabaseItems items, Action<string> writeToLog)
    {
        items.Items.Clear();

        await Common.LoadFromWebPages(wowheadUriList.Keys.ToList(), (uri, doc) =>
        {
            Common.ReadWowheadSellsList(doc, uri, (uri, row, itemId, item) =>
            {
                var success = false;
                var currencySource = "";
                var currencyNumber = "";
                var itemName = item.TextContent;

                if (!itemName.Contains("Premier"))
                    return;

                Int32.TryParse(row.Children[4].TextContent, out int itemLevel);
                if (itemLevel < 60)
                    return;

                Common.RecursiveBoxSearch(row.Children[11], (anchorObject) =>
                {
                    var item = ((IHtmlAnchorElement)anchorObject).PathName.Replace("/forever/", "/").Replace("/currency=", "").Replace("/item=", "");

                    var currencyIdIndex = item.IndexOf("/");
                    if (currencyIdIndex == -1)
                        currencyIdIndex = item.IndexOf("&");

                    if (currencyIdIndex > -1)
                    {
                        item = item.Substring(0, currencyIdIndex);

                        success = int.TryParse(item, out var currencyInteger);

                        if (success)
                        {
                            if (!string.IsNullOrWhiteSpace(currencySource))
                            {
                                currencySource += " & ";
                                currencyNumber += " & ";
                            }
                            var currentSource = item == "1792" ? "Honor Points" : 
                            item == "1900" ? "Arena Points" : 
                            item == "20558" ? "Warsong Gulch Marks" : 
                            item == "20559" ? "Arathi Basin Marks" : 
                            item == "20560" ? "Alterac Valley Marks" : 
                            item == "29024" ? "Eye of the Storm Marks" : 
                            item == "274895" ? "Darkspear Islands Mark" :
                            "Unknown Currency";
                            currencySource += currentSource;

                            var currencyAmount = int.Parse(anchorObject.TextContent);
                            currencyNumber += currencyAmount.ToString();
                        }

                    }
                    return success;
                });

                if (!items.Items.ContainsKey(itemId))
                {                   
                    var successfulAdd = items.Items.TryAdd(itemId, new DatabaseItem
                    {
                        Name = itemName,
                        SourceNumber = currencyNumber,
                        Source = currencySource,
                        SourceLocation = wowheadUriList[uri],
                        SourceType = "PvP"
                    });
                }
            });
        }, writeToLog, _importCancelToken);

        return items;
    }
}
