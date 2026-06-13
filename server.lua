local QBCore = exports['qb-core']:GetCoreObject()

QBCore.Functions.CreateCallback('elite-vehicle-repair:server:hasItem', function(source, cb)
    local Player = QBCore.Functions.GetPlayer(source)
    if not Player then
        cb(false)
        return
    end

    local item = Player.Functions.GetItemByName(Config.RepairItem)
    cb(item ~= nil and (item.amount or 0) > 0)
end)

QBCore.Functions.CreateCallback('elite-vehicle-repair:server:consumeItem', function(source, cb)
    local Player = QBCore.Functions.GetPlayer(source)
    if not Player then
        cb(false)
        return
    end

    local item = Player.Functions.GetItemByName(Config.RepairItem)
    if not item or (item.amount or 0) <= 0 then
        cb(false)
        return
    end

    if Config.RemoveItemOnSuccess then
        local removed = Player.Functions.RemoveItem(Config.RepairItem, 1)
        if removed then
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[Config.RepairItem], 'remove')
            cb(true)
        else
            cb(false)
        end
    else
        cb(true)
    end
end)
