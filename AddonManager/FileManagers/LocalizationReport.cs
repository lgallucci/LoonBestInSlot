using System.IO;
using System.Text.RegularExpressions;

namespace AddonManager.FileManagers;

public static class LocalizationReport
{
    private static readonly string[] Languages = { "deDE", "esES", "esMX", "frFR", "koKR", "ruRU", "zhCN", "zhTW" };
    private static readonly HashSet<string> ClientClasses = new(StringComparer.Ordinal)
    {
        "Druid", "Hunter", "Mage", "Paladin", "Priest", "Rogue", "Shaman", "Warlock", "Warrior"
    };

    private static readonly Regex LuaTokens = new(
        """--\[(?<commentEquals>=*)\[.*?\]\k<commentEquals>\]|--[^\r\n]*|(?<reference>LBIS\.(?<catalog>[LZ])\s*\[\s*(?:"(?<key>(?:\\.|[^"\\])*)"|'(?<key>(?:\\.|[^'\\])*)')\s*\])|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\[(?<stringEquals>=*)\[.*?\]\k<stringEquals>\]""",
        RegexOptions.Singleline | RegexOptions.Compiled);

    private static readonly Regex ClientAreaTable = new(
        """local\s+clientAreas\s*=\s*\{(?<entries>.*?)^\};""",
        RegexOptions.Multiline | RegexOptions.Singleline | RegexOptions.Compiled);
    private static readonly Regex ClientAreaEntry = new(
        """^\s*\{\s*"(?<key>(?:\\.|[^"\\])*)"\s*,\s*\d+\s*\}\s*,\s*$""",
        RegexOptions.Multiline | RegexOptions.Compiled);
    private static readonly Regex Translation = new(
        """^\s*LBIS\.L\s*\[\s*"(?<key>(?:\\.|[^"\\])*)"\s*\]\s*=\s*"(?<value>(?:\\.|[^"\\])*)"\s*;?\s*(?:--.*)?$""",
        RegexOptions.Compiled);
    private static readonly Regex ProfessionLabel = new(
        """^\s*LBIS\.ProfessionLabels\s*\[\s*"(?<key>(?:\\.|[^"\\])*)"\s*\]\s*=\s*"(?<value>(?:\\.|[^"\\])*)"\s*;?\s*(?:--.*)?$""",
        RegexOptions.Compiled);
    private static readonly Regex ProfessionKey = new(
        """^(?<profession>[A-Za-z]+) \((?<level>[0-9]+)\)$""", RegexOptions.Compiled);

    public static string Generate(string addonPath)
    {
        var references = ReadReferences(addonPath);
        var report = new StringBuilder();
        report.AppendLine("Legacy localization coverage");
        report.AppendLine("Static string LBIS.L and LBIS.Z references only; dynamic keys are not included.");
        report.AppendLine("Class names and area-ID zone references supplied by the game client are excluded.");
        report.AppendLine("Non-empty translations count as present, even if they match English; correctness is not verified.");
        report.AppendLine();

        foreach (var language in Languages)
        {
            var (translations, professions, invalidLines) = ReadTranslations(Path.Combine(addonPath, "Localization", $"localization.{language}.lua"));
            var missing = references.Keys.Where(key =>
                translations.TryGetValue(key, out var value) ? value.Length == 0 : !TryGetProfessionTranslation(key, professions, out _))
                .OrderBy(key => key, StringComparer.Ordinal).ToList();
            report.AppendLine($"{language}: {references.Count - missing.Count}/{references.Count} present; {missing.Count} missing");
            if (invalidLines.Count > 0)
                report.AppendLine($"  WARNING: Unrecognized assignments in Localization/localization.{language}.lua at lines {string.Join(", ", invalidLines)}. The file may not load; coverage is based on recognized entries only.");
            foreach (var key in missing)
                report.AppendLine($"  {key} [{string.Join(", ", references[key])}]");
            report.AppendLine();
        }

        return report.ToString();
    }

    internal static SortedDictionary<string, SortedSet<string>> ReadReferences(string addonPath)
    {
        var references = new SortedDictionary<string, SortedSet<string>>(StringComparer.Ordinal);
        var clientAreaPath = Path.Combine(addonPath, "Localization", "localization.zones.lua");
        var areaTable = ClientAreaTable.Match(File.ReadAllText(clientAreaPath));
        if (!areaTable.Success)
            throw new InvalidDataException($"Client area table not found in {clientAreaPath}.");
        var clientAreas = ClientAreaEntry.Matches(areaTable.Groups["entries"].Value)
            .Select(match => DecodeLuaString(match.Groups["key"].Value))
            .ToHashSet(StringComparer.Ordinal);
        if (clientAreas.Count == 0)
            throw new InvalidDataException($"Client area table is empty in {clientAreaPath}.");
        foreach (var path in Directory.EnumerateFiles(addonPath, "*.lua", SearchOption.AllDirectories))
        {
            var relativePath = Path.GetRelativePath(addonPath, path).Replace('\\', '/');
            if (relativePath.StartsWith("Localization/", StringComparison.OrdinalIgnoreCase) ||
                relativePath.StartsWith("libs/", StringComparison.OrdinalIgnoreCase))
                continue;

            var text = File.ReadAllText(path);
            foreach (Match token in LuaTokens.Matches(text))
            {
                if (!token.Groups["reference"].Success)
                    continue;

                var key = DecodeLuaString(token.Groups["key"].Value);
                if (key.Length == 0 || ClientClasses.Contains(key) ||
                    (token.Groups["catalog"].Value == "Z" && clientAreas.Contains(key)))
                    continue;
                if (!references.TryGetValue(key, out var files))
                {
                    files = new SortedSet<string>(StringComparer.Ordinal);
                    references.Add(key, files);
                }
                files.Add(relativePath);
            }
        }
        return references;
    }

    internal static (Dictionary<string, string> Translations, Dictionary<string, string> Professions, List<int> InvalidLines) ReadTranslations(string path)
    {
        var translations = new Dictionary<string, string>(StringComparer.Ordinal);
        var professions = new Dictionary<string, string>(StringComparer.Ordinal);
        var invalidLines = new List<int>();
        var lineNumber = 0;
        foreach (var line in File.ReadLines(path))
        {
            lineNumber++;
            var match = Translation.Match(line);
            if (match.Success)
                translations[DecodeLuaString(match.Groups["key"].Value)] = DecodeLuaString(match.Groups["value"].Value);
            else
            {
                match = ProfessionLabel.Match(line);
                if (match.Success)
                    professions[DecodeLuaString(match.Groups["key"].Value)] = DecodeLuaString(match.Groups["value"].Value);
                else if (line.TrimStart().StartsWith("LBIS.L[", StringComparison.Ordinal) ||
                    line.TrimStart().StartsWith("LBIS.ProfessionLabels[", StringComparison.Ordinal))
                    invalidLines.Add(lineNumber);
            }
        }
        return (translations, professions, invalidLines);
    }

    internal static bool TryGetProfessionTranslation(string key, IReadOnlyDictionary<string, string> professions, out string value)
    {
        var match = ProfessionKey.Match(key);
        if (match.Success && professions.TryGetValue(match.Groups["profession"].Value, out var profession) && profession.Length > 0)
        {
            value = $"{profession} ({match.Groups["level"].Value})";
            return true;
        }
        value = string.Empty;
        return false;
    }

    internal static string DecodeLuaString(string text)
    {
        var result = new StringBuilder();
        for (var index = 0; index < text.Length; index++)
        {
            var character = text[index];
            if (character != '\\')
            {
                result.Append(character);
                continue;
            }

            if (++index >= text.Length)
                throw new FormatException("Incomplete Lua string escape in localization data.");
            result.Append(text[index] switch
            {
                '\\' => '\\',
                '"' => '"',
                '\'' => '\'',
                'n' => '\n',
                'r' => '\r',
                't' => '\t',
                _ => throw new FormatException($"Unsupported Lua string escape '\\{text[index]}' in localization data.")
            });
        }
        return result.ToString();
    }
}
