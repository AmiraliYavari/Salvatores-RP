ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local AdminPlayers = {}
AddEventHandler('s_Admin:Tag:set', function(source, activate)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        if activate then
            if AdminPlayers[source] == nil then
                AdminPlayers[source] = { source = source, permission = xPlayer.permission_level }
            end
        else
            if AdminPlayers[source] ~= nil then
                AdminPlayers[source] = nil
            end
        end
        TriggerClientEvent('s_Admin:Tag:set_admins', -1, AdminPlayers)
    end
end)

RegisterServerEvent("s_Admin:Tag")
AddEventHandler("s_Admin:Tag", function(state)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer and xPlayer.permission_level >= 1 then
        TriggerEvent('s_Admin:Tag:set', src, state)
    end
end)

ESX.RegisterServerCallback('s_Admin:Tag:getAdminsPlayers', function(source, cb)
    cb(AdminPlayers)
end)
