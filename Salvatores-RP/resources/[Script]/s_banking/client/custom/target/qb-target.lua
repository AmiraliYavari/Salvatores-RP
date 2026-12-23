if Config.UseTarget ~= 'qb-target' then
    return
end

CreateThread(function()
    Wait(100)
    for k, bank in ipairs(Config.Bank) do
        exports['qb-target']:AddBoxZone(k .. '_bank', vec3(bank.x, bank.y, bank.z), 1.5, 1.5, {
            name = k .. '_bank',
            heading = 90.0,
            debugPoly = Config.ZoneDebug,
        }, {
            options = {
                {
                    type = 'server',
                    icon = 'fa-solid fa-building-columns',
                    label = 'Bank',
                    canInteract = function(entity, distance, data)
                        return true
                    end,
                    action = function(entity)
                        AuthType = false
                        openUI()
                        isAtm = false
                        TriggerServerEvent('banking:server:balance', nil, AuthType)
                    end,
                },
                {
                    type = 'server',
                    icon = 'fa-solid fa-building-columns',
                    label = 'Society Bank',
                    action = function(entity)
                        if Config.EnableSociety then
                            local authType = IsAuthBoss()
                            if authType then
                                AuthType = authType
                                openUI(false, nil, true)
                                isAtm = false
                                TriggerServerEvent('banking:server:balance', nil, authType)
                            else
                                SendTextMessage(_U('BANKING_NOTIFICATION_NO_SOCIETY'), 'error')
                            end
                        else
                            SendTextMessage(_U('BANKING_NOTIFICATION_NO_SOCIETY'), 'error')
                        end
                    end,
                },
            },
            distance = 1.5
        })
    end

    if Config.Metadata then
        for k, card in ipairs(Config.CreateCard) do
            exports['qb-target']:AddBoxZone(k .. '_meta_bank', card.coords, 1.5, 1.5, {
                name = k .. '_meta_bank',
                heading = 90.0,
                debugPoly = Config.ZoneDebug,
            }, {
                options = {
                    {
                        type = 'client',
                        icon = 'fa-solid fa-credit-card',
                        label = 'Create Card',
                        canInteract = function(entity, distance, data)
                            return true
                        end,
                        action = function(entity)
                            SendNUIMessage({ type = 'createPin' })
                            SetNuiFocus(true, true)
                        end,
                    },
                },
                distance = 1.5
            })
        end
    end

    if not Config.Metadata then
        for _, v in pairs(Config.ATMModels) do
            exports['qb-target']:AddTargetModel(v, {
                options = {
                    {
                        icon = 'fa-solid fa-money-bills',
                        label = 'ATM',
                        action = function()
                            TriggerEvent('banking:client:OpenAtm')
                        end
                    },
                },
                distance = 1.5
            })
        end
    end
end)
