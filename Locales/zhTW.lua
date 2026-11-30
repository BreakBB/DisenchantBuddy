---@class DisenchantBuddy
local DisenchantBuddy = select(2, ...)

if GetLocale() ~= "zhTW" then
    return
end

DisenchantBuddy.L = {
    ["Disenchant results:"] = "分解結果：",
    ["Disenchanted from:"] = "分解自：",
    ["Modifier"] = "修改鍵",
    ["Only show disenchant info while this key is held down."] = "僅在按住此鍵時顯示分解資訊。",
    ["Materials"] = "材料",
    ["Dusts"] = "塵",
    ["Essences"] = "精華",
    ["Shards"] = "碎片",
    ["Crystals"] = "水晶",
    ["Item Level"] = "物品等級",
    ["Exclude low-chance results"] = "排除低機率結果",
    ["Shopping list"] = "購物清單",
    ["Create an Auctionator shopping list for all items that disenchant into this material."] = "建立一個Auctionator購物清單，包含所有可分解為此材料的物品。",
    ["Created Auctionator shopping list: %s"] = "已建立Auctionator購物清單：%s",
    ["No item sources left after excluding low-chance results."] = "排除低機率結果後沒有剩餘物品。",
    ["Show prices per material"] = "顯示每種材料的價格",
    ["Show the price of each material in the tooltip."] = "在滑鼠提示中顯示每種材料的價格。",
    ["Show average price"] = "顯示平均價格",
    ["Show the average disenchant value based on material prices in the tooltip."] = "在滑鼠提示中顯示基於材料價格的平均分解價值。",
    ["Hide tooltips without Enchanting"] = "沒有附魔時隱藏提示",
    ["Hide the disenchant info while the character does not have the Enchanting profession."] = "當角色沒有附魔專業時，隱藏分解資訊。",
    ["Supported addons: %s"] = "支援的插件：%s",
}
