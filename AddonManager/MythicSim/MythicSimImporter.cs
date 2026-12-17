using AddonManager.Models;
using AddonManager.FileManagers;
using AngleSharp.Html.Dom;

namespace AddonManager.MythicSim;

public class MythicSimImporter : WowheadImporter
{
    public const string BaseUrl = "https://mythicsim.com/wow-forever/bis";

    // Class, spec and the MythicSim page slug for it (Fury lives at the bare "warrior" slug).
    public static readonly string[] GearSets = { "PreRaid", "Raid" };

    private static readonly (string Class, string Spec, string Slug)[] Specs =
    {
        ("Druid", "Balance", "balance-druid"),
        ("Druid", "Cat", "feral-druid"),
        ("Druid", "Bear", "feral-bear-druid"),
        ("Druid", "Restoration", "restoration-druid"),
        ("Hunter", "Beast Mastery", "hunter"),
        ("Hunter", "Marksmanship", "marksmanship-hunter"),
        ("Hunter", "Survival", "survival-hunter"),
        ("Mage", "Arcane", "arcane-mage"),
        ("Mage", "Fire", "fire-mage"),
        ("Mage", "Frost", "frost-mage"),
        ("Paladin", "Holy", "holy-paladin"),
        ("Paladin", "Protection", "protection-paladin"),
        ("Paladin", "Retribution", "retribution-paladin"),
        ("Priest", "Discipline", "discipline-priest"),
        ("Priest", "Holy", "holy-priest"),
        ("Priest", "Shadow", "shadow-priest"),
        ("Rogue", "Assassination", "assassination-rogue"),
        ("Rogue", "Combat", "combat-rogue"),
        ("Rogue", "Subtlety", "subtlety-rogue"),
        ("Shaman", "Elemental", "elemental-shaman"),
        ("Shaman", "Enhancement", "enhancement-shaman"),
        ("Shaman", "Restoration", "restoration-shaman"),
        ("Warlock", "Affliction", "affliction-warlock"),
        ("Warlock", "Demonology", "demonology-warlock"),
        ("Warlock", "Destruction", "destruction-warlock"),
        ("Warrior", "Arms", "arms-warrior"),
        ("Warrior", "Fury", "warrior"),
        ("Warrior", "Protection", "protection-warrior"),
    };

    public static IEnumerable<string> SpecNames => Specs.Select(s => $"{s.Class}{s.Spec}");

    public static List<ClassGuideMapping> GetMappings(string gearSet) =>
        Specs.Select(s => new ClassGuideMapping($"{BaseUrl}/{s.Slug}", s.Spec, s.Class) { GearSet = gearSet }).ToList();

    protected override (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) ParseGuide(
        ClassGuideMapping classGuide, string gearSet, IHtmlDocument doc, Action<string> logFunc)
        => MythicSimGuideParser.Parse(classGuide, gearSet, doc, logFunc,
            ItemSourceFileManager.ReadEnchantSources().Values);
}
