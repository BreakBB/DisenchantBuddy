---@class DisenchantBuddy
local DisenchantBuddy = select(2, ...)

local L = DisenchantBuddy.L

local function GetModifier()
    return DisenchantBuddy_Profile and DisenchantBuddy_Profile.Modifier or "OFF"
end

---@param value string
local function SetModifier(value)
    DisenchantBuddy_Profile = DisenchantBuddy_Profile or {}
    DisenchantBuddy_Profile.Modifier = value
end

local function GetModifierOptions()
    local container = Settings.CreateControlTextContainer()
    container:Add("OFF", OFF)
    container:Add("SHIFT", SHIFT_KEY_TEXT)
    container:Add("ALT", ALT_KEY_TEXT)
    container:Add("CONTROL", CTRL_KEY_TEXT)
    return container:GetData()
end

---@param category table
---@param variable string
---@param key string
---@param name string
---@param tooltip string
local function CreatePriceCheckbox(category, variable, key, name, tooltip)
    local function GetValue()
        return (not DisenchantBuddy_Profile) or DisenchantBuddy_Profile[key] ~= false
    end

    local function SetValue(value)
        DisenchantBuddy_Profile = DisenchantBuddy_Profile or {}
        DisenchantBuddy_Profile[key] = value
    end

    local setting = Settings.RegisterProxySetting(category, variable, Settings.VarType.Boolean, name, true, GetValue, SetValue)
    local initializer = Settings.CreateCheckbox(category, setting, tooltip)
    initializer:AddModifyPredicate(function()
        return DisenchantBuddy.IsPriceSourceAvailable()
    end)
end

local function GetHideWithoutEnchanting()
    return DisenchantBuddy_Profile ~= nil and DisenchantBuddy_Profile.HideWithoutEnchanting == true
end

---@param value boolean
local function SetHideWithoutEnchanting(value)
    DisenchantBuddy_Profile = DisenchantBuddy_Profile or {}
    DisenchantBuddy_Profile.HideWithoutEnchanting = value
end

---@param mod string
function DisenchantBuddy.IsModifierDown(mod)
    if mod == "SHIFT" then
        return IsShiftKeyDown()
    elseif mod == "ALT" then
        return IsAltKeyDown()
    elseif mod == "CONTROL" then
        return IsControlKeyDown()
    end
    return true
end

function DisenchantBuddy.RegisterSettings()
    local category = Settings.RegisterVerticalLayoutCategory("Disenchant Buddy")
    local setting = Settings.RegisterProxySetting(category, "DISENCHANTBUDDY_MODIFIER", Settings.VarType.String, L["Modifier"], "OFF", GetModifier, SetModifier)
    Settings.CreateDropdown(category, setting, GetModifierOptions, L["Only show disenchant info while this key is held down."])
    local supportedAddons = L["Supported addons: %s"]:format(table.concat(DisenchantBuddy.GetPriceSourceNames(), ", "))
    CreatePriceCheckbox(category, "DISENCHANTBUDDY_SHOW_MATERIAL_PRICES", "ShowMaterialPrices", L["Show prices per material"],
        L["Show the price of each material in the tooltip."] .. "\n\n" .. supportedAddons)
    CreatePriceCheckbox(category, "DISENCHANTBUDDY_SHOW_AVERAGE_PRICE", "ShowAveragePrice", L["Show average price"],
        L["Show the average disenchant value based on material prices in the tooltip."] .. "\n\n" .. supportedAddons)
    local hideSetting = Settings.RegisterProxySetting(category, "DISENCHANTBUDDY_HIDE_WITHOUT_ENCHANTING", Settings.VarType.Boolean,
        L["Hide tooltips without Enchanting"], false, GetHideWithoutEnchanting, SetHideWithoutEnchanting)
    Settings.CreateCheckbox(category, hideSetting, L["Hide the disenchant info while the character does not have the Enchanting profession."])
    local materialsCategory = Settings.RegisterCanvasLayoutSubcategory(category, DisenchantBuddy.CreateMaterialsOverviewFrame(), L["Materials"])
    Settings.RegisterAddOnCategory(category)

    DisenchantBuddy.SettingsCategoryID = category:GetID()
    DisenchantBuddy.MaterialsCategoryID = materialsCategory:GetID()
end

DisenchantBuddy.RegisterSettings()
