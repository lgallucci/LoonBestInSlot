LBIS.ReCacheDate = time({year=2025, month=11, day=20, hour=00})
LBIS.SpellCache = {};
LBIS.ItemCacheRetryCount = {};

function LBIS:PreCacheItems()
    if LBIS.AllItemsCached then return LBIS.AllItemsCached; end

    LBIS.AllItemsCached = true;
    --If cache date is updated (because of cache changing) reset the cache
    if (not LBISServerSettings.LastCacheDate or LBISServerSettings.LastCacheDate < LBIS.ReCacheDate) then
        print(LBIS.UIText.CacheCleared);
        LBISServerSettings.ItemCache = {};
        LBISServerSettings.LastCacheDate = time();
    end

    --If language is switched between logins, reset cache
    if (GetLocale() ~= LBISServerSettings.CurrentLocale) then
        print(LBIS.UIText.CacheLocaleChanged);
        LBISServerSettings.CurrentLocale = GetLocale();
        LBISServerSettings.ItemCache = {};
        LBISServerSettings.LastCacheDate = time();
    end

    for prioSpec in pairs(LBISServerSettings.CustomList) do
        for prioSlot in pairs(LBISServerSettings.CustomList[prioSpec]) do
            LBIS:ConvertCustomList(LBISServerSettings.CustomList[prioSpec][prioSlot]);
        end
    end

    for itemId, _ in pairs(LBIS.ItemSources) do
        if itemId and itemId ~= 0 then
            LBIS:CacheItem(itemId);
        end
    end
    return LBIS.AllItemsCached;
end

function LBIS:CacheItem(itemId)
    LBIS:GetItemInfo(itemId, function(cacheItem)
        if cacheItem and cacheItem.Name ~= nil then
            LBIS.ItemCacheRetryCount[itemId] = nil;
        else
            LBIS:ReCacheItem(itemId)
        end
    end);
end

function LBIS:ReCacheItem(itemId)

    LBIS.ItemCacheRetryCount[itemId] = (LBIS.ItemCacheRetryCount[itemId] or 0) + 1;

    if LBIS.ItemCacheRetryCount[itemId] <= 5 and C_Timer and C_Timer.After then
        C_Timer.After(1, function()
            LBIS:CacheItem(itemId)
        end);
        return;
    end

    LBIS:GetItemInfo(itemId, function(cacheItem)
        if not cacheItem or cacheItem.Name == nil then
            LBIS:Error(LBIS.UIText.CacheItemFailed:format(itemId), cacheItem);
        end
    end);
end

local itemSlots = {};
itemSlots["INVTYPE_NON_EQUIP"] = LBIS.L["None"];
itemSlots["INVTYPE_HEAD"] = LBIS.L["Head"];
itemSlots["INVTYPE_NECK"] = LBIS.L["Neck"];
itemSlots["INVTYPE_SHOULDER"] = LBIS.L["Shoulder"];
itemSlots["INVTYPE_BODY"] = LBIS.L["Shirt"];
itemSlots["INVTYPE_CHEST"] = LBIS.L["Chest"];
itemSlots["INVTYPE_WAIST"] = LBIS.L["Waist"];
itemSlots["INVTYPE_LEGS"] = LBIS.L["Legs"];
itemSlots["INVTYPE_FEET"] = LBIS.L["Feet"];
itemSlots["INVTYPE_WRIST"] = LBIS.L["Wrist"];
itemSlots["INVTYPE_HAND"] = LBIS.L["Hands"];
itemSlots["INVTYPE_FINGER"] = LBIS.L["Ring"];
itemSlots["INVTYPE_TRINKET"] = LBIS.L["Trinket"];
itemSlots["INVTYPE_WEAPON"] = LBIS.L["Main Hand"].."/"..LBIS.L["Off Hand"];
itemSlots["INVTYPE_SHIELD"] = LBIS.L["Off Hand"];
itemSlots["INVTYPE_RANGED"] = LBIS.L["Ranged"];
itemSlots["INVTYPE_CLOAK"] = LBIS.L["Back"];
itemSlots["INVTYPE_BAG"] = LBIS.L["Bag"];
itemSlots["INVTYPE_TABARD"] = LBIS.L["Tabard"];
itemSlots["INVTYPE_ROBE"] = LBIS.L["Chest"];
itemSlots["INVTYPE_WEAPONMAINHAND"] = LBIS.L["Main Hand"];
itemSlots["INVTYPE_2HWEAPON"] = LBIS.L["Main Hand"];
itemSlots["INVTYPE_WEAPONOFFHAND"] = LBIS.L["Off Hand"];
itemSlots["INVTYPE_HOLDABLE"] = LBIS.L["Off Hand"];
itemSlots["INVTYPE_AMMO"] = LBIS.L["Ammo"];
itemSlots["INVTYPE_THROWN"] = LBIS.L["Ranged"];
itemSlots["INVTYPE_RANGEDRIGHT"] = LBIS.L["Ranged"];
itemSlots["INVTYPE_QUIVER"] = LBIS.L["Quiver"];
itemSlots["INVTYPE_RELIC"] = LBIS.L["Ranged"];
function LBIS:GetItemInfo(itemId, returnFunc)

    if itemId == nil or not itemId or itemId <= 0 then
        returnFunc({ Name = nil, Link = nil, Quality = nil, Type = nil, SubType = nil, Texture = nil, Class = nil, Slot = nil });
        return;
    end

    local cachedItem = LBISServerSettings.ItemCache[itemId];

    if cachedItem then
        returnFunc(cachedItem);
    else
        local itemCache = Item:CreateFromItemID(itemId)

        itemCache:ContinueOnItemLoad(function()
            local itemId, itemType, subType, itemSlot, _, classId = C_Item.GetItemInfoInstant(itemId);
            local name = itemCache:GetItemName();

            local newItem = {
                Id = itemId,
                Name = name,
                Link = itemCache:GetItemLink(),
                Quality = itemCache:GetItemQuality(),
                Type = itemType,
                SubType = subType,                
                Texture = itemCache:GetItemIcon(),
                Class = classId,
                Slot = itemSlots[itemSlot]
            };

            if name and LBIS.ItemSources[itemId] ~= nil then
                LBISServerSettings.ItemCache[itemId] = newItem;
            end

            returnFunc(newItem);
        end);
    end
end

function LBIS:GetSpellInfo(spellId, returnFunc)

    if not spellId or spellId <= 0 then
        returnFunc({ Name = nil, Link = nil, Quality = nil, Type = nil, SubType = nil, Texture = nil });
    end

    local cachedSpell = LBIS.SpellCache[spellId];

    if cachedSpell then
        returnFunc(cachedSpell);
    else
        local spellCache = Spell:CreateFromSpellID(spellId)

        spellCache:ContinueOnSpellLoad(function()
            local name = spellCache:GetSpellName();

            local newSpell = {
                Id = spellId,
                Name = name,
                SubText = spellCache:GetSpellSubtext(),
                Texture = C_Spell.GetSpellTexture(spellId)
            };

            if name then
                LBIS.SpellCache[spellId] = newSpell;
            end

            returnFunc(newSpell);
        end);
    end
end

