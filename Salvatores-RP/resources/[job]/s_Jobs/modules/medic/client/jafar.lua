local Cinema, receptionPeds = false, {}

RegisterNetEvent('esx_beds:revive')
AddEventHandler('esx_beds:revive', function(hospital)
    local armor = GetPedArmour(PlayerPedId())
    Cinema = true
    DoScreenFadeOut(750)
    TriggerEvent('onKeyDown', 'l')
    Wait(500)
    TriggerEvent("medic:revive", true)
    Wait(2000)
    DoScreenFadeOut(750)
    TriggerEvent("mythic_progbar:client:progress", {
        name = "revjafar",
        duration = Shared.ambulance.Asghar.ReviveTime * 1000,
        label = "",
        useWhileDead = true,
        canCancel = false,
        controlDisables = {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
        },
    }, function(status)
        ESX.SetEntityHealth(PlayerPedId(), 200)
        DoScreenFadeIn(1500)
        Wait(1000)
        SetPedArmour(PlayerPedId(), armor)
        Cinema = false
    end)
end)

local createPed = function(hash, coords, heading, networked)
    while not HasModelLoaded(hash) do
        Wait(0)
        RequestModel(hash)
    end
    local ped = CreatePed(0, hash, coords.x, coords.y, coords.z, heading, networked, false)
    SetEntityAsMissionEntity(ped, true, true)
    SetEntityInvincible(ped, true)
    SetPedHearingRange(ped, 0.0)
    SetPedSeeingRange(ped, 0.0)
    SetPedAlertness(ped, 0.0)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetPedCombatAttributes(ped, 46, true)
    SetPedFleeAttributes(ped, 0, 0)
    FreezeEntityPosition(ped, true)
    return ped
end

Citizen.CreateThread(function()
    while ESX == nil do Citizen.Wait(0) end
    while not NetworkIsSessionStarted() do Wait(0) end
    for k, v in pairs(Shared.ambulance.Asghar.Hospitals) do
        receptionPeds[k] = createPed(v.Peds.pedHash, v.Peds.reception.coords - vec(0, 0, 1), v.Peds.reception.heading, false)
    end
    while true do
        local sleep = 3000
        local me = PlayerPedId()
        for k, v in pairs(receptionPeds) do
            if DoesEntityExist(v) then
                if ESX.GetDistance(GetEntityCoords(me), GetOffsetFromEntityInWorldCoords(v, 0.0, 1.0, 0.0), true) <= 2.0 then
                    sleep = 10
                    ESX.ShowHelpNotification('~INPUT_CONTEXT~ Jahat Darman $' .. Shared.ambulance.Asghar.Price)
                    if IsControlJustReleased(0, 38) and not Cinema then
                        local data = Shared.ambulance.Asghar.Hospitals[k]
                        local Access = data.Access['all'] or data.Access[ESX.GetPlayerData().job.name]
                        if not Access then
                            goto next
                        end
                        Wait(2000)
                        local medic = ESX.CountNearbyJob("ambulance", 35.0)
                        if medic < 2 then
                            TriggerServerEvent('esx_beds:gethelp', k)
                        else
                            ESX.ShowNotification('Tedad Medic Mojoud Dar Hospital : ' .. medic)
                        end
                    end
                    ::next::
                end
            end
        end
        Wait(sleep)
    end
end)
