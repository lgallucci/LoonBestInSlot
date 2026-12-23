using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.IO;
using System.Linq;
using System.Security;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using AddonManager.Avalonia.ViewModels;
using AddonManager.FileManagers;
using AddonManager.Models;
using AddonManager.MythicSim;
using AddonManager.SixtySim;
using Avalonia.Controls;
using Avalonia.Interactivity;
using DynamicData;

namespace AddonManager.Avalonia.Views;

public partial class GuideImporterView : UserControl
{
    private GuideImporter importer => IsMythicSim ? mythicSimImporter : IsSixtySim ? sixtySimImporter : wowheadImporter;
    private readonly GuideImporter wowheadImporter = new WowheadImporter();
    private readonly GuideImporter mythicSimImporter = new MythicSimImporter();
    private readonly GuideImporter sixtySimImporter = new SixtySimImporter();
    private bool IsMythicSim => (cmbSource?.SelectedItem as ComboBoxItem)?.Content?.ToString() == "MythicSim";
    private bool IsSixtySim => (cmbSource?.SelectedItem as ComboBoxItem)?.Content?.ToString() == "SixtySim";

    public GuideImporterView()
    {
        InitializeComponent();
    }

    private void SourceChanged(object? sender, SelectionChangedEventArgs e)
    {
        if (DataContext is not GuideImporterViewModel vm)
            return;

        vm.UseSource(IsMythicSim, IsSixtySim);
        cmbSpec.SelectedIndex = 0;
        cmbPhase.SelectedIndex = 0;
    }

    CancellationTokenSource _importCancelToken = new CancellationTokenSource();
    public async void ImportClick(object sender, RoutedEventArgs e)
    {
        ConsoleOut.Text = string.Empty;
        _importCancelToken = new CancellationTokenSource();

        var spec = cmbSpec?.SelectedItem as string;
        var selectedGearSet = cmbPhase?.SelectedItem as string;

        var specMapping = GetClassMappings(selectedGearSet).FirstOrDefault(gm => spec == $"{gm.ClassName}{gm.SpecName}");

        if (specMapping == null)
        {
            ConsoleOut.Text = $"ERROR! Can't find class / spec / phase: {spec}";
            return;
        }

        try
        {
            await importer.ImportClass(specMapping, specMapping.GearSet, _importCancelToken.Token, (log) => ConsoleOut.Text += log + Environment.NewLine);

            ConsoleOut.Text += $"{spec} Completed! - Verification Passed!" + Environment.NewLine;
        }
        catch (VerificationException vex)
        {
            ConsoleOut.Text += $"{spec} Completed! - Verification Failed! - {vex.Message.Substring(0, vex.Message.Length > 150 ? 150 : vex.Message.Length - 1)}..." + Environment.NewLine;
        }
        catch (ParseException ex)
        {
            ConsoleOut.Text += $"{spec} Failed! - {ex.Message.Substring(0, 150)}..." + Environment.NewLine;
        }
    }
    
    private IEnumerable<ClassGuideMapping> GetClassMappings(string? selectedGearSet)
    {
        if (IsMythicSim)
            return MythicSimImporter.GetMappings(selectedGearSet ?? "Raid");
        if (IsSixtySim)
            return SixtySimImporter.GetMappings(selectedGearSet ?? "Raid");

        return new ClassSpecGuideMappings().GuideMappings.Where(cm => cm.GearSet == selectedGearSet);
    }
    
    private async void ImportAllClick(object sender, RoutedEventArgs e)
    {
        ConsoleOut.Text = string.Empty;
        _importCancelToken = new CancellationTokenSource();

        var selectedGearSet = cmbPhase?.SelectedItem as string;
        var specMappingList = GetClassMappings(selectedGearSet);
        var logPath = Constants.CombinePath(Constants.ItemDbPath, "GuideImport.log");
        var logContents = new StringBuilder().AppendLine($"--- {DateTimeOffset.Now:O} Import All ({selectedGearSet}) ---");
        try
        {
            await importer.ImportClasses(specMappingList, specMappingList.First().GearSet, _importCancelToken.Token, log =>
            {
                ConsoleOut.Text += log + Environment.NewLine;
                logContents.AppendLine(log);
            });
        }
        finally
        {
            try
            {
                File.AppendAllText(logPath, logContents.AppendLine().ToString());
                ConsoleOut.Text += $"Import log saved to: {logPath}" + Environment.NewLine;
            }
            catch (Exception ex) when (ex is IOException or UnauthorizedAccessException)
            {
                ConsoleOut.Text += $"ERROR! Could not save import log to {logPath}: {ex.Message}" + Environment.NewLine;
            }
        }
    }

    private void CancelClick(object sender, RoutedEventArgs e)
    {
        _importCancelToken.Cancel();
    }
    
    private void LocalizeClick(object sender, RoutedEventArgs e)
    {
        ConsoleOut.Text = "Localizing Addon...";
        try
        {
            LocalizationFileManager.WriteLocalizationFiles();
            ConsoleOut.Text = "Localize Complete!";
        }
        catch (Exception ex) when (ex is IOException or UnauthorizedAccessException or FormatException)
        {
            ConsoleOut.Text = $"ERROR! Could not localize addon: {ex.Message}";
        }
    }

    private void LocalizationReportClick(object sender, RoutedEventArgs e)
    {
        try
        {
            ConsoleOut.Text = LocalizationReport.Generate(Constants.AddonPath);
        }
        catch (Exception ex) when (ex is IOException or UnauthorizedAccessException or FormatException)
        {
            ConsoleOut.Text = $"ERROR! Could not generate localization report: {ex.Message}";
        }
    }

    private void VerifyClick(object sender, RoutedEventArgs e)
    {
        ConsoleOut.Text = string.Empty;
        var selectedGearSet = cmbPhase?.SelectedItem as string;

        var specMappingList = GetClassMappings(selectedGearSet  );

        foreach(var specMapping in specMappingList)
        {
            var className = $"{specMapping.ClassName.Replace(" ", "")}{specMapping.SpecName}";
            var guide = ItemSpecFileManager.ReadGuide(Constants.CombinePath(Constants.AddonPath, $@"\Guides\{className.Replace(" ", "")}.lua"));

            try
            {
                foreach(var phase in guide.Item2.Keys)
                {
                    importer.VerifyGuide(guide.Item2[phase].ToList());
                }

                ConsoleOut.Text += $"{className}, Verification Passed!" + Environment.NewLine;
            }
            catch (VerificationException vex)
            {
                ConsoleOut.Text += $"{className} Verification Failed! - {vex.Message.Substring(0, vex.Message.Length > 150 ? 150 : vex.Message.Length - 1)}..." + Environment.NewLine;
            }
        }

    }

    private void RefreshClick(object sender, RoutedEventArgs e)
    {
        ConsoleOut.Text = "Refreshing Items...";

        importer.RefreshItems();

        ConsoleOut.Text = "Items Refreshed";
    }

    private async void RefreshAllClick(object sender, RoutedEventArgs e)
    {
        ConsoleOut.Text = string.Empty;

        await RefreshAllEnchantSources();
        await RefreshAllItemSources();

        ConsoleOut.Text = $"Refresh All Complete!" + Environment.NewLine + ConsoleOut.Text;
    }
    
    private async Task RefreshAllEnchantSources()
    {
        ConsoleOut.Text = $"Refreshing Enchants..." + Environment.NewLine + ConsoleOut.Text;
        _importCancelToken = new CancellationTokenSource();
        await importer.UpdateEnchantsFromWowhead(_importCancelToken.Token, (s) => { ConsoleOut.Text = s + Environment.NewLine + ConsoleOut.Text; });
    }

    private async Task RefreshAllItemSources()
    {
        ConsoleOut.Text = $"Refreshing Items..." + Environment.NewLine + ConsoleOut.Text;
        _importCancelToken = new CancellationTokenSource();

        importer.ImportNewItems();

        await importer.UpdateItemsFromWowhead(_importCancelToken.Token, (s) => { ConsoleOut.Text = s + Environment.NewLine + ConsoleOut.Text; });

        importer.RefreshItems();
    }
}
