local Keys = {
    ["F1"] = 288,
    ["F2"] = 289,
    ["F3"] = 170,
    ["F5"] = 166,
    ["R"] = 45,
    ["LEFTSHIFT"] = 21,
    ["X"] = 73,
    ["M"] = 244,
    [","] = 82,
    ["SPACE"] = 22,
    ["PAGEUP"] = 10,
}

ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
    ESX.SetPlayerData('inCS', false)
end)

local thread = false
local communityServiceFinished, isSentenced, actionsRemaining, disable_actions, vassour_net = false, false, 0, false, nil
local availableActions = {}
local reason = ''

function dpemote(state)
    TriggerEvent("dpemote:enable", state)
end

AddEventHandler('s_loading:Loaded', function()
    TriggerServerEvent('s_comserv:checkIfSentenced')
end)

RegisterNetEvent("s_comserv:inCommunityService", function(Actions, _)
    TriggerEvent('handappstate', false)
    dpemote(false)
    local playerPed = PlayerPedId()
    if _ then
        reason = _
    end
    actionsRemaining = Actions
    FillActionTable()
    ApplyPrisonerSkin()
    ESX.Game.Teleport(playerPed, Config.ServiceLocation)
    communityServiceFinished = false
    if not isSentenced then
        isSentenced = true
        Citizen.CreateThread(function()
            while actionsRemaining > 0 and not communityServiceFinished do
                local ped = PlayerPedId()
                if IsPedInAnyVehicle(ped, false) then
                    ClearPedTasksImmediately(ped)
                end
                dpemote(false)
                if #(GetEntityCoords(ped) - vec(Config.ServiceLocation.x, Config.ServiceLocation.y, Config.ServiceLocation.z)) > Config.DistanceExtension then
                    ESX.Game.Teleport(ped, Config.ServiceLocation)
                end
                local health = GetEntityHealth(ped)
                if health < 160 then
                    Wait(3000)
                    TriggerEvent('medic:revive', true, false, true, true)
                end
                Citizen.Wait(1000)
            end
        end)
    end
    StartJail()
    ESX.SetPlayerData('inCS', true)
    exports['essentialmode']:disablecontrol("f2", true)
end)

function FillActionTable(last_action)
    if #availableActions < 1 then
        while #availableActions < #Config.ServiceLocations // 2 do
            local service_does_not_exist = true
            local random_selection = Config.ServiceLocations[math.random(1, #Config.ServiceLocations)]

            for i = 1, #availableActions do
                if random_selection.coords.x == availableActions[i].coords.x and random_selection.coords.y == availableActions[i].coords.y and random_selection.coords.z == availableActions[i].coords.z then
                    service_does_not_exist = false
                end
            end

            if last_action ~= nil and random_selection.coords.x == last_action.coords.x and random_selection.coords.y == last_action.coords.y and random_selection.coords.z == last_action.coords.z then
                service_does_not_exist = false
            end
            if service_does_not_exist then
                table.insert(availableActions, random_selection)
            end
        end
    end
end

RegisterNetEvent('s_comserv:finishCommunityService', function()
    Wait(1000)
    ESX.TriggerServerCallback('s_comserv:IsCommunityService', function(iCan)
        if iCan then
            TriggerEvent('chatMessage', "[SYSTEM]", { 255, 0, 0 }, " ^0Shoma Azad Shodid")
            TriggerEvent('handappstate', true)
            dpemote(true)
            communityServiceFinished = true
            isSentenced = false
            ESX.SetPlayerData('inCS', false)
            actionsRemaining = 0
            ESX.Game.Teleport(PlayerPedId(), Config.ReleaseLocation)
            ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
                TriggerEvent('skinchanger:loadSkin', skin)
            end)
            Citizen.Wait(1000)
            exports['essentialmode']:disablecontrol("f2", false)
            SetTimeout(10000, function()
                dpemote(true)
                exports['essentialmode']:disablecontrol("f2", false)
                exports['essentialmode']:disableallControl(false)
            end)
        end
    end)
end)

function StartJail()
    if not thread then
        thread = true
        Citizen.CreateThread(function()
            while true do
                :: start_over ::
                Citizen.Wait(1)
                if actionsRemaining > 0 and isSentenced then
                    DrawMarker(1, Config.ServiceLocation.x, Config.ServiceLocation.y, Config.ServiceLocation.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, Config.DistanceExtension * 2, Config.DistanceExtension * 2, 50.0, 255, 0, 0, 100, false, true, 2, false, false, false, false)
                    draw2dText('Shoma Bayad ~b~' .. ESX.Math.Round(actionsRemaining) .. '~s~ Kar Digar Baraye ~g~Azadi~s~ Anjam Dahid', { 0.18, 0.80 })
                    draw2dText('~g~Reason~w~ : ' .. reason, { 0.18, 0.84 })
                    DrawAvailableActions()
                    DisableViolentActions()
                    DisableFirstPersonCamThisFrame()
                    local pCoords = GetEntityCoords(PlayerPedId())
                    for i = 1, #availableActions do
                        local data = availableActions[i]
                        local distance = GetDistanceBetweenCoords(pCoords, data.coords, true)
                        if distance < 1.5 then
                            DisplayHelpText('Dokme ~INPUT_CONTEXT~ Baraye Shoro')
                            if IsControlJustReleased(1, 38) and not disable_actions then
                                local suka = true
                                disable_actions = true
                                CreateThread(function()
                                    while suka do
                                        DisableAllControlActions(0)
                                        Wait(0)
                                    end
                                end)
                                RemoveAction(data)
                                FillActionTable(data)
                                if (data.type == "cleaning") then
                                    local cSCoords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(PlayerId()), 0.0, 0.0, -5.0)
                                    local vassouspawn = ESX.Game.SpawnObject(GetHashKey("prop_tool_broom"), vector3(cSCoords.x, cSCoords.y, cSCoords.z), function(vassouspawn)
                                        local netid = ObjToNet(vassouspawn)
                                        ESX.Streaming.RequestAnimDict("amb@world_human_janitor@male@idle_a", function()
                                            TaskPlayAnim(PlayerPedId(), "amb@world_human_janitor@male@idle_a", "idle_a", 8.0, -8.0, -1, 1, 0, false, false, false)
                                            AttachEntityToEntity(vassouspawn, GetPlayerPed(PlayerId()), GetPedBoneIndex(GetPlayerPed(PlayerId()), 28422), -0.005, 0.0, 0.0, 360.0, 360.0, 0.0, 1, 1, 0, 1, 0, 1)
                                            vassour_net = netid
                                        end)
                                        local success = lib.progressCircle({
                                            duration = 40000,
                                            label = 'Anjam Comserv',
                                            position = 'bottom',
                                            useWhileDead = false,
                                            canCancel = false,
                                            disable = {
                                                move = true,
                                                car = true,
                                                combat = true
                                            }
                                        })
                                        print('g ', success)
                                        if success then
                                            DetachEntity(NetToObj(vassour_net), 1, 1)
                                            DeleteEntity(NetToObj(vassour_net))
                                            vassour_net = nil
                                            ClearPedTasks(PlayerPedId())
                                            SetEntityHeading(PlayerPedId(), math.random(0, 360))
                                            actionsRemaining = actionsRemaining - 1
                                            TriggerServerEvent('s_comserv:completeService')
                                        end
                                    end)
                                end
                                if (data.type == "gardening") then
                                    if ESX.progressCircle(35000, false, true, { scenario = "world_human_gardener_plant", playEnter = true }) then
                                        print('g tesd')
                                        ClearPedTasks(PlayerPedId())
                                        SetEntityHeading(PlayerPedId(), math.random(0, 360))
                                        actionsRemaining = actionsRemaining - 1
                                        TriggerServerEvent('s_comserv:completeService')
                                    end
                                end
                                suka = false
                                disable_actions = false
                                goto start_over
                            end
                        end
                    end
                elseif isSentenced then
                    isSentenced = false
                    thread = false
                    break
                else
                    Citizen.Wait(1000)
                    thread = false
                    break
                end
            end
        end)
    end
end

function RemoveAction(action)
    local action_pos = -1

    for i = 1, #availableActions do
        if action.coords.x == availableActions[i].coords.x and action.coords.y == availableActions[i].coords.y and action.coords.z == availableActions[i].coords.z then
            action_pos = i
        end
    end

    if action_pos ~= -1 then
        table.remove(availableActions, action_pos)
    else
        print("User tried to remove an unavailable action")
    end
end

function DisplayHelpText(str)
    SetTextComponentFormat("STRING")
    AddTextComponentString(str)
    DisplayHelpTextFromStringLabel(0, 0, 1, -1)
end

function DrawAvailableActions()
    for i = 1, #availableActions do
        DrawMarker(21, availableActions[i].coords, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.5, 0.5, 0.5, 50, 50, 204, 100, false, true, 2, true, false, false, false)
    end
end

function DisableViolentActions()
    local playerPed = PlayerPedId()
    DisableControlAction(0, Keys['F1'], true)
    DisableControlAction(0, Keys['F2'], true)
    DisableControlAction(0, Keys['F3'], true)
    DisableControlAction(0, Keys['F5'], true)
    DisableControlAction(0, Keys['PAGEUP'], true)
    DisableControlAction(0, Keys['R'], true)
    DisableControlAction(0, Keys['M'], true)
    DisableControlAction(0, Keys[','], true)
    DisableControlAction(0, Keys['X'], true)
    DisableControlAction(2, 37, true)
    DisableControlAction(0, 36, true)
    DisablePlayerFiring(playerPed, true)
    DisableControlAction(0, 106, true)
    DisableControlAction(0, 140, true)
    DisableControlAction(0, 141, true)
    DisableControlAction(0, 142, true)
    DisableControlAction(0, Keys['LEFTSHIFT'], true)
    DisableControlAction(0, Keys['SPACE'], true)
    if IsDisabledControlJustPressed(2, 37) then
        SetCurrentPedWeapon(playerPed, GetHashKey("WEAPON_UNARMED"), true)
    end
    if IsDisabledControlJustPressed(0, 106) then
        SetCurrentPedWeapon(playerPed, GetHashKey("WEAPON_UNARMED"), true)
    end
    ResetPedMovementClipset(playerPed, 0)
    exports['essentialmode']:disablecontrol("f2", true)
    exports['essentialmode']:disableallControl(true)
end

function ApplyPrisonerSkin()
    local playerPed = PlayerPedId()
    if DoesEntityExist(playerPed) then
        Citizen.CreateThread(function()
            TriggerEvent('skinchanger:getSkin', function(skin)
                if skin.sex == 0 then
                    TriggerEvent('skinchanger:loadClothes', skin, Config.Uniforms['prison_wear'].male)
                else
                    TriggerEvent('skinchanger:loadClothes', skin, Config.Uniforms['prison_wear'].female)
                end
            end)
            SetPedArmour(playerPed, 0)
            ClearPedBloodDamage(playerPed)
            ResetPedVisibleDamage(playerPed)
            ClearPedLastWeaponDamage(playerPed)
            ResetPedMovementClipset(playerPed, 0)
        end)
    end
end

function draw2dText(text, pos)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextScale(0.45, 0.45)
    SetTextColour(255, 255, 255, 255)
    SetTextDropShadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(table.unpack(pos))
end

RegisterNetEvent('s_comserv:openOffenseMenu', function(identifier)
    print(identifier)
    local options = {
        { label = 'New', args = 'new' }
    }
    lib.registerMenu({
        id = 'comserv_1',
        title = identifier,
        options = options,
    }, function(selected, scrollIndex, args)
        if type(args) == 'string' and args == 'new' then
            local input = lib.inputDialog('Tedad Va Reason Ra Vared Konid', {
                { type = 'input',    label = 'Reason' },
                { type = 'number',   label = 'Amount',      min = 1,        icon = 'hashtag', required = true },
                { type = 'checkbox', label = 'Send Notify', checked = false }
            })
            if input and input[1] and input[2] then
                local reason = input[1]
                local count = tonumber(input[2])
                local notify = input[3] == true
                if count > 0 then
                    TriggerServerEvent('s_comserv:RegisterOffense', identifier, reason, count, notify)
                end
            end
        end
    end)
    lib.showMenu('comserv_1')
end)
