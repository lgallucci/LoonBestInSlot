-- Run from the repository root with: lua tests/QuestLocalization.lua
LBIS = { QuestNames = {
    [1] = "Fallback 1", [2] = "Fallback 2", [3] = "Fallback",
    [4] = "Fallback", [5] = "Fallback", [6] = "Fallback",
} }
local titles, requests = {}, {}
local eventFrame
CreateFrame = function()
    eventFrame = {}
    function eventFrame:RegisterEvent(event) assert(event == "QUEST_DATA_LOAD_RESULT") end
    function eventFrame:SetScript(_, callback) self.callback = callback end
    return eventFrame
end
C_QuestLog = {
    GetTitleForQuestID = function(id) return titles[id] end,
    RequestLoadQuestByID = function(id) requests[id] = (requests[id] or 0) + 1 end,
}
dofile("LoonBestInSlot/Localization/localization.quests.lua")

local function source(value)
    local item = { Source = value }
    LBIS:PrepareQuestSources({ item })
    return item
end
titles[1] = "Cached"
local item = source(LBIS.Q[1].."~"..LBIS.Q[2])
assert(type(item.Source) == "string" and item.Source == "Cached~Fallback 2" and not eventFrame,
    "item sources must remain strings and database loading must not request quest data")
assert(not pcall(function() return LBIS.Q[999] end), "missing quest names must be reported")
local updates = 0
local owner = {}
local function updated() updates = updates + 1 end
LBIS:WatchQuestSource(item, owner, updated)
LBIS:WatchQuestSource(item, owner, updated)
assert(requests[2] == 1 and not requests[1], "cached titles and duplicate requests must be handled")
eventFrame.callback(eventFrame, "QUEST_DATA_LOAD_RESULT", 2, false)
assert(item.Source == "Cached~Fallback 2" and updates == 2, "failed loads must retain the fallback")
LBIS:WatchQuestSource(item, owner, updated)
assert(requests[2] == 2, "failed requests must be retryable")
titles[2] = ""
eventFrame.callback(eventFrame, "QUEST_DATA_LOAD_RESULT", 2, true)
assert(item.Source == "Cached~Fallback 2" and updates == 3, "empty titles must retain the fallback")
LBIS:WatchQuestSource(item, owner, updated)
titles[2] = "Loaded"
eventFrame.callback(eventFrame, "QUEST_DATA_LOAD_RESULT", 2, true)
assert(item.Source == "Cached~Loaded" and updates == 5, "loaded titles must update the source")

local lateCached = source(LBIS.Q[4])
titles[4] = "Already loaded"
LBIS:WatchQuestSource(lateCached, {}, updated)
assert(lateCached.Source == "Already loaded" and updates == 6 and not requests[4],
    "titles cached after database loading must be used when the row is displayed")

C_QuestLog.RequestLoadQuestByID = function(id)
    titles[id] = "Synchronous"
    eventFrame.callback(eventFrame, "QUEST_DATA_LOAD_RESULT", id, true)
end
local synchronous = source(LBIS.Q[5])
LBIS:WatchQuestSource(synchronous, {}, updated)
assert(synchronous.Source == "Synchronous" and updates == 8,
    "synchronous load events must update the source")

titles[6] = nil
C_QuestLog.RequestLoadQuestByID = function() end
local shared = source(LBIS.Q[6])
local firstUpdates = 0
LBIS:WatchQuestSource(shared, {}, function() firstUpdates = firstUpdates + 1 end)
titles[6] = "Shared"
LBIS:WatchQuestSource(shared, {}, function() end)
eventFrame.callback(eventFrame, "QUEST_DATA_LOAD_RESULT", 6, true)
assert(firstUpdates == 2, "pending rows must update even if another row already resolved the shared source")

C_QuestLog = nil
local unavailable = source(LBIS.Q[3])
LBIS:WatchQuestSource(unavailable, {}, updated)
assert(unavailable.Source == "Fallback", "missing client APIs must retain the fallback")
print("Quest localization tests passed")
