---@class DisenchantBuddy
local DisenchantBuddy = select(2, ...)

if GetLocale() ~= "koKR" then
    return
end

DisenchantBuddy.L = {
    ["Disenchant results:"] = "마력 추출 결과:",
    ["Disenchanted from:"] = "다음에서 마력 추출:",
    ["Modifier"] = "수정 키",
    ["Only show disenchant info while this key is held down."] = "이 키를 누르고 있는 동안에만 마력 추출 정보를 표시합니다.",
    ["Materials"] = "재료",
    ["Dusts"] = "가루",
    ["Essences"] = "정수",
    ["Shards"] = "조각",
    ["Crystals"] = "수정",
    ["Item Level"] = "아이템 레벨",
    ["Exclude low-chance results"] = "확률이 낮은 결과 제외",
    ["Shopping list"] = "구매 목록",
    ["Create an Auctionator shopping list for all items that disenchant into this material."] = "이 재료로 마력 추출되는 모든 아이템으로 Auctionator 구매 목록을 만듭니다.",
    ["Created Auctionator shopping list: %s"] = "Auctionator 구매 목록 생성됨: %s",
    ["No item sources left after excluding low-chance results."] = "확률이 낮은 결과를 제외하면 남는 아이템이 없습니다.",
    ["Show prices per material"] = "재료별 가격 표시",
    ["Show the price of each material in the tooltip."] = "툴팁에 각 재료의 가격을 표시합니다.",
    ["Show average price"] = "평균 가격 표시",
    ["Show the average disenchant value based on material prices in the tooltip."] = "툴팁에 재료 가격을 기준으로 한 평균 마력 추출 가치를 표시합니다.",
    ["Hide tooltips without Enchanting"] = "마법부여 없으면 툴팁 숨기기",
    ["Hide the disenchant info while the character does not have the Enchanting profession."] = "캐릭터가 마법부여 전문 기술이 없으면 마력 추출 정보를 숨깁니다.",
    ["Supported addons: %s"] = "지원되는 애드온: %s",
}
