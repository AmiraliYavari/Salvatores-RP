local cooldown = false

Citizen.CreateThread(function()
    Wait(5000)
    waitForLoad()
    while true do
        Wait(100)
        if not cooldown then
            local playerData = ESX.GetPlayerData()
            if not ESX.militaryJobs2[playerData.job.name] then
                local coords = GetEntityCoords(PlayerPedId())
                for _, v in ipairs(ConfigSensor.locations) do
                    if #(coords - v.xyz) < v.w then
                        cooldown = true
                        TriggerServerEvent('sensor:slarm', ESX.Game.GetPlayersToSend(10))
                        SetTimeout(ConfigSensor.soundtime, function()
                            cooldown = false
                        end)
                        break
                    end
                end
            end
        end
    end
end)

RegisterNetEvent('sensor:sync')
AddEventHandler('sensor:sync', function(src)
    if not ESX.Game.PlayerExist(src) then return end
    local targetCoords = GetEntityCoords(GetPlayerPed(GetPlayerFromServerId(src)))
    local coords = GetEntityCoords(PlayerPedId())
    if #(coords - targetCoords) < ConfigSensor.sounddistance then
        TriggerEvent('InteractSound_CL:PlayOnOne', 'devicealarm', 0.05)
    end
end)