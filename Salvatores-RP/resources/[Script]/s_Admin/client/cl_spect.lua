InSpectatorMode    = false
TargetSpectate     = nil
spec               = {}
sp                 = 0
local LastPosition = nil
local changed = false

RegisterCommand('spect', function(source, args, user)
    ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(perm)
        if perm >= 1 then
            ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
                if isAduty then
                    if args[1] then
                        if tonumber(args[1]) then
                            local target = tonumber(args[1])
                            TriggerServerEvent("s_Admin:Spect:Check", target)
                        else
                            TriggerEvent('chatMessage', "[SYSTEM]", { 255, 0, 0 },
                                "^0Shoma Dar Ghesmat ID Faghat Mitavanid Adad Vared Konid")
                        end
                    else
                        TriggerEvent('chatMessage', "[SYSTEM]", { 255, 0, 0 },
                            "^0Shoma Dar Ghesmat ID Chizi Vared Nakardid")
                    end
                else
                    TriggerEvent('chat:addMessage',
                        { args = { '^1[SYSTEM]', ' ^0Shoma Nemitavanid Dar Halate ^1Off-Duty ^0Az Command Admini Estefade Konid!' } })
                end
            end)
        end
    end)
end, false)

-- AddEventHandler("onKeyDown", function(key)
--     if key == "x" and InSpectatorMode then
--         resetNormalCamera()
--     end
-- end)

-- ================ Function ================ --

function spectate(serverid)
    if GetPlayerServerId(PlayerId()) == serverid then
        return
    end
    local p = promise.new()
    ESX.TriggerServerCallback('s_Admin:Spect:GetWorld', function(w)
        if w then
            if not InSpectatorMode then
                LastPosition = GetEntityCoords(GetPlayerPed(-1))
                TriggerServerEvent('s_Admin:Tag', false)
                Wait(250)
            else
                NetworkSetInSpectatorMode(false, 0)
                TargetSpectate = nil
                local playerPed = GetPlayerPed(-1)
                DetachEntity(playerPed, true, true)
                SetEntityCompletelyDisableCollision(playerPed, true, true)
            end
            if w ~= 0 then
                TriggerServerEvent('s_Admin:Spect:cw', w)
                changed = true
                Wait(300)
            end
            SetPlayerInvincible(PlayerId(), true)
            ESX.TriggerServerCallback('s_Admin:Spect:TargetPosition', function(coords)
                SetEntityVisible(PlayerPedId(), false)
                local crds = vector3(coords.x, coords.y, coords.z - 10)
                SetEntityCoords(GetPlayerPed(-1), crds)
                local Timer = GetGameTimer()
                while not ESX.Game.PlayerExist(serverid) or (GetGameTimer() - Timer > 10000) do
                    Wait(1)
                end
                if not ESX.Game.PlayerExist(serverid) then return end
                local pl    = GetPlayerFromServerId(serverid)
                local pl2   = GetPlayerPed(pl)

                local Timer = GetGameTimer()
                while not DoesEntityExist(pl2) or (GetGameTimer() - Timer > 5000) do
                    Wait(0)
                    pl2 = GetPlayerPed(pl)
                end
                if DoesEntityExist(pl2) then
                    NetworkSetInSpectatorMode(true, pl2)
                    InSpectatorMode = true
                    TargetSpectate = serverid
                else
                    resetNormalCamera()
                    SetPlayerInvincible(PlayerId(), false)
                end
            end, serverid)
            p:resolve(true)
        else
            p:resolve(false)
        end
    end, serverid)
    return Citizen.Await(p)
end

function resetNormalCamera()
    local playerPed = GetPlayerPed(-1)
    InSpectatorMode = false
    spec[lastspec]  = false
    TargetSpectate  = nil
    lastspec        = 0
    sp              = 0
    NetworkSetInSpectatorMode(false, 0)
    DetachEntity(playerPed, true, true)
    SetEntityCoords(playerPed, LastPosition)
    if not invisibility then
        SetEntityVisible(playerPed, true)
        SetTimeout(500, function()
            TriggerServerEvent('s_Admin:Tag', true)
        end)
    end
    SetEntityCompletelyDisableCollision(playerPed, true, true)
    if changed then
        changed = false
        TriggerServerEvent('s_Admin:Spect:cw', 0)
        Wait(300)
    end
end

Citizen.CreateThread(function()
    while true do
        Wait(0)
        if InSpectatorMode and TargetSpectate then
            local targetPlayerId = GetPlayerFromServerId(TargetSpectate)
            local targetPed = GetPlayerPed(targetPlayerId)
            if ESX.Game.PlayerExist(TargetSpectate) then
                SetEntityVisible(PlayerPedId(), false)
                AttachEntityToEntity(PlayerPedId(), targetPed, headBone, 0, 0, false and 100.0 or -3.0, 0, 0, 0, true, true, false, true, 0, false)
                SetEntityCompletelyDisableCollision(PlayerPedId(), false, true)
            else
                resetNormalCamera()
            end
            local text = {}
            if TargetSpectate then
                table.insert(text, "ID: " .. TargetSpectate)
                table.insert(text, "Steam Name: " .. GetPlayerName(targetPlayerId))
                table.insert(text, "Health: " .. (GetEntityHealth(targetPed) - 100) .. "/" .. (GetEntityMaxHealth(targetPed) - 100))
                table.insert(text, "Armor: " .. GetPedArmour(targetPed))
                if IsPedInAnyVehicle(targetPed, false) then
                    local speed = math.floor(GetEntitySpeed(GetVehiclePedIsIn(targetPed, false)) * 3.6)
                    table.insert(text, "Vehicle Speed: " .. speed)
                    table.insert(text, "Vehicle Health: " .. GetEntityHealth(GetVehiclePedIsIn(targetPed)))
                    table.insert(text, "Vehicle Engine Health: " .. GetVehicleEngineHealth(GetVehiclePedIsIn(targetPed)))
                    table.insert(text, "Vehicle Fuel: " .. ESX.Math.Round(exports['s_fuel']:GetFuel(GetVehiclePedIsIn(targetPed))))
                end
                if NetworkIsPlayerTalking(targetPlayerId) then
                    table.insert(text, "Talking: ~g~True")
                else
                    table.insert(text, "Talking: ~r~False")
                end
                for i, theText in pairs(text) do
                    SetTextFont(0)
                    SetTextProportional(1)
                    SetTextScale(0.0, 0.30)
                    SetTextDropshadow(0, 0, 0, 0, 255)
                    SetTextEdge(1, 0, 0, 0, 255)
                    SetTextDropShadow()
                    SetTextOutline()
                    SetTextEntry("STRING")
                    AddTextComponentString(theText)
                    EndTextCommandDisplayText(0.03, 0.4 + (i / 30))
                end
                if not NetworkIsPlayerActive(targetPlayerId) then
                    spec[TargetSpectate] = false
                    InSpectatorMode = false
                    lastspec = 0
                    TargetSpectate = nil
                end
                if IsControlJustPressed(2, 58) then
                    OpenAdminActionMenu(targetPlayerId)
                elseif IsControlJustReleased(2, 252) then
                    resetNormalCamera()
                    SetPlayerInvincible(PlayerId(), false)
                end
            end
        end
    end
end)

function OpenAdminActionMenu(player)
    ESX.TriggerServerCallback('s_Admin:Spect:GetData', function(data)
        local jobLabel  = nil
        local gangLabel = nil
        local idLabel   = nil
        if data.job.grade_label ~= nil and data.job.grade_label ~= '' then
            jobLabel = 'Job : ' .. data.job.label .. ' - [' .. data.job.grade .. "] " .. data.job.grade_label
        else
            jobLabel = 'Job : ' .. data.job.label
        end
        if data.gang.grade_label ~= nil and data.gang.grade_label ~= '' then
            gangLabel = 'Gang : ' .. data.gang.name .. ' - [' .. data.gang.grade .. '] ' .. data.gang.grade_label
        else
            gangLabel = 'Gang : ' .. data.gang.name
        end
        if data.identifier ~= nil then
            idLabel = 'Steam ID : ' .. data.identifier
        else
            idLabel = 'Steam ID : Unknown'
        end
        local elements = {
            { label = 'Name: ' .. data.fullname,  value = nil },
            { label = 'Money: ' .. ESX.Math.GroupDigits(data.money), value = nil },
            { label = 'Bank: ' .. ESX.Math.GroupDigits(data.bank),   value = nil },
            { label = jobLabel,                                      value = nil },
            { label = gangLabel,                                     value = nil },
            { label = idLabel,                                       value = 'copysteamhex' },
            { label = 'Inventory',                                   value = 'Inventory' },
            { label = 'List Vehicle',                                value = 'vehiclelist' },
        }
        ESX.UI.Menu.Open(
            'default', GetCurrentResourceName(), 'citizen_interaction',
            {
                title    = 'Player Control',
                align    = 'left',
                elements = elements,
            },
            function(mData, menu)
                if mData.current.value == 'Inventory' then
                    ExecuteCommand('openinvplayer ' .. data.source)
                elseif mData.current.value == 'vehiclelist' then
                    ExecuteCommand('openveh ' .. data.source)
                elseif mData.current.value == 'copysteamhex' then
                    exports['s_radialmenu']:SetClipboard(data.identifier)
                end
            end, function(data, menu)
                menu.close()
            end)
    end, GetPlayerServerId(player))
end

-- ================ Trigger ================ --

RegisterNetEvent("s_Admin:Spect:Start")
AddEventHandler("s_Admin:Spect:Start", function(target)
    spectate(target)
end)

RegisterNetEvent('es_admin:teleportUser')
AddEventHandler('es_admin:teleportUser', function(x, y, z)
    if InSpectatorMode then
        InSpectatorMode = false
        NetworkSetInSpectatorMode(false, 0)
        spec[lastspec]  = false
        lastspec        = 0
        TargetSpectate  = nil
        local playerPed = PlayerPedId()
        DetachEntity(playerPed, true, true)
        SetEntityCompletelyDisableCollision(playerPed, true, true)
        if not invisibility then
            SetEntityVisible(playerPed, true)
        end
        TriggerServerEvent('s_Admin:Tag', true)
    end
end)
