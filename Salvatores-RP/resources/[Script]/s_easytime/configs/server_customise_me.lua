ESX = nil

pcall(function() ESX = exports[Config.FrameworkTriggers.resource_name]:getSharedObject() end)
if ESX == nil then
    TriggerEvent(Config.FrameworkTriggers.main, function(obj) ESX = obj end)
end

function PermissionsCheck(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= 16 then
        return true
    end
    return false
end

RegisterCommand('time', function(source)
    local source = source
    if PermissionsCheck(source) then
        TriggerClientEvent('cd_easytime:OpenUI', source, self)
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Time:' .. self.hours .. ':' .. self.mins .. ' Weather:' .. self.weather } })
    else
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
    end
end, false)

RegisterServerEvent('cd_easytime:OpenUI', function(_source)
    local source = source
    if _source then source = _source end
    if PermissionsCheck(source) then
        TriggerClientEvent('cd_easytime:OpenUI', source, self)
    else
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
    end
end)

function GetWeather()
    return self
end

function GetAllData()
    return self
end

function GetRealData()
    local data

    if Config.Weather.METHOD == 'real' then
        data = GetRealWorldData(Config.Weather.RealWeather.city)
    elseif Config.Time.METHOD == 'real' then
        data = GetRealWorldData(Config.Time.RealTime.city)
    else
        return nil
    end

    return {
        hours = data.hours,
        mins = data.mins,
        gta_weather = data.weather,
        real_weather = data.info.weather,
        real_weather_description = data.info.weather_description,
        country = data.info.country,
        city = data.info.city
    }
end

if Config.Debug then
    RegisterServerEvent('cd_easytime:Debug')
    AddEventHandler('cd_easytime:Debug', function()
        local source = source
        print('^6-----------------------^0')
        print('^1CODESIGN DEBUG^0')
        print(string.format('^6Source:^0 %s', source))
        print(string.format('^6Resource Name:^0 %s', GetCurrentResourceName()))
        print(string.format('^6Version:^0 %s', GetResourceMetadata(GetCurrentResourceName(), 'version', 0)))
        print(string.format('^6Config.Weather.METHOD:^0 %s', Config.Weather.METHOD))
        print(string.format('^6Config.Time.METHOD:^0 %s', Config.Time.METHOD))
        print(string.format('^6Has Permission:^0 %s', PermissionsCheck(source)))
        print('^6-----------------------^0')
    end)

    RegisterCommand('debug_easytime_table', function(source)
        if GetResourceState('cd_devtools') == 'started' then
            TriggerClientEvent('table', source, self)
        else
            print('^1Error: cd_devtools_not_started.^0')
        end
    end)
end
