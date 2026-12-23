ESX = nil

CreateThread(function()
    while not ESX do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Wait(500)
    end
end)

function GetIdentifier(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local identifier = xPlayer.identifier
        return identifier
    end
end

function ShowNotification(source, message)
    TriggerClientEvent('esx:showNotification', source, message)
end

function GetMoney(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        return xPlayer.money
    end
end

function RemoveMoney(source, value)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        xPlayer.removeMoney(value)
    end
end

function AddMoney(source, value)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        xPlayer.addMoney(value)
    end
end

function GetName(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    return xPlayer.fullname or 'NIL'
end

function CanCarryItem(source, item, _amount)
    local amount = tonumber(_amount)
    if exports['s_inventory']:CanCarryItem(source, item, amount) then
        return true
    end
    return false
end

function GetInventory(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        return xPlayer.GetInventoryServer()
    end
end

function RemoveInventoryItem(source, item, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        xPlayer.removeInventoryItem(item, amount)
    end
end

function AddInventoryItem(source, item, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        xPlayer.addInventoryItem(item, amount)
    end
end
