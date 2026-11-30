---@class DisenchantBuddy
local DisenchantBuddy = select(2, ...)

if GetLocale() ~= "enUS" then
    return
end

DisenchantBuddy.L = {
    ["Disenchant results:"] = "Disenchant results:",
    ["Disenchanted from:"] = "Disenchanted from:",
    ["Modifier"] = "Modifier",
    ["Only show disenchant info while this key is held down."] = "Only show disenchant info while this key is held down.",
    ["Materials"] = "Materials",
    ["Dusts"] = "Dusts",
    ["Essences"] = "Essences",
    ["Shards"] = "Shards",
    ["Crystals"] = "Crystals",
    ["Item Level"] = "Item Level",
    ["Exclude low-chance results"] = "Exclude low-chance results",
    ["Shopping list"] = "Shopping list",
    ["Create an Auctionator shopping list for all items that disenchant into this material."] = "Create an Auctionator shopping list for all items that disenchant into this material.",
    ["Created Auctionator shopping list: %s"] = "Created Auctionator shopping list: %s",
    ["No item sources left after excluding low-chance results."] = "No item sources left after excluding low-chance results.",
    ["Show prices per material"] = "Show prices per material",
    ["Show the price of each material in the tooltip."] = "Show the price of each material in the tooltip.",
    ["Show average price"] = "Show average price",
    ["Show the average disenchant value based on material prices in the tooltip."] = "Show the average disenchant value based on material prices in the tooltip.",
    ["Hide tooltips without Enchanting"] = "Hide tooltips without Enchanting",
    ["Hide the disenchant info while the character does not have the Enchanting profession."] = "Hide the disenchant info while the character does not have the Enchanting profession.",
    ["Supported addons: %s"] = "Supported addons: %s",
}
