using AngleSharp.Dom;
using AngleSharp.Html.Dom;
using AngleSharp.Html.Parser;
using PuppeteerSharp;

namespace AddonManager;
public static class Common
{
    public static async Task LoadFromWebPages(IEnumerable<string> pageAddresses, Action<string, IHtmlDocument> func, Action<string> writeToLog, CancellationToken? cancelToken = null, bool blockRedirects = false, bool loadQuestRewards = false)
    {
        IHtmlDocument? content;

        await new BrowserFetcher(SupportedBrowser.Firefox).DownloadAsync();
        using (var browser = await Puppeteer.LaunchAsync(new LaunchOptions
        {
            Headless = true,
            Browser = SupportedBrowser.Firefox,
        }))
        {
            var total = pageAddresses.Count();
            int count = 0;
            foreach (var pageAddress in pageAddresses)
            {
                content = await RetryPageLoad(browser, pageAddress, writeToLog, cancelToken, ++count, total, blockRedirects, loadQuestRewards);

                if (content != null)
                    func(pageAddress, content);      
            }
        }
    }

    public static async Task LoadFromWebPages(IEnumerable<string> pageAddresses, Func<string, IHtmlDocument, Task> func, Action<string> writeToLog, CancellationToken? cancelToken = null, bool blockRedirects = false)
    {        
        IHtmlDocument? content;

        await new BrowserFetcher(SupportedBrowser.Firefox).DownloadAsync();
        using (var browser = await Puppeteer.LaunchAsync(new LaunchOptions
        {
            Headless = true,
            Browser = SupportedBrowser.Firefox,
        }))
        {
            var total = pageAddresses.Count();
            int count = 0;
            foreach (var pageAddress in pageAddresses)
            {
                content = await RetryPageLoad(browser, pageAddress, writeToLog, cancelToken, ++count, total, blockRedirects);

                if (content != null)
                    await func(pageAddress, content);
            }
        }
    }

    internal static async Task<IHtmlDocument?> LoadFromWebPage(string pageAddress, Action<string> writeToLog, CancellationToken? cancelToken = null, bool blockRedirects = false)
    {
        await new BrowserFetcher(SupportedBrowser.Firefox).DownloadAsync();
        using (var browser = await Puppeteer.LaunchAsync(new LaunchOptions
        {
            Headless = true,
            Browser = SupportedBrowser.Firefox,
        }))
        {
            return await RetryPageLoad(browser, pageAddress, writeToLog, cancelToken, 1, 1, blockRedirects);
        }
    }

    private static async Task<IHtmlDocument?> RetryPageLoad(IBrowser browser, string pageAddress, Action<string> writeToLog, CancellationToken? cancelToken, int count, int total, bool blockRedirects, bool loadQuestRewards = false)
    {
        for (var i = 0; i < 3; i++)
        {
            if (cancelToken != null && cancelToken.Value.IsCancellationRequested)
            {
                System.Diagnostics.Debug.WriteLine($"Cancelled...");
                break;
            }
            System.Diagnostics.Debug.WriteLine($"Starting WebPage ({pageAddress})...");
            using (var page = await browser.NewPageAsync())
            {
                try 
                {
                    if (blockRedirects)
                    {
                        await page.SetRequestInterceptionAsync(true);
                        page.Request += async (sender, e) =>
                        {
                            var request = e.Request;
                            if (request.IsNavigationRequest && request.RedirectChain.Length > 0)
                            {
                                // Abort the redirect request
                                await request.AbortAsync(); 
                            }
                            else
                            {
                                // Continue with the request if it's not a redirect or not a navigation request
                                await request.ContinueAsync(); 
                            }
                        };
                    }
                    page.DefaultTimeout = 30000; // or you can set this as 0

                    await page.GoToAsync(pageAddress);
                    var selector = pageAddress.Contains("mythicsim.com") ? "section#raid, section#pre-raid"
                        : pageAddress.Contains("sixtysim.com") ? "ol.gd-gear"
                        : "#main-contents";
                    await page.WaitForSelectorAsync(selector);

                    if (loadQuestRewards)
                    {
                        var questTab = await page.QuerySelectorAsync("button[data-attr='db-tab-reward-from-q']");
                        if (questTab != null)
                        {
                            await questTab.ClickAsync();
                            await page.WaitForSelectorAsync("#tab-reward-from-q .listview-mode-default");
                        }
                    }

                    var content = await page.GetContentAsync();

                    System.Diagnostics.Debug.WriteLine($"Retrieved Content ({content.Substring(0, 10)})...");

                    writeToLog($"Reading from: {pageAddress} {count}/{total}");

                    var parser = new HtmlParser();
                    var doc = default(IHtmlDocument);
                    doc = await parser.ParseDocumentAsync(content);

                    return doc;
                }
                catch (Exception ex)
                {
                    writeToLog($"Failed to read from {pageAddress} {count}/{total} ({i+1}/3) : {ex.Message}");
                }
            }
        }
        return null;
    }

    public static void RecursiveBoxSearch(IElement headerElement, Func<IHtmlAnchorElement, bool> action)
    {
        foreach (var boxElement in headerElement.Children)
        {
            if (boxElement is IHtmlAnchorElement)
            {
                bool goodAnchor = action((IHtmlAnchorElement)boxElement);
                if (!goodAnchor)
                    RecursiveBoxSearch(boxElement, action);
            }
            else
            {
                RecursiveBoxSearch(boxElement, action);
            }
        }
    }

    internal static async Task ReadWowheadContainsList(IEnumerable<string> webAddresses, Action<string, IElement, int, IElement> func, Action<string> writeToLog, CancellationToken? _importCancelToken)   
    {
        await Common.LoadFromWebPages(webAddresses, (uri, doc) => ReadWowheadContainsList(doc, uri, func), writeToLog, _importCancelToken);
    }

    internal static async Task ReadWowheadDropsList(IEnumerable<string> webAddresses, Action<string, IElement, int, IElement> func, Action<string> writeToLog, CancellationToken? _importCancelToken)   
    {
        await Common.LoadFromWebPages(webAddresses, (uri, doc) => ReadWowheadDropsList(doc, uri, func), writeToLog, _importCancelToken);
    }

    internal static async Task ReadWowheadDroppedByList(IEnumerable<string> webAddresses, Action<string, IElement, int, IElement> func, Action<string> writeToLog)
    {
        await Common.LoadFromWebPages(webAddresses, (uri, doc) => ReadWowheadDroppedByList(doc, uri, func), writeToLog);
    }

    internal static async Task ReadWowheadSellsList(IEnumerable<string> webAddresses, Action<string, IElement, int, IElement> func, Action<string> writeToLog, CancellationToken? cancelToken = null, bool blockRedirects = false)
    {
        await Common.LoadFromWebPages(webAddresses, (uri, doc) => ReadWowheadSellsList(doc, uri, func), writeToLog, cancelToken, blockRedirects);
    }

    internal static void ReadWowheadSellsList(IHtmlDocument doc, string uri, Action<string, IElement, int, IElement> func)
    {        
        var rowElements = doc.QuerySelectorAll("#tab-sells .listview-mode-default .listview-row");

        ReadWowheadItemsList(doc, uri, rowElements, func);
    }

    internal static void ReadWowheadDropsList(IHtmlDocument doc, string uri, Action<string, IElement, int, IElement> func)
    {
        var rowElements = doc.QuerySelectorAll("#tab-drops .listview-mode-default .listview-row");
        var header = doc.QuerySelectorAll("#tab-drops .listview-mode-default thead tr");

        var rowColumn = 2; // Default column for item links
        if (header != null && header.Length > 0 && header[0].Children[1].TextContent == "Changes")
            rowColumn = 3;

        ReadWowheadItemsList(doc, uri, rowElements, func, rowColumn);
    }

    internal static void ReadWowheadDroppedByList(IHtmlDocument doc, string uri, Action<string, IElement, int, IElement> func)
    {
        var rowElements = doc.QuerySelectorAll("#tab-dropped-by .listview-mode-default .listview-row");
        var header = doc.QuerySelectorAll("#tab-dropped-by .listview-mode-default thead tr");

        var rowColumn = 2; // Default column for item links
        if (header != null && header.Length > 0 && header[0].Children[1].TextContent == "Changes")
            rowColumn = 3;
        ReadWowheadItemsList(doc, uri, rowElements, func, rowColumn);
    }
    
    internal static void ReadWowheadContainsList(IHtmlDocument doc, string uri, Action<string, IElement, int, IElement> func)
    {
        var rowElements = doc.QuerySelectorAll("#tab-contains .listview-mode-default tr");
        var header = doc.QuerySelectorAll("#tab-contains .listview-mode-default thead tr");
    
        var rowColumn = 2; // Default column for item links
        if (header != null && header.Length > 0 && header[0].Children[1].TextContent == "Changes")
            rowColumn = 3;
        ReadWowheadItemsList(doc, uri, rowElements, func, rowColumn);
    }

    private static void ReadEvoWowItemsList(IHtmlDocument doc, string uri, IHtmlCollection<IElement> rowElements, Action<string, IElement, int, IElement> func)
    {
        if (rowElements != null && rowElements.Length > 0)
        {
            bool skipFirst = false;
            foreach (var row in rowElements)
            {
                if (!skipFirst)
                {
                    skipFirst = true;
                    continue;
                }

                var success = false;
                var itemId = 0; // Get ItemId from Row
                var itemName = "";

                RecursiveBoxSearch(row.Children[2], (anchorObject) =>
                {
                    if (success) return true;

                    var item = ((IHtmlAnchorElement)anchorObject).Search.Replace("?item=", "").Replace("?spell=", "");
                    itemName = anchorObject.TextContent;

                    success = Int32.TryParse(item, out itemId);

                    func(uri, row, itemId, anchorObject);

                    return success;
                });

            }
        }
    }

    private static void ReadWowheadItemsList(IHtmlDocument doc, string uri, IHtmlCollection<IElement> rowElements, Action<string, IElement, int, IElement> func, int rowColumn = 2)
    {

        if (rowElements != null && rowElements.Length > 0)
        {
            if (rowElements.Length == 50)
                System.Diagnostics.Debug.WriteLine($"Warning: Found 50 items in {uri}, this is likely a bug in the importer, please report it!");
            foreach (var row in rowElements)
            {
                var success = false;
                var itemId = 0; // Get ItemId from Row
                var itemName = "";

                RecursiveBoxSearch(row.Children[rowColumn], (anchorObject) =>
                {
                    if (success) return true;

                    var item = ((IHtmlAnchorElement)anchorObject).PathName.Replace("/forever/", "/").Replace("/item=", "").Replace("/spell=", "");
                    itemName = anchorObject.TextContent;

                    var itemIdIndex = item.IndexOf("/");
                    if (itemIdIndex == -1)
                        itemIdIndex = item.IndexOf("&");

                    if (itemIdIndex > -1)
                    {
                        item = item.Substring(0, itemIdIndex);

                        success = Int32.TryParse(item, out itemId);

                        func(uri, row, itemId, anchorObject);
                    }
                    return success;
                });

            }
        }
    }
}