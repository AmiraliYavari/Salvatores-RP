ESX, QBCore = nil, nil
if CAS.Framework == "qb" then
    QBCore = exports["qb-core"]:GetCoreObject()
else
    TriggerEvent(Config.ESX, function(obj) ESX = obj end)
end


GetPlayer = function(playerId)
    if CAS.Framework == "qb" then
        return QBCore.Functions.GetPlayer(playerId)
    else
        return ESX.GetPlayerFromId(playerId)
    end
end


AddItem     = function(player, itemName, count)
    local xPlayer = GetPlayer(player)
    if CAS.Framework == "qb" then
        return xPlayer.Functions.AddItem(itemName, count)
    else
        return xPlayer.addInventoryItem(itemName, count)
    end
end

AddWeapon   = function(player, itemName, count)
    local xPlayer = GetPlayer(player)
    if CAS.Framework == "qb" then
        return --
    else
        return xPlayer.addInventoryItem(itemName, count)
    end
end

Notify      = function(source, text)
    if CAS.Framework == "qb" then
        return TriggerClientEvent("QBCore:Notify", source, text)
    else
        local xPlayer = GetPlayer(source)
        TriggerClientEvent("esx:showNotification", source, text)
        return
    end
end

RemoveMoney = function(source, method, price)
    local player = GetPlayer(source)
    if method == 'bank' then
        if player.bank >= price then
            player.removeBank(price)
            return true
        else
            Notify(source, "Shoma Poul Kafi Nadarid")
            return false
        end
    elseif method == 'cash' then
        if player.money >= price then
            player.removeMoney(price)
            return true
        else
            Notify(source, "Shoma Poul Kafi Nadarid")
            return false
        end
    end
end