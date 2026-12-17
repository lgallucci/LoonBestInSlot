using AddonManager.FileManagers;
using AddonManager.Models;

namespace AddonManager
{
    public abstract class GuideImporter
    {
        public abstract Task ImportClasses(IEnumerable<ClassGuideMapping> specList, string gearSet, CancellationToken cancelToken, Action<string> logFunc);
        public abstract Task<string> ImportClass(ClassGuideMapping classGuide, string gearSet, CancellationToken cancelToken, Action<string> logFunc);
        public abstract void ImportNewItems();
        public abstract bool VerifyGuide(List<ItemSpec> items);
        public abstract void RefreshItems();
        public abstract Task UpdateEnchantsFromWowhead(CancellationToken cancelToken, Action<string> logFunc);
        public abstract Task UpdateItemsFromWowhead(CancellationToken cancelToken, Action<string> logFunc);


    }
}