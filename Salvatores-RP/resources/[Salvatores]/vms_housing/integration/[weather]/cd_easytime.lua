if Config.Weather ~= 's_easytime' then
    return
end

-- function ToggleWeather(toggle, isIPL)
--     if toggle then
--         -- When the player enters the house
        
--         if isIPL then
--             TriggerEvent('s_easytime:PauseSync', true)
--         else
--             TriggerEvent('s_easytime:PauseSync', true, 23)
--             Citizen.Wait(100)
--             NetworkOverrideClockTime(23, 30, 0)
--             ClearOverrideWeather()
--             ClearWeatherTypePersist()
--             SetWeatherTypePersist('EXTRASUNNY')
--             SetWeatherTypeNow('EXTRASUNNY')
--             SetWeatherTypeNowPersist('EXTRASUNNY')
--         end
--     else
--         -- When the player leaves the house
--         TriggerEvent('s_easytime:PauseSync', false)
--         SetArtificialLightsState(false)
--     end
-- end