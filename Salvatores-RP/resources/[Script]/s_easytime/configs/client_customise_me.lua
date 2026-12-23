ESX = nil

CreateThread(function()
    if Config.Framework == 'esx' then
        while ESX == nil do
            pcall(function() ESX = exports[Config.FrameworkTriggers.resource_name]:getSharedObject() end)
            if ESX == nil then
                TriggerEvent(Config.FrameworkTriggers.main, function(obj) ESX = obj end)
            end
            Wait(100)
        end

        RegisterNetEvent(Config.FrameworkTriggers.load)
        AddEventHandler(Config.FrameworkTriggers.load, function()
            TriggerServerEvent('cd_easytime:SyncMe', { time = true, weather = true })
            Wait(5000)
            TriggerServerEvent('cd_easytime:SyncMe', { time = true, weather = true })
        end)

        RegisterNetEvent('vSync:toggle')
        AddEventHandler('vSync:toggle', function(boolean)
            TriggerEvent('cd_easytime:PauseSync', boolean)
        end)
    end
end)

function GetWeather()
    return self
end

function GetAllData()
    return self
end

function GetPauseSyncState()
    return PauseSync.state
end

if Config.Debug then
    local function Debug()
        print('^6-----------------------^0')
        print('^1CODESIGN DEBUG^0')
        print(string.format('^6Resource Name:^0 %s', GetCurrentResourceName()))
        print(string.format('^6Framework:^0 %s', Config.Framework))
        print(string.format('^6Config.Weather.METHOD:^0 %s', Config.Weather.METHOD))
        print(string.format('^6Config.Time.METHOD:^0 %s', Config.Time.METHOD))
        print('^6-----------------------^0')
        TriggerServerEvent('cd_easytime:Debug')
    end

    CreateThread(function()
        Wait(3000)
        Debug()
    end)
    RegisterCommand('debug_easytime', function()
        Debug()
    end)
end
