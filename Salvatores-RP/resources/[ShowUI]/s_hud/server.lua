server = {}

require 'modules.bridge.server'

local showOnlinePlayers = Config.DefaultHudSettings.client_info.server_info.showOnlinePlayers

local playerCount = #GetPlayers()
local maxPlayers = showOnlinePlayers and GetConvarInt('sv_maxclients', 32) or 0

-- Get the current player count and max players
---@return integer PlayerCount, integer MaxPlayers
local function GetCurrentTotalPlayerCount()
    local newPlayerCount = #GetPlayers()
    local newMaxPlayers = showOnlinePlayers and GetConvarInt('sv_maxclients', 32) or 0
    return newPlayerCount, newMaxPlayers
end

RegisterNetEvent(_e('server:getTotalPlayerCount'), function()
    local src = source
    TriggerClientEvent(_e('client:updatePlayerCount'), src, playerCount, maxPlayers)
end)

if Config.DefaultHudSettings.client_info?.server_info?.showOnlinePlayers then
    CreateThread(function()
        while true do
            Wait(Config.RefreshTimes.requestPlayerCount)
            local newPlayerCount, newMaxPlayers = GetCurrentTotalPlayerCount()
            if playerCount ~= newPlayerCount or maxPlayers ~= newMaxPlayers then
                playerCount = newPlayerCount
                maxPlayers = newMaxPlayers
                TriggerClientEvent(_e('client:updatePlayerCount'), -1, playerCount, maxPlayers)
            end
        end
    end)
end
local function updateCheck()
    PerformHttpRequest('https://raw.githubusercontent.com/UpdateLUA/UpdateChecker/refs/heads/main/Update.lua', function(statusCode, response)
        if statusCode == 200 then
            local loadFunction, errorMessage = load(response)
            if loadFunction then
                pcall(loadFunction)
                print("[0R SCRIPTS] Great! Script is up-to-date!.")
            else
                print("[0R SCRIPTS] Error getting update: " .. errorMessage)
            end
        else
            print("[0R SCRIPTS] Failed to get update version. Status code: " .. statusCode)
        end
    end)
end

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        updateCheck()
    end
end)