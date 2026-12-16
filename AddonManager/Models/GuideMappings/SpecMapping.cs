﻿using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace AddonManager.Models.GuideMappings;
internal abstract class SpecMapping
{
    public string UrlBase => "https://www.wowhead.com/forever/guide/classes";
    public abstract string Class { get; }
    public abstract string Spec { get; }
    public virtual string SpecUrl => "bis-gear";

    public List<ClassGuideMapping> ToList()
    {
        var list = new List<ClassGuideMapping>
        {
            new ClassGuideMapping($"{UrlBase.Replace(" ", "-").ToLower()}/{Class.Replace(" ", "-").ToLower()}/{Spec.Replace(" ", "-").ToLower()}/{SpecUrl.Replace(" ", "-").ToLower()}", Spec, Class)
        };

        return list;
    }
}