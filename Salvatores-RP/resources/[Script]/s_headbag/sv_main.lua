local ESX = exports['essentialmode']:getSharedObject()

local headBagTargets = {}


RegisterNetEvent("s_headbag:putOn", function(targetId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local tPlayer = ESX.GetPlayerFromId(targetId)

    if not tPlayer then
        TriggerClientEvent('esx:showNotification', src, '~r~Player Entekhab Shodeh Online Nist!')
        return
    end

    local srcPed = GetPlayerPed(src)
    local tgtPed = GetPlayerPed(targetId)
    local dist = #(GetEntityCoords(srcPed) - GetEntityCoords(tgtPed))

    if dist > 2.0 then
        TriggerClientEvent('esx:showNotification', src, '~r~Fasleh Zyad Ast!')
        return
    end

    if headBagTargets[targetId] then
        TriggerClientEvent('esx:showNotification', src, '~r~In Player Alan Goni Ro Sarash Dare!')
        return
    end

    local item = xPlayer.getInventoryItem('headbag')
    if item.count <= 0 then
        TriggerClientEvent('esx:showNotification', src, '~r~Shoma Goni Nadarid!')
        return
    end

    xPlayer.removeInventoryItem('headbag', 1)
    headBagTargets[targetId] = src

    TriggerClientEvent("s_headbag:StartThread", targetId)
    TriggerClientEvent('esx:showNotification', src, '~g~Roye Saresh Goni Raft')
    TriggerClientEvent('esx:showNotification', targetId, '~r~Goni Roye Sar Shoma Gozashte Shid')
end)


RegisterNetEvent("s_headbag:takeOff", function(targetId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local tPlayer = ESX.GetPlayerFromId(targetId)

    if not tPlayer then
        TriggerClientEvent('esx:showNotification', src, '~r~Player Entekhab Shodeh Online Nist!')
        return
    end

    local srcPed = GetPlayerPed(src)
    local tgtPed = GetPlayerPed(targetId)
    local dist = #(GetEntityCoords(srcPed) - GetEntityCoords(tgtPed))

    if dist > 2.0 then
        TriggerClientEvent('esx:showNotification', src, '~r~Fasleh Zyad Ast!')
        return
    end

    if headBagTargets[targetId] then
        TriggerClientEvent("s_headbag:CloseHeadBag", targetId)
        headBagTargets[targetId] = nil
        xPlayer.addInventoryItem('headbag', 1)

        TriggerClientEvent('esx:showNotification', src, '~g~Goni Ra Bardashtid')
        TriggerClientEvent('esx:showNotification', targetId, '~g~Goni Az Roye Sar Shoma Var Dashte Shod')
    else
        TriggerClientEvent('esx:showNotification', src, '~r~Goni Roye Saresh Nist!')
    end
end)


ESX.RegisterUsableItem("headbag", function(source)
    TriggerClientEvent("s_headbag:OpenBagMenu", source)
end)

RegisterCommand('gooni', function(source)
    TriggerClientEvent("s_headbag:OpenBagMenu", source)
end)
