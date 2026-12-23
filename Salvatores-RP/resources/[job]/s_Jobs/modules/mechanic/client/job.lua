function mechanicRepairVehicle()
    if ESX.DoesHaveItem('repairkit', 1) then
        ESX.selectVehicleMenu(function(vehicle)
            if not vehicle then
                TriggerEvent("chatMessage", "[SYSTEM]", { 255, 0, 0 }, "^0Hich Mashini Nazdik Shoma Nist")
                return
            end
            exports["s_utils"]:RepairVehicle(vehicle, true)
        end, 8)
    else
        ESX.ShowNotification('Shoma Niaz Be Repair Kit Darid')
    end
end

function cleanvehicles()
    ESX.selectVehicleMenu(function(vehicle)
        if not vehicle then
            TriggerEvent("chatMessage", "[SYSTEM]", { 255, 0, 0 }, "^0Hich Mashini Nazdik Shoma Nist")
            return
        end
        exports["s_utils"]:CleanVehicle(vehicle)
    end, 8)
end

function mechanicFlip()
    ESX.selectVehicleMenu(function(vehicle)
        if not vehicle then
            TriggerEvent("chatMessage", "[SYSTEM]", { 255, 0, 0 }, "^0Hich Mashini Nazdik Shoma Nist")
            return
        end
        exports["s_utils"]:flip(vehicle)
    end, 8)
end

function hajack()
    ESX.selectVehicleMenu(function(vehicle)
        if not vehicle then
            TriggerEvent("chatMessage", "[SYSTEM]", { 255, 0, 0 }, "^0Hich Mashini Nazdik Shoma Nist")
            return
        end
        exports["s_utils"]:hijack(vehicle)
    end, 8)
end

function mechanicImpound()
    ESX.selectVehicleMenu(function(vehicle)
        if not vehicle then
            TriggerEvent("chatMessage", "[SYSTEM]", { 255, 0, 0 }, "^0Hich Mashini Nazdik Shoma Nist")
            return
        end
        exports["s_utils"]:ImpoundPolice(vehicle)
    end, 8)
end

function mechanicFixEngine()
    ESX.selectVehicleMenu(function(vehicle)
        if not vehicle then
            TriggerEvent("chatMessage", "[SYSTEM]", { 255, 0, 0 }, "^0Hich Mashini Nazdik Shoma Nist")
            return
        end
        local can = false
        for k, v in pairs(Shared.mechanic.zonefixloc) do
            if ESX.GetDistance(GetEntityCoords(PlayerPedId()), v.xyz) <= v.w then
                can = true
            end
        end
        if can then
            ESX.UI.Menu.CloseAll()
            ESX.TriggerServerCallback('chopshop:server:isChopped', function(choped)
                if choped then
                    ESX.UI.Menu.Open('question', GetCurrentResourceName(), 'askmechainc',
                        {
                            title    = 'Fix Engine',
                            align    = 'center',
                            question = 'Aya Mikhahid Engine In Mashin Ra Fix Engine Konid?',
                            elements = {
                                { label = 'Bale',  value = 'yes' },
                                { label = 'Kheir', value = 'no' },
                            }
                        }, function(data, menu)
                            ESX.UI.Menu.CloseAll()
                            if data.current.value == 'yes' then
                                if ESX.DoesHaveItem('car_engine', 1) then
                                    TriggerEvent("mythic_progbar:client:progress", {
                                        name = "repair_vehicle",
                                        duration = 90000,
                                        label = "Tamir Mashin",
                                        useWhileDead = false,
                                        canCancel = true,
                                        controlDisables = {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        },
                                        animation = {
                                            animDict = "amb@prop_human_bum_bin@idle_a",
                                            anim = "idle_a",
                                        },
                                        prop = {
                                            model = "prop_cs_wrench",
                                        }
                                    }, function(status)
                                        if not status then
                                            ClearPedTasksImmediately(GetPlayerPed(-1))
                                            TriggerServerEvent('chopshop:server:fixVehicle', GetVehicleNumberPlateText(vehicle))
                                            TriggerServerEvent('s_jobs:removeItem', 'car_engine', 1, false)
                                        elseif status then
                                            ClearPedTasksImmediately(GetPlayerPed(-1))
                                        end
                                    end)
                                else
                                    ESX.ShowNotification('Shoma Niaz Be Yek Engine Darid')
                                end
                            elseif data.current.value == 'no' then
                                menu.close()
                                ESX.UI.Menu.CloseAll()
                            end
                        end)
                else
                    ESX.ShowNotification('In mashin niaz be engine nadare')
                end
            end, ESX.GetPlate(vehicle))
        else
            ESX.ShowNotification("Bayad Nazdik Mechanic Bashid")
        end
    end, 5.0)
end

function mechanicFlatbed()
    local playerped = PlayerPedId()
    local playerCoords = GetEntityCoords(playerped)
    local towmodel = GetHashKey("flatbed")
    local vehicles = ESX.Game.GetVehiclesInArea(playerCoords, 50.0)
    local closestFlatbed = nil
    local closestDistance = math.huge

    for _, veh in pairs(vehicles) do
        if IsVehicleModel(veh, towmodel) then
            local dist = #(playerCoords - GetEntityCoords(veh))
            if dist < closestDistance then
                closestDistance = dist
                closestFlatbed = veh
            end
        end
    end

    if closestFlatbed then
        ESX.selectVehicleMenu(function(targetVehicle)
            if not targetVehicle or targetVehicle == 0 or not DoesEntityExist(targetVehicle) then
                ESX.ShowNotification("~r~Mashini Nazdik Shoma Nist")
                return
            end

            if CurrentlyTowedVehicle == nil then
                if not IsPedInAnyVehicle(playerped, true) then
                    if closestFlatbed ~= targetVehicle then
                        if not NetworkHasControlOfEntity(targetVehicle) then
                            NetworkRequestControlOfEntity(targetVehicle)
                            local timeout = 2000
                            while timeout > 0 and not NetworkHasControlOfEntity(targetVehicle) do
                                Wait(100)
                                timeout = timeout - 100
                            end
                        end

                        if not NetworkHasControlOfEntity(closestFlatbed) then
                            NetworkRequestControlOfEntity(closestFlatbed)
                            local timeout = 2000
                            while timeout > 0 and not NetworkHasControlOfEntity(closestFlatbed) do
                                Wait(100)
                                timeout = timeout - 100
                            end
                        end


                        AttachEntityToEntity(targetVehicle, closestFlatbed,
                            GetEntityBoneIndexByName(closestFlatbed, "bodyshell"), 0.0, -2.2, 1.0, 0.0, 0.0, 180.0, false,
                            false, true, false, 20, true)
                        CurrentlyTowedVehicle = targetVehicle
                        ESX.ShowNotification(_U(Shared.mechanic.Locale, 'vehicle_success_attached'))
                    else
                        ESX.ShowNotification(_U(Shared.mechanic.Locale, 'cant_attach_own_tt'))
                    end
                else
                    ESX.ShowNotification(_U(Shared.mechanic.Locale, 'no_veh_att'))
                end
            else
                NetworkRequestControlOfEntity(CurrentlyTowedVehicle)
                local timeout = 2000
                while timeout > 0 and not NetworkHasControlOfEntity(CurrentlyTowedVehicle) do
                    Wait(100)
                    timeout = timeout - 100
                end

                DetachEntity(CurrentlyTowedVehicle, true, true)

                local backOffset = GetOffsetFromEntityInWorldCoords(closestFlatbed, 0.0, -8.0, -1.0)
                SetEntityCoords(CurrentlyTowedVehicle, backOffset.x, backOffset.y, backOffset.z, false, false,
                    false, true)
                SetEntityHeading(CurrentlyTowedVehicle, GetEntityHeading(closestFlatbed))

                CurrentlyTowedVehicle = nil
                ESX.ShowNotification(_U(Shared.mechanic.Locale, 'veh_det_succ'))
            end
        end, 5.0)
    else
        ESX.ShowNotification(_U(Shared.mechanic.Locale, 'imp_flatbed'))
    end
end
