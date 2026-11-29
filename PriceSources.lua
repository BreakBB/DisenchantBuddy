---@class DisenchantBuddy
local DisenchantBuddy = select(2, ...)

---@class PriceSource
---@field isAvailable fun(): boolean
---@field getPrice fun(itemId: ItemId): number?

---@type PriceSource[]
local sources = {
    {
        isAvailable = function()
            return Auctionator ~= nil
        end,
        getPrice = function(itemId)
            return Auctionator.API.v1.GetAuctionPriceByItemID("DisenchantBuddy", itemId)
        end,
    },
    {
        isAvailable = function()
            return TSM_API ~= nil
        end,
        getPrice = function(itemId)
            return (TSM_API.GetCustomPriceValue("DBMarket", "i:" .. itemId))
        end,
    },
    {
        isAvailable = function()
            return OEMarketInfo ~= nil and OEMarketInfo(0)
        end,
        getPrice = function(itemId)
            local info = OEMarketInfo(itemId)
            return info and info.market
        end,
    },
    {
        isAvailable = function()
            return DaylightUI ~= nil and DaylightUI.AuctionPrices ~= nil
        end,
        getPrice = function(itemId)
            return (DaylightUI.AuctionPrices.Item(itemId))
        end,
    },
}

---@return boolean
function DisenchantBuddy.IsPriceSourceAvailable()
    for _, source in ipairs(sources) do
        if source.isAvailable() then
            return true
        end
    end
    return false
end

---Returns the price of the first available source that knows the item.
---@param itemId ItemId
---@return number?
function DisenchantBuddy.GetMaterialPrice(itemId)
    for _, source in ipairs(sources) do
        if source.isAvailable() then
            local price = source.getPrice(itemId)
            if price then
                return price
            end
        end
    end
    return nil
end
