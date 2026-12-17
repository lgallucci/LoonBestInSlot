using AddonManager.Models.GuideMappings;

namespace AddonManager.Models;
public class ClassGuideMapping
{
    public ClassGuideMapping(string webAddress, string specName, string className)
    {
        WebAddress = webAddress;
        SpecName = specName;
        ClassName = className;
    }

    public string WebAddress { get; set; }
    public string SpecName { get; set; }
    public string ClassName { get; set; }
    public string GearSet { get; set; } = "Raid";
}

public class GuideMapping
{
    public string SlotHtmlId { get; set; } = string.Empty;
    public bool Enabled { get; set; } = false;

    public static implicit operator GuideMapping(string htmlId)
    {
        return new GuideMapping()
        {
            SlotHtmlId = htmlId,
            Enabled = true
        };
    }
}

public class ClassSpecGuideMappings
{
    public List<ClassGuideMapping> GuideMappings { get; set; }
    public ClassSpecGuideMappings()
    {
        GuideMappings =
        [
            .. new DruidBalanceMapping().ToList(),
            .. new DruidCatMapping().ToList(),
            .. new DruidBearMapping().ToList(),
            .. new DruidRestoMapping().ToList(),
            .. new HunterBeastMasteryMapping().ToList(),
            .. new HunterMarksmanshipMapping().ToList(),
            .. new HunterSurvivalMapping().ToList(),
            .. new MageArcaneMapping().ToList(),
            .. new MageFireMapping().ToList(),
            .. new MageFrostMapping().ToList(),
            .. new PaladinHolyMapping().ToList(),
            .. new PaladinProtectionMapping().ToList(),
            .. new PaladinRetributionMapping().ToList(),
            .. new PriestHolyMapping().ToList(),
            .. new PriestShadowMapping().ToList(),
            .. new RogueMapping().ToList(),
            .. new ShamanElementalMapping().ToList(),
            .. new ShamanEnhancementMapping().ToList(),
            .. new ShamanRestorationMapping().ToList(),
            .. new WarlockAfflictionMapping().ToList(),
            .. new WarlockDemonologyMapping().ToList(),
            .. new WarlockDestructionMapping().ToList(),
            .. new WarriorArmsMapping().ToList(),
            .. new WarriorFuryMapping().ToList(),
            .. new WarriorProtectionMapping().ToList(),
        ];
    }
}