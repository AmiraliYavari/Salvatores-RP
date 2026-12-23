local disableShuffle = true
local inVehicle = false

AddEventHandler('enterVehicle',function(vehicle)
	if not inVehicle then
        inVehicle = true
        CreateThread(function()
            while inVehicle do
                Wait(10)
                local ped = PlayerPedId()
                if IsPedInAnyVehicle(ped, false) and disableShuffle then
                    SetPedConfigFlag(ped, 184, true)
                    local vehicle = GetVehiclePedIsIn(ped)
                    if GetPedInVehicleSeat(vehicle, 0) == ped then
                        if GetIsTaskActive(ped, 165) then
                            SetPedIntoVehicle(ped, vehicle, 0)
                        end
                        if GetPedInVehicleSeat(vehicle, -1) == 0 then
                            ESX.ShowHelpNotification('Dokme ~INPUT_CONTEXT~ Jahat Neshastan Dar Sandali Ranande')
                            if IsControlPressed(0, 38) and not (GetEntityRoll(vehicle) > 45.0 or GetEntityRoll(vehicle) < -45.0) then
                                disableShuffle = false
                                SetPedConfigFlag(ped, 184, false)
                                Wait(5000)
                                disableShuffle = true
                                SetPedConfigFlag(ped, 184, true)
                            end
                        end
                    else
                        Wait(500)
                    end
                else
                    Wait(500)
                end
            end
        end)
    end
end)

AddEventHandler('exitVehicle',function(vehicle,iD)
    inVehicle = false
end)
