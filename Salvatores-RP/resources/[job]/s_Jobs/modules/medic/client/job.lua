local isBusy = false
local function revive()
    ESX.selectPlayerMenu(function(src)
        if ESX.GetPlayerState(src, 'reviving') then
            ESX.ShowNotification('Fard Mored Nazar Dar Hale Revive Ast')
        elseif not isBusy then
            isBusy = true
            if ESX.DoesHaveItem('medikit', 1) then
                ESX.TriggerServerCallback("esx:checkemsstatus", function(IsDead, isDead2)
                    if IsDead and not isDead2 then
                        -- local chance = math.random(1, 100)
                        ESX.UI.Menu.CloseAll()
                        local ped = PlayerPedId()
                        TriggerServerEvent('s_jobs:removeItem', 'medikit', 1, false)
                        exports['essentialmode']:disablecontrol('x', true)
                        CreateThread(function()
                            while isBusy do
                                Wait(0)
                                disableAction()
                            end
                        end)
                        TriggerServerEvent('medic:job:syncAnim', PedToNet(ped), src)
                        ESX.Streaming.RequestAnimDict(Shared.ambulance.config.anim.revive.sender.dict1)
                        ESX.Streaming.RequestAnimDict(Shared.ambulance.config.anim.revive.sender.dict2, function()
                            Wait(500)
                            TaskPlayAnim(ped, Shared.ambulance.config.anim.revive.sender.dict1, Shared.ambulance.config.anim.revive.sender.anim1, 8.0, 8.0, -1, 0, 0, false, false, false)
                            Wait(15800)
                            print('s')
                            TaskPlayAnim(ped, Shared.ambulance.config.anim.revive.sender.dict2, Shared.ambulance.config.anim.revive.sender.anim2, 8.0, 8.0, -1, 1, 0, false, false, false)
                            Wait(5000)
                            TaskPlayAnim(ped, Shared.ambulance.config.anim.revive.sender.dict2, Shared.ambulance.config.anim.revive.sender.anim3, 8.0, 8.0, -1, 0, 0, false, false, false)
                            Wait(28600)
                            ClearPedTasks(ped)
                            exports['essentialmode']:disablecontrol('x')
                            TriggerServerEvent('medic:revive', src)
                            isBusy = false
                        end)
                    else
                        ESX.ShowNotification('Farde Mored Nazar Niazi Be Revive Nadarad')
                        isBusy = false
                    end
                end, src)
            else
                ESX.ShowNotification('Shoma Medikit Nadarad')
                isBusy = false
            end
        end
    end)
end

RegisterNetEvent('medic:syncAnim')
AddEventHandler('medic:syncAnim', function(senderid)
    local sender = NetworkGetEntityFromNetworkId(senderid)
    if DoesEntityExist(sender) then
        local ped          = PlayerPedId()
        ESX.SetPlayerState('reviving', true)
        TriggerEvent("dpclothingAbuse", true)
        ESX.Streaming.RequestAnimDict(Shared.ambulance.config.anim.revive.reciver.dict1)
        ESX.Streaming.RequestAnimDict(Shared.ambulance.config.anim.revive.reciver.dict2, function()
            medicPauseAnim = true
            ClearPedTasks(ped)
            Wait(1000)
            AttachEntityToEntity(ped, sender, 28422, -0.1, 1.15, 0.0, 0.0, 0.0, 75.0, false, false, false, true, 2, true)
            TaskPlayAnim(ped, Shared.ambulance.config.anim.revive.reciver.dict1, Shared.ambulance.config.anim.revive.reciver.anim1, 8.0, 8.0, -1, 0, 0, false, false, false)
            Wait(800)
            DetachEntity(ped, true, false)
            Wait(15000)
            TaskPlayAnim(ped, Shared.ambulance.config.anim.revive.reciver.dict2, Shared.ambulance.config.anim.revive.reciver.anim2, 8.0, 8.0, -1, 1, 0, false, false, false)
            Wait(5000)
            TaskPlayAnim(ped, Shared.ambulance.config.anim.revive.reciver.dict2, Shared.ambulance.config.anim.revive.reciver.anim3, 8.0, 8.0, -1, 0, 0, false, false, false)
            Wait(28600)
            ClearPedTasks(ped)
            ESX.SetPlayerState('reviving', nil)
            TriggerEvent("dpclothingAbuse", false)
            medicPauseAnim = false
        end)
    end
end)

local function heal(type)
    -- local can = false
    -- for k, v in pairs(Shared.ambulance.healLocation) do
    --     if #(GetEntityCoords(PlayerPedId()) - v.coords) <= v.radius then
    --         can = true
    --     end
    -- end
    -- if can then
    if ESX.DoesHaveItem('bandage', 1) then
        ESX.selectPlayerMenu(function(src)
            ESX.TriggerServerCallback("esx:checkInjure", function(IsDead)
                if not IsDead ~= false and not IsDead ~= 'done' then
                    local player = GetPlayerFromServerId(src)
                    local closestPlayerPed = GetPlayerPed(player)
                    local health = GetEntityHealth(closestPlayerPed)
                    if health > 0 then
                        local playerPed = PlayerPedId()
                        IsBusy = true
                        ESX.ShowNotification('Dar hale bandage kardan...')
                        TaskStartScenarioInPlace(playerPed, 'CODE_HUMAN_MEDIC_TEND_TO_DEAD', 0, true)
                        local canHeal = true
                        local check = true
                        Citizen.SetTimeout(10000, function()
                            check = false
                        end)
                        while check do
                            local coords1 = GetEntityCoords(PlayerPedId())
                            if not DoesEntityExist(closestPlayerPed) then return end
                            local coords2 = GetEntityCoords(closestPlayerPed)
                            if #(coords1 - coords2) > 2 then
                                canHeal = false
                                ClearPedTasks(PlayerPedId())
                                check = false
                                break
                            end
                            Wait(1)
                        end
                        ClearPedTasks(playerPed)
                        if canHeal then
                            TriggerServerEvent('s_jobs:removeItem', 'bandage', 1, false)
                            if type == 'big' then
                                TriggerServerEvent('medic:heal', src, 'big')
                            else
                                TriggerServerEvent('medic:heal', src, 'small')
                            end
                        end
                        IsBusy = false
                    else
                        ESX.ShowNotification('Vaziat Jesmani Fard Salem Ast')
                    end
                else
                    ESX.ShowNotification('Shoma Nemitvanid in Fard Ra Heal Konid')
                end
            end, src)
        end)
    else
        ESX.ShowNotification('Shoma Bandage Nadarid')
    end
    -- else
    --     ESX.ShowNotification('Baraye Esteafe Az Bandage Bayad Dar Nazdiki Bimarestan Bashid', 'error')
    -- end
end

local menu2 = {
    { label = 'Revive', cb = revive },
    {
        label = 'Heal Small',
        cb = function()
            heal('small')
        end
    },
    {
        label = 'Heal Big',
        cb = function()
            heal('big')
        end
    },
    {
        label = 'Jerahat',
        cb = function()
            ExecuteCommand("jerahat")
        end
    },
}

function openMedicEMS()
    local elements = {}
    for k, v in pairs(menu2) do
        table.insert(elements, { label = type(v.label) == 'string' and v.label or v.label(), k = k })
    end
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'f62', {
        title    = 'Menu Job',
        align    = 'top-left',
        elements = elements
    }, function(data, menu)
        if not isBusy then
            menu.close()
            menu2[data.current.k].cb()
        end
    end, function(data, menu)
        menu.close()
    end)
end