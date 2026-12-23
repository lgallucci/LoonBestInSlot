using AddonManager;

if (args.Length != 0)
    throw new ArgumentException("Usage: QuestIdBackfill");

using var cancellation = new CancellationTokenSource();
Console.CancelKeyPress += (_, args) =>
{
    args.Cancel = true;
    cancellation.Cancel();
};

if (!await WowheadImporter.BackfillQuestIds(cancellation.Token, Console.WriteLine))
    Environment.ExitCode = 1;
