local ESX = exports["essentialmode"]:getSharedObject()

ESX.RegisterServerCallback("vms_barber:getMoney", function(source, cb, dataItem)
    local xPlayer = ESX.GetPlayerFromId(source)

    if not xPlayer then
        cb(false)
        return
    end

    if not dataItem then
        cb(false)
        return
    end

    local price = Config.Prices[dataItem]
    if not price then
        cb(false)
        return
    end

    local myMoney = xPlayer.money
    if myMoney >= price then
        TriggerClientEvent("esx:showNotification", source, Config.Translate[Config.Lang]["paid"]:format(price))
        xPlayer.removeMoney(price)
        cb(true)
    else
        TriggerClientEvent("esx:showNotification", source, Config.Translate[Config.Lang]["nomoney"])
        cb(false)
    end
end)

RegisterNetEvent("vms_barber:sv:setBusyChair")
AddEventHandler("vms_barber:sv:setBusyChair", function(barberId, chairId, toggle)
    local source = source
    if toggle == true then
        toggle = source
    end
    TriggerClientEvent("vms_barber:cl:setBusyChair", -1, barberId, chairId, toggle)
end)

RegisterNetEvent("vms_barber:sendData")
AddEventHandler("vms_barber:sendData", function(data, plBarberId)
    TriggerClientEvent("vms_barber:openBusiness", plBarberId, data, source)
end)

RegisterNetEvent("vms_barber:getClientSkin")
AddEventHandler("vms_barber:getClientSkin", function(clientId)
    TriggerClientEvent("vms_barber:getData", clientId, source)
end)

RegisterNetEvent("vms_barber:sv:updateClientSkin")
AddEventHandler("vms_barber:sv:updateClientSkin", function(clientId, type, new)
    TriggerClientEvent("vms_barber:cl:updateClientSkin", clientId, type, new)
end)

RegisterNetEvent("vms_barber:sv:updateCam")
AddEventHandler("vms_barber:sv:updateCam", function(clientId)
    TriggerClientEvent("vms_barber:cl:updateCam", clientId)
end)

RegisterNetEvent("vms_barber:sv:closeCam")
AddEventHandler("vms_barber:sv:closeCam", function(clientId)
    TriggerClientEvent("vms_barber:cl:closeCam", clientId)
end)

RegisterNetEvent("vms_barber:sv:loadPlayerSkin")
AddEventHandler("vms_barber:sv:loadPlayerSkin", function(clientId)
    TriggerClientEvent("vms_barber:cl:loadPlayerSkin", clientId)
end)

RegisterNetEvent("vms_barber:sv:buyClient")
AddEventHandler("vms_barber:sv:buyClient", function(clientId)
    TriggerClientEvent("vms_barber:cl:animation", source)
    TriggerClientEvent("vms_barber:cl:buyClient", clientId)
end)
