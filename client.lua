
CreateThread(function()
    local resName = GetCurrentResourceName()
    if resName ~= 'v2-fishingshop' then
        print("^1[ERROR] Resource must be named 'v2-fishingshop'. Current name: " .. resName .. "^0")
        -- Optional: kick the player (requires server-side event)
        TriggerServerEvent("v2-fishingshop:wrongName")
    end
end)

local RSGCore = exports['rsg-core']:GetCoreObject()

-- Spawn all fishing shop blips and third-eye zones
Citizen.CreateThread(function()
    for _, shop in pairs(Config.Shops) do
        -- Add RedM blip
        local blip = Citizen.InvokeNative(0x554D9D53F696D002, shop.coords.x, shop.coords.y, shop.coords.z) -- _ADD_BLIP_FOR_COORD
        Citizen.InvokeNative(0x662D364ABF16DE2F, blip, shop.blip.sprite) -- _SET_BLIP_SPRITE
        Citizen.InvokeNative(0x9CB1A1623062F402, blip, shop.blip.color) -- _SET_BLIP_COLOUR
        Citizen.InvokeNative(0xAE6ADA8FE7E84ACC, blip, true) -- _SET_BLIP_DISPLAY
        Citizen.InvokeNative(0x9CB1A1623062F402, blip, shop.blip.scale or 0.8)
        Citizen.InvokeNative(0x9CB1A1623062F402, blip, shop.blip.text) -- name
       
        -- Add third-eye target
        exports.ox_target:addBoxZone({
            coords = shop.coords,
            size = shop.size,
            rotation = shop.rotation,
            debug = false,
            options = {
                {
                    name = "fishing_shop_buy",
                    icon = 'fa-solid fa-fish',
                    label = 'Buy Items',
                    onSelect = function()
                        OpenBuyMenu()
                    end
                },
                {
                    name = "fishing_shop_sell",
                    icon = 'fa-solid fa-dollar-sign',
                    label = 'Sell Fish',
                    onSelect = function()
                        OpenSellMenu()
                    end
                }
            }
        })
    end
end)

-- Buy Menu
function OpenBuyMenu()
    local options = {}
    for _, v in pairs(Config.BuyItems) do
        options[#options+1] = {
            title = v.label,
            description = "$"..v.price,
            event = 'fishing:buyItem',
            args = {item = v.name, price = v.price}
        }
    end

    lib.registerContext({
        id = 'fishing_buy',
        title = 'Buy Fishing Items',
        options = options
    })
    lib.showContext('fishing_buy')
end

-- Sell Menu
function OpenSellMenu()
    local options = {}
    for _, v in pairs(Config.SellItems) do
        options[#options+1] = {
            title = v.label,
            description = "Sell for $"..v.price,
            event = 'fishing:sellItem',
            args = {item = v.name, price = v.price}
        }
    end

    lib.registerContext({
        id = 'fishing_sell',
        title = 'Sell Fish',
        options = options
    })
    lib.showContext('fishing_sell')
end
