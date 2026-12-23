Citizen.CreateThread(function()
    waitForLoad()
    for k, v in pairs(configDuty.Zones) do
        ESX.RegisterPoint(vector3(v.Pos.x, v.Pos.y, v.Pos.z), 10, 1, 'e', {
            type = 2,
            size = 0.4,
            color = { 255, 0, 0, 255 },
            up = false,
            rotate = false,
            camera = true,
        },
        {
            type = 3,
            text = 'Dokme ~INPUT_CONTEXT~ Jahat On/Off Duty',
        },
        {
            Enter = function()
                local targetjob = configDuty.Zones[k].job
                if targetjob and targetjob[ESX.GetPlayerData().job.name:gsub("off", "")] then
                    if not spam then
                        spam = true
                        SetTimeout(15000, function()
                            spam = false
                        end)
                        TriggerServerEvent('duty:toggle')
                        Wait(1000)
                        if string.find(ESX.GetPlayerData().job.name, 'off') then
                            ExecuteCommand('f Man off duty shodam')
                        else
                            ExecuteCommand('f Man on duty shodam')
                        end
                    end
                else
                    ESX.ShowNotification('Shoma Nemitavanid Az In Location Estefade Konid', 'error')
                    Wait(1000)
                end
            end,
            In = nil,
            Out = nil
        })
    end
end)
