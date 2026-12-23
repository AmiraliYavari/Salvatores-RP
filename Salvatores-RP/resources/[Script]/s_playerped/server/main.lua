Framework = nil

lib.locale()

local insertTable = 'INSERT INTO playerpeds (`identifier`, `ped`) VALUES (@identifier, @ped)'
local removeTable = 'DELETE FROM playerpeds WHERE `identifier` = @identifier AND `id` = @id'
local updateTable = 'UPDATE playerpeds SET `default` = 1 WHERE `identifier` = @identifier AND `id` = @id'
local cleardefaultTable = 'UPDATE playerpeds SET `default` = 0 WHERE `identifier` = @identifier'

local function IsPedValid(model)
    if Config.CustomPeds[model] then
        return true
    end
    for _, validModel in ipairs(Config.VanillaPeds) do
        if model == validModel then
            return true
        end
    end
    return false
end


TriggerEvent('esx:getSharedObject', function(obj) Framework = obj end)


RegisterCommand('setped', function(source, args)
    local playerId = tonumber(args[1])
    local xPlayer = Framework.GetPlayerFromId(source)
    if xPlayer.permission_level >= 17 then
        local xTarget = Framework.GetPlayerFromId(playerId)
        if not xTarget then
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[Error]', 'Player Peyda Nashod' } })
            return
        end
        TriggerClientEvent('S-playerped:GivePedDialogue', source, {
            playerid = playerId,
            name = xTarget.fullname,
            identifier = xTarget.identifier
        })
    else
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[Error]', 'Dastresi Kafi Nadarid' } })
    end
end, false)


local function GetPlayer(playerid)
    return Framework.GetPlayerFromId(playerid)
end

local function GetPlayerId(playerid)
    local xPlayer = Framework.GetPlayerFromId(playerid)
    return xPlayer and xPlayer.identifier or nil
end

local function GetPlayerPeds(id)
    local peds = {}
    local result = MySQL.Sync.fetchAll('SELECT * FROM playerpeds WHERE identifier = @identifier',
        { ['@identifier'] = id })
    for _, v in ipairs(result) do
        peds[#peds + 1] = v
    end
    return peds
end

lib.callback.register('S-playerped:GetPlayerPeds', function(source, target)
    local src = target or source
    local playerid = GetPlayerId(src)
    return GetPlayerPeds(playerid)
end)

lib.callback.register('S-playerped:GetDefaultPed', function(source)
    local playerid = GetPlayerId(source)
    local result = MySQL.Sync.fetchAll('SELECT * FROM playerpeds WHERE identifier = @identifier AND `default` = 1', {
        ['@identifier'] = playerid
    })
    return result[1] and result[1].ped or false
end)



RegisterServerEvent('S-playerped:ResetAllPeds')
AddEventHandler('S-playerped:ResetAllPeds', function()
    local src = source
    local playerid = GetPlayerId(source)
    MySQL.Sync.execute('UPDATE playerpeds SET `default` = 0 WHERE identifier = @identifier', {
        ['@identifier'] = playerid
    })
    TriggerClientEvent('S-playerped:ResetPlayerPed', src)
end)



RegisterNetEvent('S-playerped:SetPlayerPed', function(data)
    local src = source
    local xPlayer = Framework.GetPlayerFromId(src)
    if xPlayer.permission_level >= 17 or data.permission_level then
        -- if IsPedValid(data.model) then
        MySQL.Sync.insert(insertTable, { ['@identifier'] = data.identifier, ['@ped'] = data.model })
        TriggerClientEvent('chat:addMessage', src, { args = { '^2[Success]', 'Ped Mored Nazar Add Shod!' } })
        -- end
    end
end)

RegisterNetEvent('S-playerped:DeletePlayerPed', function(data)
    local src = source
    local xPlayer = Framework.GetPlayerFromId(src)
    if xPlayer.permission_level >= 17 then
        MySQL.Async.execute(removeTable, { ['@identifier'] = data.identifier, ['@id'] = data.id })
        TriggerClientEvent('chat:addMessage', source, { args = { '^2[Success]', 'Ped Mored Nazar Delete Shod!' } })
    end
end)

RegisterNetEvent('S-playerped:SetDefaultPed', function(data)
    local src = source
    local identifier = GetPlayerId(src)

    if identifier then
        MySQL.Async.execute(cleardefaultTable, { ['@identifier'] = identifier }, function()
            MySQL.Async.execute(updateTable, { ['@identifier'] = identifier, ['@id'] = data.id })
            TriggerClientEvent('S-playerped:SetPlayerPed', src, data.ped)
        end)
    end
end)
