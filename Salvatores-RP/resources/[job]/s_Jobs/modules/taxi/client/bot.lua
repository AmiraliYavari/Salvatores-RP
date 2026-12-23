local TimeLeave = 60
local taxivehicle = {}

local JobStarted, firstOne, OutOfVehicle, MissionLocation, TaxiPed = false, false, false, {}, nil

function stopTaxiJob()
    if JobStarted then
        local playerPed = PlayerPedId()
        if IsPedInAnyVehicle(playerPed, false) and LevelLocation == 'back_to_station' then
            local c1 = vector2(Shared.taxi.zones.startTaxiJob[1].spawnPoint.x,
                Shared.taxi.zones.startTaxiJob[1].spawnPoint.y)
            local c2 = vector2(MissionLocation['start_loc'].coords.x, MissionLocation['start_loc'].coords.y)
            local c3 = vector2(MissionLocation['end_loc'].coords.x, MissionLocation['end_loc'].coords.y)
            local StationToPed = #(c1 - c2)
            local PedToEndLocation = #(c2 - c3)
            local EndToStation = #(c3 - c1)
            local MoneyGived = math.floor((StationToPed + PedToEndLocation + EndToStation) * 0.001)
            TriggerServerEvent('taxi:giveMoneyForEndingJob', math.floor(MoneyGived))
            local vehicle = GetVehiclePedIsIn(playerPed, false)
            TaskLeaveVehicle(playerPed, vehicle, 0)
            JobStarted = false
            TriggerEvent("mythic_progbar:client:cancel")
            ESX.ShowHelpNotification('Kar Shoma Be ~g~Etmam~s~ Resid !')
            ESX.ShowAdvancedNotification('Job', 'Manager',
                'Mablagh Daryafti Shoma : $' .. tostring(math.floor(MoneyGived)), 'CHAR_TAXI', 9, false, false, 210)
            DrawSub('Payan ~y~Job~s~', 5000)
        else
            ESX.UI.Menu.CloseAll()

            ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'verify_cancelling', {
                title    = 'Cancel Job',
                align    = 'top-left',
                elements = {
                    { label = 'Bale',  value = 'yes' },
                    { label = 'Kheyr', value = 'no' },
                }
            }, function(data, menu)
                if data.current.value == 'yes' then
                    ESX.UI.Menu.CloseAll()
                    TriggerEvent("mythic_progbar:client:cancel")
                    ESX.ShowHelpNotification('Job Shoma ~r~Cancel~s~ Shod !')
                elseif data.current.value == 'no' then
                    ESX.UI.Menu.CloseAll()
                end
            end, function(data, menu)
                menu.close()
            end)
        end
    end
end

local cd = false
RegisterNetEvent('taxi:AccessToStartJob')
AddEventHandler('taxi:AccessToStartJob', function()
    if cd then return end
    cd = true
    SetTimeout(3000, function()
        cd = false
    end)


    local canstart = false
    if GetResourceKvpInt('taxibot') == nil then
        canstart = true
    else
        if (exports['s_utils']:GetServerOSTime() - GetResourceKvpInt('taxibot')) > jobConfig.config.taxiJobCooldown then
            canstart = true
            SetResourceKvpInt('taxibot', exports['s_utils']:GetServerOSTime())
        end
    end
    if not canstart then return ESX.ShowNotification('Job Dar Cooldown Ast') end
    if not ESX.Game.IsSpawnPointClear(Shared.taxi.zones.startTaxiJob[1].spawnPoint.xyz, 5.0) then
        ESX.ShowNotification('Makan Spawn Por Ast')
        return
    end
    if JobStarted then return end
    local RandomPed = GetHashKey(Shared.taxi.TaxiJobPeds[math.random(#Shared.taxi.TaxiJobPeds)])

    RequestModel(RandomPed)
    while not HasModelLoaded(RandomPed) do
        Wait(500)
    end

    MissionLocation = Shared.taxi.JobLocations[math.random(#Shared.taxi.JobLocations)]
    LevelLocation = 'start_loc'
    local missionCoords = MissionLocation[LevelLocation]?.coords
    TaxiPed = CreatePed(2, RandomPed, missionCoords.x, missionCoords.y, missionCoords.z,
        MissionLocation[LevelLocation].heading, false, false)
    ESX.Game.SpawnVehicle('karinss', Shared.taxi.zones.startTaxiJob[1].spawnPoint.xyz,
        Shared.taxi.zones.startTaxiJob[1].spawnPoint.w, function(vehicle)
        local playerPed = PlayerPedId()
        SetPedIntoVehicle(playerPed, vehicle, -1)
        setVehicleMaxMods(vehicle, "TAXI" .. GetPlayerServerId(PlayerId()))
        TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
            GetVehicleNumberPlateText(vehicle))
        taxivehicle[1] = vehicle
        BlipsDelivery = AddBlipForCoord(missionCoords.x, missionCoords.y, missionCoords.z)
        SetBlipRoute(BlipsDelivery, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentSubstringPlayerName('Location')
        EndTextCommandSetBlipName(BlipsDelivery)
        local PedToEndLocation = #(vector2(MissionLocation['start_loc'].coords.x, MissionLocation['start_loc'].coords.y) - vector2(MissionLocation['end_loc'].coords.x, MissionLocation['end_loc'].coords.y))
        local TimerStp = math.floor(PedToEndLocation * Shared.taxi.TimeGenerator)
        SetEntityAsMissionEntity(TaxiPed)
        SetBlockingOfNonTemporaryEvents(TaxiPed, true)
        Wait(2000)
        FreezeEntityPosition(TaxiPed, true)
        SetEntityInvincible(TaxiPed, true)
        SetVehicleFuelLevel(vehicle, 100.0)
        TriggerEvent("mythic_progbar:client:progress", {
            name = "waiting_for_taxi",
            duration = TimerStp,
            label = 'Zaman Shoma',
            useWhileDead = true,
            canCancel = true,
            controlDisables = {},
        }, function(cancelled)
            if cancelled then
                if LevelLocation == 'end_loc' then
                    FreezeEntityPosition(TaxiPed, false)
                    FreezeEntityPosition(taxivehicle[1], true)
                    TaskLeaveVehicle(TaxiPed, taxivehicle[1], 0)
                    Wait(4000)
                    DeleteEntity(TaxiPed)
                    FreezeEntityPosition(taxivehicle[1], false)
                end

                if DoesBlipExist(BlipsDelivery) then
                    RemoveBlip(BlipsDelivery)
                end

                JobStarted = false
                firstOne = false
                OutOfVehicle = false
                MissionLocation = {}
                LevelLocation = nil
                TaxiPed = nil
                LastDamage = 1000
                TimeLeave = 60
                if DoesEntityExist(taxivehicle[1]) then
                    ESX.Game.DeleteVehicle(taxivehicle[1])
                end
                Wait(2000)
                OutOfVehicle = false
            end
        end)
        JobStarted = true

        Citizen.CreateThread(function()
            while ESX.PlayerData.job and ESX.PlayerData.job.name == 'taxi' do
                Citizen.Wait(1)
                if JobStarted then
                    local IsInVehicle = IsPedInAnyVehicle(PlayerPedId(), true)

                    if IsInVehicle then
                        local vehicle = GetVehiclePedIsUsing(PlayerPedId())
                        if vehicle ~= taxivehicle[1] then
                            OutOfVehicle = true
                        else
                            if firstOne then
                                TimeLeave = 60
                                firstOne = false
                                OutOfVehicle = false
                                DrawSub('Be ~y~Masir~s~ Edame Dahid', 5000)
                                if LevelLocation ~= 'back_to_station' then
                                    BlipsDelivery = AddBlipForCoord(MissionLocation[LevelLocation].coords.x,
                                        MissionLocation[LevelLocation].coords.y,
                                        MissionLocation[LevelLocation].coords.z)
                                    SetBlipRoute(BlipsDelivery, true)
                                    BeginTextCommandSetBlipName("STRING")
                                    AddTextComponentSubstringPlayerName('Location')
                                    EndTextCommandSetBlipName(BlipsDelivery)
                                else
                                    BlipsDelivery = AddBlipForCoord(Shared.taxi.zones.stopTaxiJob[1].x,
                                        Shared.taxi.zones.stopTaxiJob[1].y, Shared.taxi.zones.stopTaxiJob[1].z)
                                    SetBlipRoute(BlipsDelivery, true)
                                    BeginTextCommandSetBlipName("STRING")
                                    AddTextComponentSubstringPlayerName('Location')
                                    EndTextCommandSetBlipName(BlipsDelivery)
                                end
                            end
                        end
                    else
                        OutOfVehicle = true
                    end
                else
                    break
                end

                if TimeLeave <= 0 or (ESX.GetPlayerData().IsInjure and firstOne) then
                    TriggerEvent("mythic_progbar:client:cancel")
                    ESX.ShowHelpNotification('Job Shoma ~r~Cancel~s~ Shod !')
                end

                if OutOfVehicle then
                    Citizen.Wait(1000)
                    TimeLeave = TimeLeave - 1
                    ESX.ShowHelpNotification(
                        TimeLeave .. ' Saniye Digar Job ~r~Cancel~s~ Mishavad Be Dakhel Mashin Baz Gardid !', false,
                        true,
                        1000)
                    if BlipsDelivery ~= nil then
                        RemoveBlip(BlipsDelivery)
                        firstOne = true
                        BlipsDelivery = nil
                    end
                end
            end
        end)
        Citizen.CreateThread(function()
            while JobStarted do
                Citizen.Wait(1)
                if MissionLocation and not firstOne then
                    if MissionLocation[LevelLocation] and MissionLocation[LevelLocation].coords then
                        local coords = GetEntityCoords(PlayerPedId())
                        local distance = #(coords - MissionLocation[LevelLocation].coords)

                        if IsPedInAnyVehicle(PlayerPedId(), true) then
                            local dVeh = #(GetEntityCoords(taxivehicle[1]) - MissionLocation[LevelLocation].coords)
                            if dVeh < 5 and LevelLocation == 'start_loc' then
                                if AreAnyVehicleSeatsFree(taxivehicle[1]) then
                                    ESX.ShowHelpNotification('Baraye Savar Shodan ~g~Mosafer~s~ Montazer Bemanid...',
                                        false, true, 3000)
                                    FreezeEntityPosition(TaxiPed, false)
                                    FreezeEntityPosition(taxivehicle[1], true)
                                    TaskEnterVehicle(TaxiPed, taxivehicle[1], 5000, 0, 1.0, 1, 0)
                                    Wait(5000)
                                    FreezeEntityPosition(taxivehicle[1], false)
                                    FreezeEntityPosition(TaxiPed, true)
                                    LevelLocation = 'end_loc'
                                    DrawSub('Be Samt ~y~Maghsad~s~ Harekat Konid !', 5000)
                                    RemoveBlip(BlipsDelivery)
                                    BlipsDelivery = AddBlipForCoord(MissionLocation[LevelLocation].coords.x,
                                        MissionLocation[LevelLocation].coords.y,
                                        MissionLocation[LevelLocation].coords.z)
                                    SetBlipRoute(BlipsDelivery, true)
                                    BeginTextCommandSetBlipName("STRING")
                                    AddTextComponentSubstringPlayerName('Location')
                                    EndTextCommandSetBlipName(BlipsDelivery)
                                else
                                    ESX.ShowHelpNotification('Tamam ~r~Sandali~s~ Ha Por Ast !')
                                end
                            elseif dVeh < 5 and LevelLocation == 'end_loc' then
                                if IsPedInAnyVehicle(TaxiPed, true) then
                                    ESX.ShowHelpNotification('Baraye ~g~Piade~s~ Shodan Mosafer Sabr Konid')
                                    FreezeEntityPosition(TaxiPed, false)
                                    FreezeEntityPosition(taxivehicle[1], true)
                                    TaskLeaveVehicle(TaxiPed, taxivehicle[1], 0)
                                    Wait(4000)
                                    DeleteEntity(TaxiPed)
                                    FreezeEntityPosition(taxivehicle[1], false)
                                    TaxiPed = {}
                                    LevelLocation = 'back_to_station'
                                    DrawSub('Be ~y~Payane~s~ Bargardid !', 5000)
                                    RemoveBlip(BlipsDelivery)
                                    BlipsDelivery = AddBlipForCoord(Shared.taxi.zones.stopTaxiJob[1].x,
                                        Shared.taxi.zones.stopTaxiJob[1].y, Shared.taxi.zones.stopTaxiJob[1].z)
                                    SetBlipRoute(BlipsDelivery, true)
                                    BeginTextCommandSetBlipName("STRING")
                                    AddTextComponentSubstringPlayerName('Location')
                                    EndTextCommandSetBlipName(BlipsDelivery)
                                end
                            end
                        end

                        if MissionLocation[LevelLocation] and MissionLocation[LevelLocation].coords and distance then
                            if distance <= 50 then
                                DrawMarker(1, MissionLocation[LevelLocation].coords.x,
                                    MissionLocation[LevelLocation].coords.y, MissionLocation[LevelLocation].coords.z,
                                    0.0,
                                    0.0, 0.0, 0.0, 0.0, 0.0, 1.5, 1.5, 1.5, 204, 204, 0, 100, false, false, 2, true,
                                    nil,
                                    nil, false)
                            end
                        end
                    end
                end
            end
        end)

        Citizen.CreateThread(function()
            while JobStarted do
                Citizen.Wait(5000)
                if JobStarted and IsPedInAnyVehicle(PlayerPedId(), true) then
                    local currentVehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                    local plate = GetVehicleNumberPlateText(currentVehicle)
                    if plate:gsub(" ", "") ~= "TAXI" .. GetPlayerServerId(PlayerId()) then
                        RemoveBlip(BlipsDelivery)
                        LevelLocation = 'start_loc'
                        local coords = GetEntityCoords(TaxiPed)
                        MissionLocation[LevelLocation].coords = coords
                        BlipsDelivery = AddBlipForCoord(MissionLocation[LevelLocation].coords.x,
                            MissionLocation[LevelLocation].coords.y, MissionLocation[LevelLocation].coords.z)
                        SetBlipRoute(BlipsDelivery, true)
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentSubstringPlayerName('Location')
                        EndTextCommandSetBlipName(BlipsDelivery)
                        ESX.ShowHelpNotification('Bargardid Va ~r~Mosafer~s~ Ra Savar Konid !')
                    end
                end
            end
        end)

        Citizen.CreateThread(function()
            while JobStarted do
                Citizen.Wait(1000)
                if JobStarted and not firstOne and LevelLocation == 'end_loc' then
                    if IsPedInAnyVehicle(TaxiPed, true) then
                        local currentVehicle = GetVehiclePedIsUsing(TaxiPed)
                        local plate = GetVehicleNumberPlateText(currentVehicle)
                        if plate:gsub(" ", "") ~= "TAXI" .. GetPlayerServerId(PlayerId()) then
                            RemoveBlip(BlipsDelivery)
                            LevelLocation = 'start_loc'
                            local coords = GetEntityCoords(TaxiPed)
                            MissionLocation[LevelLocation].coords = coords
                            BlipsDelivery = AddBlipForCoord(MissionLocation[LevelLocation].coords.x,
                                MissionLocation[LevelLocation].coords.y, MissionLocation[LevelLocation].coords.z)
                            SetBlipRoute(BlipsDelivery, true)
                            BeginTextCommandSetBlipName("STRING")
                            AddTextComponentSubstringPlayerName('Location')
                            EndTextCommandSetBlipName(BlipsDelivery)
                            ESX.ShowHelpNotification('Bargardid Va ~r~Mosafer~s~ Ra Savar Konid !')
                        end
                    end
                end
            end
        end)
    end)
end)
