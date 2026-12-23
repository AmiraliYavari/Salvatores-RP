ESX.RegisterServerCallback('s_Admin:Spect:GetData', function(source, cb, target)
    local xTarger = ESX.GetPlayerFromId(tonumber(target))
    local xPlayer = ESX.GetPlayerFromId(source)
    if xTarger and xPlayer.permission_level >= 1 then
        cb(xTarger)
    else
        cb(nil)
    end
end)

ESX.RegisterServerCallback('s_Admin:Spect:GetWorld', function(source, cb, target)
    local xTarger = ESX.GetPlayerFromId(tonumber(target))
    local xPlayer = ESX.GetPlayerFromId(source)
    if xTarger and xPlayer.permission_level >= 1 then
        cb(GetPlayerRoutingBucket(target))
    else
        cb(nil)
    end
end)

RegisterNetEvent("s_Admin:Spect:cw")
AddEventHandler("s_Admin:Spect:cw", function(world)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.permission_level >= 1 then
        SetPlayerRoutingBucket(src, world)
    end
end)

RegisterServerEvent("s_Admin:Spect:Check")
AddEventHandler("s_Admin:Spect:Check", function(target)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local targetPlayer = ESX.GetPlayerFromId(target)
    if xPlayer.permission_level >= 1 then
        if targetPlayer then
            if src ~= target then
                TriggerClientEvent("s_Admin:Spect:Start", src, target)
            else
                TriggerClientEvent('chat:addMessage', src,
                    { args = { '^1[SYSTEM]', 'Shoma Nemitavanid Spect Khodetan Shavid' } })
            end
        else
            TriggerClientEvent('chat:addMessage', src,
                { args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
        end
    end
end)


ESX.RegisterServerCallback('s_Admin:Spect:TargetPosition', function(source, cb, id)
    local xPlayer = ESX.GetPlayerFromId(source)
    local sPlayer = ESX.GetPlayerFromId(tonumber(id))
    if xPlayer.permission_level >= 1 then
        if xPlayer and sPlayer then
            cb(GetEntityCoords(GetPlayerPed(tonumber(id))))
        else
            cb(GetEntityCoords(GetPlayerPed(tonumber(source))))
        end
    end
end)
