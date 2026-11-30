---@class DisenchantBuddy
local DisenchantBuddy = select(2, ...)

if GetLocale() ~= "ruRU" then
    return
end

DisenchantBuddy.L = {
    ["Disenchant results:"] = "Результаты распыления:",
    ["Disenchanted from:"] = "Распылено из:",
    ["Modifier"] = "Модификатор",
    ["Only show disenchant info while this key is held down."] = "Показывать информацию о распылении только при зажатой клавише.",
    ["Materials"] = "Материалы",
    ["Dusts"] = "Пыль",
    ["Essences"] = "Сущности",
    ["Shards"] = "Осколки",
    ["Crystals"] = "Кристаллы",
    ["Item Level"] = "Уровень предмета",
    ["Exclude low-chance results"] = "Исключить результаты с низким шансом",
    ["Shopping list"] = "Список покупок",
    ["Create an Auctionator shopping list for all items that disenchant into this material."] = "Создать список покупок Auctionator со всеми предметами, которые распыляются в этот материал.",
    ["Created Auctionator shopping list: %s"] = "Создан список покупок Auctionator: %s",
    ["No item sources left after excluding low-chance results."] = "После исключения результатов с низким шансом предметов не осталось.",
    ["Show prices per material"] = "Показывать цену каждого материала",
    ["Show the price of each material in the tooltip."] = "Показывать цену каждого материала в подсказке.",
    ["Show average price"] = "Показывать среднюю цену",
    ["Show the average disenchant value based on material prices in the tooltip."] = "Показывать среднюю стоимость распыления на основе цен материалов в подсказке.",
    ["Hide tooltips without Enchanting"] = "Скрывать подсказки без Наложения чар",
    ["Hide the disenchant info while the character does not have the Enchanting profession."] = "Скрывать информацию о распылении, пока у персонажа нет профессии «Наложение чар».",
    ["Supported addons: %s"] = "Поддерживаемые аддоны: %s",
}
