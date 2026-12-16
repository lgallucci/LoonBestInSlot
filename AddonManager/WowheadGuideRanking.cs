using System.Text.RegularExpressions;

namespace AddonManager;

// Text recognized in the guide's rank/priority column.
internal static class WowheadGuideRanking
{
    private static readonly string[] BisMarkers = { "bis", "recommended", "best in slot", "best" };
    private static readonly string[] AltMarkers = { "prebis", "tbc", "pre-raid", "pre-bis", "alt", "10-man", "10 man" };
    private static readonly Regex PhaseMarker = new(@"\b(?:phase\s*|p)(\d+)\b", RegexOptions.IgnoreCase);
    private static readonly (string Marker, string Modifier, string? Exclusion)[] Modifiers =
    {
        ("stam", "Stam", null),
        ("mitigation", "Mit", null),
        ("def", "Mit", null),
        ("armor", "Mit", "armor pen"),
        ("dodge", "Mit", null),
        ("parry", "Mit", null),
        ("mit", "Mit", null),
        ("threat", "Thrt", null),
        ("ffb", "FFB", null)
    };

    internal static string GetBisStatus(string rank, bool firstForSlot, int phase)
    {
        var text = rank.ToLowerInvariant();
        var hasOtherPhase = PhaseMarker.Matches(text).Any(match =>
            !int.TryParse(match.Groups[1].Value, out var mentionedPhase) || mentionedPhase != phase);
        var isAlt = AltMarkers.Any(text.Contains) || hasOtherPhase;
        var status = firstForSlot || (!isAlt && BisMarkers.Any(text.Contains)) ? "BIS" : "Alt";

        if (!text.Contains("no"))
        {
            foreach (var (marker, modifier, exclusion) in Modifiers)
                if (text.Contains(marker) && (exclusion == null || !text.Contains(exclusion)))
                    return $"{status} {modifier}";
        }
        return status;
    }
}
