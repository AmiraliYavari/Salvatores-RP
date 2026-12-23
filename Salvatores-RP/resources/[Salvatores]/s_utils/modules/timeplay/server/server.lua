local playerTime = {}

AddEventHandler('esx:playerLoaded', function(playerId, xPlayer)
    local identifier = xPlayer.identifier

    MySQL.Async.fetchScalar('SELECT timeplay FROM users WHERE identifier = @identifier', { ['@identifier'] = identifier },
        function(result)
            playerTime[identifier] = {
                time = result,
                source = playerId
            }
        end)

    Citizen.CreateThread(function()
        while ESX.GetPlayerFromId(playerId) do
            Citizen.Wait(60000)
            if playerTime[identifier] then
                playerTime[identifier].time = playerTime[identifier].time + 1
            end
        end
    end)
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local identifier = nil
    for id, data in pairs(playerTime) do
        if data.source == playerId then
            identifier = id
            break
        end
    end

    if identifier and playerTime[identifier] then
        MySQL.Async.execute('UPDATE users SET timeplay = @timeplay WHERE identifier = @identifier',
            {
                ['@timeplay'] = playerTime[identifier].time,
                ['@identifier'] = identifier
            }
        )
        playerTime[identifier] = nil
    end
end)

ESX.RegisterServerCallback('timeplay:getMyTime', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then
        cb(nil)
        return
    end

    local identifier = xPlayer.identifier
    local data = playerTime[identifier]

    if not data then
        cb(nil)
        return
    end

    cb(data.time)
end)

RegisterCommand('timeplay', function(source, args, rawCommand)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local identifier = xPlayer.identifier
        local result = 0

        if playerTime[identifier] then
            result = playerTime[identifier].time
            local days = math.floor(result / 1440)
            local hours = math.floor((result % 1440) / 60)
            local minutes = result % 60
            TriggerClientEvent('chat:addMessage', source,
                { args = { '^1[Time Play]: ^2' .. days .. ' ^3Days ^8| ^2' .. hours .. ' ^3Hours ^8| ^2' .. minutes .. '^3 Minutes' }
                })
        else
            TriggerEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Shoma Dakhel List Time Play Nistid!")
        end
    end
end, false)

RegisterCommand('gettimeplay', function(source, args, rawCommand)
    local xPlayer = ESX.GetPlayerFromId(source)
    if tonumber(xPlayer.permission_level) >= 1 then
        local xPlayertarget = ESX.GetPlayerFromId(tonumber(args[1]))
        if xPlayertarget then
            local identifier = xPlayertarget.identifier
            local result = 0

            if playerTime[identifier] then
                result = playerTime[identifier].time
                local days = math.floor(result / 1440)
                local hours = math.floor((result % 1440) / 60)
                local minutes = result % 60
                TriggerClientEvent('chat:addMessage', source,
                    { args = { '^1[Time Play]: ^2' .. days .. ' ^3Days ^8| ^2' .. hours .. ' ^3Hours ^8| ^2' .. minutes .. '^3 Minutes' }
                    })
            else
                TriggerEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Player Dakhel List Time Play Nist!")
            end
        end
    end
end, false)
