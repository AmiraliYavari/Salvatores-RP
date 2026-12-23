ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local ServerTime = os.time()

local function UpdateServerTime()
    ServerTime = os.time()
end

ESX.RegisterServerCallback('s_utils:getOSTime', function(source, cb)
    UpdateServerTime()
    cb(ServerTime)
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(30000)
        UpdateServerTime()
        TriggerClientEvent('reloadrich', -1, ServerTime)
    end
end)