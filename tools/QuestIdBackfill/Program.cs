using AddonManager;
using AddonManager.FileManagers;

if (args.Length == 1 && args[0] == "--apply")
{
    ItemSourceFileManager.WriteItemSources(ItemSourceFileManager.ReadItemSources());
    return;
}
if (args.Length != 0)
    throw new ArgumentException("Usage: QuestIdBackfill [--apply]");

using var cancellation = new CancellationTokenSource();
Console.CancelKeyPress += (_, args) =>
{
    args.Cancel = true;
    cancellation.Cancel();
};

if (!await WowheadImporter.BackfillQuestIds(cancellation.Token, Console.WriteLine))
    Environment.ExitCode = 1;
