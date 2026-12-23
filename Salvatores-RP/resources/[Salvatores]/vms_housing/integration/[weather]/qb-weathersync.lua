-- QB-Weathersync Integration for VMS Housing
-- This script provides weather synchronization compatibility for qb-weathersync and qbx_weathersync

if Config.Weather ~= 'qb-weathersync' and Config.Weather ~= 'qbx_weathersync' then
    return
end

function ToggleWeather(toggle, isIPL)
    if toggle then
        -- When the player enters the house
        
        -- Disable weather sync for the player
        TriggerEvent('qb-weathersync:client:DisableSync')
        
        if not isIPL then
            -- For shell houses, set nice weather and time
            Citizen.Wait(100)
            NetworkOverrideClockTime(23, 30, 0)
            ClearOverrideWeather()
            ClearWeatherTypePersist()
            SetWeatherTypePersist('EXTRASUNNY')
            SetWeatherTypeNow('EXTRASUNNY')
            SetWeatherTypeNowPersist('EXTRASUNNY')
        end
    else
        -- When the player leaves the house
        -- Re-enable weather sync
        TriggerEvent('qb-weathersync:client:EnableSync')
        -- Don't set artificial lights here as it's handled by the exit function
    end
end

-- Optional: Export function for other resources to check if weather is paused
exports('IsWeatherPaused', function()
    -- This would need to be tracked locally if needed
    return false
end)