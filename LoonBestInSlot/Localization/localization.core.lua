LBIS = {}
LBIS.L = {};
LBIS.ProfessionLabels = {};
local L = LBIS.L;
LBIS.ENGLISH_CLASS = {};

local function defaultFunc(L, key)
 if type(key) == "string" then
  local profession, level = key:match("^(%a+) %((%d+)%)$");
  local label = profession and LBIS.ProfessionLabels[profession];
  if label and label ~= "" then return label.." ("..level..")" end
 end
 -- If this function was called, we have no localization for this key.
 -- We could complain loudly to allow localizers to see the error of their ways, 
 -- but, for now, just return the key as its own localization. This allows you to 
 -- avoid writing the default localization out explicitly.
 return key;
end
setmetatable(L, {__index=defaultFunc});

local CLASS_NAMES = {};
for classID = 1, 11 do
 local classInfo = C_CreatureInfo.GetClassInfo(classID);
 if classInfo then
  CLASS_NAMES[classInfo.classFile] = classInfo.className;
 end
end
L["Druid"] = CLASS_NAMES.DRUID;
L["Hunter"] = CLASS_NAMES.HUNTER;
L["Mage"] = CLASS_NAMES.MAGE;
L["Paladin"] = CLASS_NAMES.PALADIN;
L["Priest"] = CLASS_NAMES.PRIEST;
L["Rogue"] = CLASS_NAMES.ROGUE;
L["Shaman"] = CLASS_NAMES.SHAMAN;
L["Warlock"] = CLASS_NAMES.WARLOCK;
L["Warrior"] = CLASS_NAMES.WARRIOR;

LBIS.ENGLISH_CLASS[CLASS_NAMES.DRUID] =  "Druid";
LBIS.ENGLISH_CLASS[CLASS_NAMES.HUNTER] =  "Hunter";
LBIS.ENGLISH_CLASS[CLASS_NAMES.MAGE] =  "Mage";
LBIS.ENGLISH_CLASS[CLASS_NAMES.PALADIN] =  "Paladin";
LBIS.ENGLISH_CLASS[CLASS_NAMES.PRIEST] =  "Priest";
LBIS.ENGLISH_CLASS[CLASS_NAMES.ROGUE] =  "Rogue";
LBIS.ENGLISH_CLASS[CLASS_NAMES.SHAMAN] =  "Shaman";
LBIS.ENGLISH_CLASS[CLASS_NAMES.WARLOCK] =  "Warlock";
LBIS.ENGLISH_CLASS[CLASS_NAMES.WARRIOR] =  "Warrior";