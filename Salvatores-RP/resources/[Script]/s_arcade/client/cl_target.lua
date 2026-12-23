CreateThread(function()
    for i, game in ipairs(Config.games) do
        for _, objName in ipairs(game.object) do
            exports.ox_target:addModel(objName, {
                {
                    name = 'arcade_play_' .. i,
                    label = game.label,
                    icon = 'fa-solid fa-gamepad',
                    distance = 1.0,
                    onSelect = function(data)
                        if ESX.DoesHaveItem(Config.TokenItem, 1) then
                            TriggerServerEvent('esx_customItems:remove', Config.TokenItem)
                            SendNUIMessage({
                                type = "on",
                                game = game.args,
                                gpu = "ETX2080",
                                cpu = "U9_9900"
                            })
                            SetNuiFocus(true, true)
                        else
                            ESX.ShowNotification('Shoma Token Game Nadarid!')
                        end
                    end
                }
            })
        end
    end
end)

RegisterNUICallback('exit', function()
    SendNUIMessage({
        type = "off",
        game = "",
    })
    SetNuiFocus(false, false)
end)


AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        for i, game in ipairs(Config.games) do
            for _, objName in ipairs(game.object) do
                exports.ox_target:removeModel(objName, { 'arcade_play_' .. i })
            end
        end
    end
end)
