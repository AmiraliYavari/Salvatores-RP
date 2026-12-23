ESX = exports["essentialmode"]:getSharedObject()
PlayerData = ESX.GetPlayerData()

DeleteVeh = false
local vehiclePrice = 1000

Citizen.CreateThread(function()
    for _, v in ipairs(garbage.DuttyPos) do
        local blip = AddBlipForCoord(v)
        SetBlipSprite(blip, garbage.Blip.Sprite)
        SetBlipColour(blip, garbage.Blip.Colour)
        SetBlipScale(blip, garbage.Blip.Scale)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentString(garbage.Blip.String)
        EndTextCommandSetBlipName(blip)
    end
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    PlayerData.job = job
end)

Citizen.CreateThread(function()
    while true do
        local wait = 750
        local pCoords = GetEntityCoords(PlayerPedId())

        for _, pos in ipairs(garbage.DuttyPos) do
            local dist = Vdist(pCoords, pos)

            if dist < garbage.Distances.marker then
                wait = 0
                DrawMarker(1, pos, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 0.25, 0, 151, 168, 112, 0, 0, 2, 0, 0, 0, 0)
            end

            if dist < garbage.Distances.open then
                local notificationMsg = InService and garbage.Locale.Stop or garbage.Locale.Start
                DrawTopNotification(notificationMsg)

                if IsControlJustPressed(1, 54) then
                    StartInService()
                end
            end
        end

        Citizen.Wait(wait)
    end
end)



Citizen.CreateThread(function()
    while true do
        local wait = 750
        if InGarage then
            local pCoords = GetEntityCoords(PlayerPedId())
            for _, pos in ipairs(garbage.Garage) do
                local dist = Vdist(pCoords, pos)

                if IsPedInAnyVehicle(PlayerPedId(), false) and dist < garbage.Distances.marker then
                    wait = 0
                    DrawMarker(24, pos, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 0, 151, 168, 112, 0, true, 2, 0, 0,
                        0, 0)
                end

                if IsPedInAnyVehicle(PlayerPedId(), false) and dist < garbage.Distances.open then
                    DrawTopNotification(garbage.Locale.Store)
                    if IsControlJustPressed(1, 38) then
                        local veh = GetVehiclePedIsIn(PlayerPedId(), false)
                        if Vehicle == veh then
                            local health = GetVehicleBodyHealth(veh)
                            local percent = health / 1000.0
                            local refund = math.floor(garbage.vehiclePrice * percent)

                            ESX.TriggerServerCallback("Garbage:addMoney", function(success)
                                if success then
                                    ESX.ShowNotification("Shoma $" ..
                                    refund .. " daryaft kardid baraye bargasht dadan mashin.")
                                    ESX.Game.DeleteVehicle(veh)
                                    DeleteVeh = true
                                else
                                    ESX.ShowNotification("Moshkeli dar pardakht Poul vojood dasht.")
                                end
                            end, refund)
                        else
                            ESX.ShowNotification(garbage.Locale.InvalidVehicle)
                        end
                    end
                end
            end
        end
        Citizen.Wait(wait)
    end
end)


Citizen.CreateThread(function()
    while true do
        local wait = 750
        if InGarage and DeleteVeh then
            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)
            local markerCoords = garbage.VehicleSpawnMarker
            local dist = #(playerCoords - markerCoords)

            if dist < garbage.Distances.marker then
                wait = 0
                DrawMarker(36, markerCoords.x, markerCoords.y, markerCoords.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 0, 151, 168, 112, 0, 0, 2, false, nil, nil, false)
            end

            if dist < garbage.Distances.open then
                wait = 0
                DrawTopNotification(garbage.Locale.SpwanVeh)
                if IsControlJustPressed(1, 51) then
                    if not ESX.Game.IsSpawnPointClear(garbage.SpawnVehicle, 3.0) then
                        ESX.ShowNotification(garbage.Locale.VehicleNear)
                    else
                        ESX.TriggerServerCallback("Garbage:removeMoney", function(success)
                            if success then
                                local model = "trash"
                                ESX.Game.SpawnVehicle(model, garbage.SpawnVehicle, 270.0, function(vehicle)
                                    Vehicle = vehicle
                                    SetVehicleNumberPlateText(vehicle, 'GARB-' .. math.random(0, 2000))
                                    DeleteVeh = false
                                    TriggerEvent('chat:addMessage', {
                                        color = { 255, 0, 0 },
                                        multiline = true,
                                        args = { "[System]", "Mablagh 1000$ az hesab shoma kam shod. Agar mashin ro salem bar gardoonid, Poul be shoma barmigarde" }
                                    })
                                    TriggerServerEvent("garage:addKeys",
                                        GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
                                        GetVehicleNumberPlateText(vehicle))
                                end)
                            else
                                ESX.ShowNotification("Shoma Poul kafi baraye daryaft mashin nadarid.")
                            end
                        end, garbage.vehiclePrice)
                    end
                end
            end
        end
        Citizen.Wait(wait)
    end
end)
