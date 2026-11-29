describe("PriceSources", function()
    ---@type DisenchantBuddy
    local DisenchantBuddy

    before_each(function()
        _G.Auctionator = nil
        _G.TSM_API = nil
        DisenchantBuddy = {}
        loadfile("PriceSources.lua")("DisenchantBuddy", DisenchantBuddy)
    end)

    it("should have no price source available without any supported addon", function()
        assert.is_false(DisenchantBuddy.IsPriceSourceAvailable())
        assert.is_nil(DisenchantBuddy.GetMaterialPrice(10940))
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
end)
