local questSources = setmetatable({}, { __mode = "k" });
local pending = {};
local eventFrame;

local function clientTitle(questId)
    if C_QuestLog and type(C_QuestLog.GetTitleForQuestID) == "function" then
        local title = C_QuestLog.GetTitleForQuestID(questId);
        if type(title) == "string" and title ~= "" then
            return title;
        end
    end
end

local sourceMeta = {};
sourceMeta.__concat = function(left, right)
    return setmetatable({ left = left, right = right }, sourceMeta);
end;

LBIS.Q = setmetatable({}, {
    __index = function(_, questId)
        if not LBIS.QuestNames[questId] then
            error("Missing English name for quest "..tostring(questId));
        end
        return setmetatable({ id = questId }, sourceMeta);
    end,
});

local function resolve(source)
    if type(source) ~= "table" then
        return tostring(source);
    elseif source.id then
        return clientTitle(source.id) or LBIS.QuestNames[source.id];
    end
    return resolve(source.left)..resolve(source.right);
end

-- Item sources remain strings while quest titles are resolved on access.
local itemMeta = {
    __index = function(item, key)
        if key == "Source" then
            return resolve(questSources[item]);
        end
    end,
};

function LBIS:PrepareQuestSources(items)
    for _, item in pairs(items) do
        if type(item.Source) == "table" and getmetatable(item.Source) == sourceMeta then
            questSources[item] = item.Source;
            item.Source = nil;
            setmetatable(item, itemMeta);
        end
    end
end

local function collectIds(source, ids)
    if type(source) == "table" then
        if source.id then
            ids[source.id] = true;
        else
            collectIds(source.left, ids);
            collectIds(source.right, ids);
        end
    end
end

local function onQuestLoaded(_, _, questId, success)
    local listeners = pending[questId];
    pending[questId] = nil;
    if not listeners or not success or not clientTitle(questId) then
        return;
    end
    for _, update in pairs(listeners) do
        update();
    end
end

function LBIS:WatchQuestSource(source, owner, update)
    local questSource = questSources[source];
    if not questSource then
        return;
    end
    update();

    if not C_QuestLog or type(C_QuestLog.GetTitleForQuestID) ~= "function" or
        type(C_QuestLog.RequestLoadQuestByID) ~= "function" then
        return;
    end
    local ids = {};
    collectIds(questSource, ids);
    for questId in pairs(ids) do
        if not clientTitle(questId) then
            if not eventFrame then
                eventFrame = CreateFrame("Frame");
                eventFrame:RegisterEvent("QUEST_DATA_LOAD_RESULT");
                eventFrame:SetScript("OnEvent", onQuestLoaded);
            end
            local request = not pending[questId];
            pending[questId] = pending[questId] or {};
            pending[questId][owner] = update;
            if request then
                C_QuestLog.RequestLoadQuestByID(questId);
            end
        end
    end
end
