describe("PriceSources", function()
    ---@type DisenchantBuddy
    local DisenchantBuddy

    before_each(function()
        _G.Auctionator = nil
        _G.TSM_API = nil
        _G.OEMarketInfo = nil
        _G.DaylightUI = nil
        DisenchantBuddy = {}
        loadfile("PriceSources.lua")("DisenchantBuddy", DisenchantBuddy)
    end)

    it("should have no price source available without any supported addon", function()
        assert.is_false(DisenchantBuddy.IsPriceSourceAvailable())
        assert.is_nil(DisenchantBuddy.GetMaterialPrice(10940))
    end)

    it("should list the names of all supported addons", function()
        assert.are_same({"Auctionator", "TradeSkillMaster", "Oribos Exchange", "Daylight UI"}, DisenchantBuddy.GetPriceSourceNames())
    end)

    describe("Auctionator", function()
        before_each(function()
            _G.Auctionator = {
                API = {
                    v1 = {
                        GetAuctionPriceByItemID = function(caller, itemId)
                            assert.are_same("DisenchantBuddy", caller)
                            return itemId == 10940 and 10000 or nil
                        end,
                    },
                },
            }
        end)

        it("should be an available price source when installed", function()
            assert.is_true(DisenchantBuddy.IsPriceSourceAvailable())
        end)

        it("should return the Auctionator price", function()
            assert.are_same(10000, DisenchantBuddy.GetMaterialPrice(10940))
        end)

        it("should return nil for unknown items", function()
            assert.is_nil(DisenchantBuddy.GetMaterialPrice(1))
        end)
    end)

    describe("TradeSkillMaster", function()
        local getCustomPriceValue

        before_each(function()
            getCustomPriceValue = spy.new(function(_, itemString)
                if itemString == "i:10940" then
                    return 5000
                end
                return nil, "Invalid price source"
            end)
            _G.TSM_API = { GetCustomPriceValue = getCustomPriceValue }
        end)

        it("should be an available price source when installed", function()
            assert.is_true(DisenchantBuddy.IsPriceSourceAvailable())
        end)

        it("should return the AuctionDB market value", function()
            assert.are_same(5000, DisenchantBuddy.GetMaterialPrice(10940))
            assert.spy(getCustomPriceValue).was.called_with("DBMarket", "i:10940")
        end)

        it("should return nil for unknown items", function()
            assert.is_nil(DisenchantBuddy.GetMaterialPrice(1))
        end)

        it("should prefer Auctionator over TradeSkillMaster", function()
            _G.Auctionator = {
                API = { v1 = { GetAuctionPriceByItemID = function() return 10000 end } },
            }

            assert.are_same(10000, DisenchantBuddy.GetMaterialPrice(10940))
        end)
    end)

    describe("Oribos Exchange", function()
        before_each(function()
            -- Like the real API, results are only returned when a table is passed in
            _G.OEMarketInfo = function(item, tr)
                if item == 0 then
                    return true
                end
                if tr then
                    for key in pairs(tr) do
                        tr[key] = nil
                    end
                end
                if tr and item == 10940 then
                    tr.market = 7500
                    tr.region = 8000
                end
                return tr
            end
        end)

        it("should be an available price source when its data is loaded", function()
            assert.is_true(DisenchantBuddy.IsPriceSourceAvailable())
        end)

        it("should not be available when no market data is loaded", function()
            _G.OEMarketInfo = function()
                return false
            end

            assert.is_false(DisenchantBuddy.IsPriceSourceAvailable())
        end)

        it("should return the market price", function()
            assert.are_same(7500, DisenchantBuddy.GetMaterialPrice(10940))
        end)

        it("should return nil for unknown items", function()
            assert.is_nil(DisenchantBuddy.GetMaterialPrice(1))
        end)

        it("should fall through to Daylight UI when the market price is zero", function()
            _G.OEMarketInfo = function(item)
                if item == 0 then
                    return true
                end
                return { market = 0 }
            end
            _G.DaylightUI = { AuctionPrices = { Item = function() return 1234 end } }

            assert.are_same(1234, DisenchantBuddy.GetMaterialPrice(10940))
        end)

        it("should prefer TradeSkillMaster over Oribos Exchange", function()
            _G.TSM_API = { GetCustomPriceValue = function() return 5000 end }

            assert.are_same(5000, DisenchantBuddy.GetMaterialPrice(10940))
        end)
    end)

    describe("Daylight UI", function()
        before_each(function()
            _G.DaylightUI = {
                AuctionPrices = {
                    Item = function(itemId)
                        if itemId == 10940 then
                            return 4200, 1700000000
                        end
                        return nil
                    end,
                },
            }
        end)

        it("should be an available price source when the price table is published", function()
            assert.is_true(DisenchantBuddy.IsPriceSourceAvailable())
        end)

        it("should not be available when the Auction House module is off", function()
            _G.DaylightUI = {}

            assert.is_false(DisenchantBuddy.IsPriceSourceAvailable())
        end)

        it("should return the price without the sighting time", function()
            assert.are_same(4200, DisenchantBuddy.GetMaterialPrice(10940))
        end)

        it("should return nil for unknown items", function()
            assert.is_nil(DisenchantBuddy.GetMaterialPrice(1))
        end)
    end)
end)
