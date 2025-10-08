local mod = LibStub("AceAddon-3.0"):NewAddon("InternalCooldowns");

local options = {
	type = "group",
	args = {}
};

local optionFrames = {};
local ACD3 = LibStub("AceConfigDialog-3.0");

if not InternalCooldownsDB then
	InternalCooldownsDB = {
		activeCooldowns = {},
		persistCooldowns = true
	}
elseif not InternalCooldownsDB.activeCooldowns then
	InternalCooldownsDB.activeCooldowns = {}
	InternalCooldownsDB.persistCooldowns = true
end

function mod:OnInitialize()
	self.options = options

	if not InternalCooldownsDB then
		InternalCooldownsDB = {
			activeCooldowns = {},
			persistCooldowns = true
		}
	end
end;

function mod:RegisterModuleOptions(name, optionTbl, displayName)
	do return end
	options.args[name] = (type(optionTbl) == "function") and optionTbl() or optionTbl
	if not optionFrames.default then
		optionFrames.default = ACD3:AddToBlizOptions("InternalCooldowns", nil, nil, name)
	else
		optionFrames[name] = ACD3:AddToBlizOptions("InternalCooldowns", displayName, "InternalCooldowns", name)
	end
end;