local RSGCore = exports['rsg-core']:GetCoreObject()

-- BUY
RegisterNetEvent("fishing:buyItem", function(item, price)
    local src = source
    local Player = RSGCore.Functions.GetPlayer(src)

    if Player.Functions.RemoveMoney("cash", price) then
        Player.Functions.AddItem(item, 1)
        TriggerClientEvent('ox_lib:notify', src, {type = 'success', description = "You bought 1x "..item.." for $"..price})
    else
        TriggerClientEvent('ox_lib:notify', src, {type = 'error', description = "Not enough money!"})
    end
end)

-- SELL
RegisterNetEvent("fishing:sellItem", function(item, price)
    local src = source
    local Player = RSGCore.Functions.GetPlayer(src)

    if Player.Functions.RemoveItem(item, 1) then
        Player.Functions.AddMoney("cash", price)
        TriggerClientEvent('ox_lib:notify', src, {type = 'success', description = "You sold 1x "..item.." for $"..price})
    else
        TriggerClientEvent('ox_lib:notify', src, {type = 'error', description = "You don’t have that fish!"})
    end
end)
