using AddonManager.FileManagers;
using AddonManager.Models;
using AngleSharp.Html.Dom;

namespace AddonManager.SixtySim;

public class SixtySimImporter : WowheadImporter
{
    public const string BaseUrl = "https://sixtysim.com/guides";
    public static readonly string[] GearSets = { "PreRaid", "Raid" };

    private static readonly (string Class, string Spec, string Slug)[] Specs =
    {
        ("Druid", "Balance", "druid/balance"),
        ("Druid", "Cat", "druid/feral"),
        ("Druid", "Bear", "druid/feral-tank"),
        ("Druid", "Restoration", "druid/restoration"),
        ("Hunter", "Beast Mastery", "hunter/beast-mastery"),
        ("Hunter", "Marksmanship", "hunter/marksmanship"),
        ("Hunter", "Survival", "hunter/survival"),
        ("Mage", "Arcane", "mage/arcane"),
        ("Mage", "Fire", "mage/fire"),
        ("Mage", "Frost", "mage/frost"),
        ("Paladin", "Holy", "paladin/holy"),
        ("Paladin", "Protection", "paladin/protection"),
        ("Paladin", "Retribution", "paladin/retribution"),
        ("Priest", "Discipline", "priest/discipline"),
        ("Priest", "Holy", "priest/holy"),
        ("Priest", "Shadow", "priest/shadow"),
        ("Rogue", "Assassination", "rogue/assassination"),
        ("Rogue", "Combat", "rogue/combat"),
        ("Rogue", "Subtlety", "rogue/subtlety"),
        ("Shaman", "Elemental", "shaman/elemental"),
        ("Shaman", "Enhancement", "shaman/enhancement"),
        ("Shaman", "Restoration", "shaman/restoration"),
        ("Warlock", "Affliction", "warlock/affliction"),
        ("Warlock", "Demonology", "warlock/demonology"),
        ("Warlock", "Destruction", "warlock/destruction"),
        ("Warrior", "Arms", "warrior/arms"),
        ("Warrior", "Fury", "warrior/fury"),
        ("Warrior", "Protection", "warrior/protection")
    };

    public static IEnumerable<string> SpecNames => Specs.Select(spec => $"{spec.Class}{spec.Spec}");

    public static List<ClassGuideMapping> GetMappings(string gearSet) =>
        Specs.Select(spec => new ClassGuideMapping(
            $"{BaseUrl}/{spec.Slug}/gear/?fight=bench3&gear=phase1", spec.Spec, spec.Class)
        {
            GearSet = gearSet
        }).ToList();

    protected override (Dictionary<int, EnchantSpec>, Dictionary<int, ItemSpec>) ParseGuide(
        ClassGuideMapping classGuide, string gearSet, IHtmlDocument doc, Action<string> logFunc) =>
        SixtySimGuideParser.Parse(classGuide, gearSet, doc, logFunc, ItemSourceFileManager.ReadEnchantSources().Values);
}
