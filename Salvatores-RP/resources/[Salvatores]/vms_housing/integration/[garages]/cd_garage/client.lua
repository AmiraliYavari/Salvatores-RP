if Config.Garages ~= 's_Garage' then
    return
end


function OpenGarage(propertyId, propertyData)
    local damages = {}
    local myPed = PlayerPedId()
    local myVehicle = GetVehiclePedIsIn(myPed, false)
    local veh = GetVehiclePedIsUsing(myPed)
    local isInVehicle = myVehicle and myVehicle ~= 0 and GetPedInVehicleSeat(myVehicle, -1) == myPed
    local props = ESX.Game.GetVehicleProperties(myVehicle)
    if isInVehicle then
        ESX.TriggerServerCallback('s_Garage:storeVehicle', function(valid, carInformation)
            if valid then
                local GetInfor = exports['s_Garage']:GetInformationGarage(carInformation, { type = 'car' })
                if GetInfor == 'done' then
                    local plate = props.plate
                    TaskLeaveVehicle(myPed, veh, 0)
                    while IsPedInVehicle(myPed, veh, true) do
                        Citizen.Wait(0)
                    end
                    SetVehicleEngineOn(veh, false, false, true)
                    Citizen.Wait(500)
                    damages[plate] = exports['s_Garage']:GetVehicleProperties(veh)
                    NetworkFadeOutEntity(veh, true, true)
                    Citizen.Wait(100)
                    TriggerServerEvent("s_Garage:putInVehicle", plate, 'House-' .. propertyId, props, damages[plate])
                    ESX.Game.DeleteVehicle(myVehicle)
                end
            end
        end, props)
    else
        TriggerEvent('OpenGarageMenu2', 'House-' .. propertyId, { type = 'car' },
            vector4(propertyData.metadata.garage.x, propertyData.metadata.garage.y, propertyData.metadata.garage.z,
                propertyData.metadata.garage.w))
    end
end
