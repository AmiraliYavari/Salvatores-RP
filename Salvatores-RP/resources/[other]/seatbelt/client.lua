local isUiOpen    = false
local speedBuffer = {}
local velBuffer   = {}
local beltOn      = false
local vehData     = { active = false }

ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

local function IsCar(veh)
    local vc = GetVehicleClass(veh)
    return (vc >= 0 and vc <= 7) or (vc >= 9 and vc <= 12) or (vc >= 15 and vc <= 20)
end

local function Fwv(entity)
    local hr = GetEntityHeading(entity) + 90.0
    if hr < 0.0 then hr = 360.0 + hr end
    hr = hr * 0.0174533
    return { x = math.cos(hr) * 2.0, y = math.sin(hr) * 2.0 }
end

AddEventHandler("onKeyDown", function(key)
    if not vehData.active then return end

    if key == "l" and not ESX.isDead() then
        beltOn = not beltOn

        if beltOn then
            ESX.ShowNotification('KamarBand Baste Shod')
            TriggerEvent('InteractSound_CL:PlayOnOne', 'buckle', 0.9)
            SendNUIMessage({ displayWindow = 'false' })
            isUiOpen = true
        else
            speedBuffer = {}
            velBuffer   = {}
            ESX.ShowNotification('KamarBand Baz Shod')
            TriggerEvent('InteractSound_CL:PlayOnOne', 'unbuckle', 0.9)
            SendNUIMessage({ displayWindow = 'true' })
            isUiOpen = true
        end

    elseif key == "f" then
        if vehData.active and beltOn then
            DisableControlAction(0, 75, true)  -- Disable exit vehicle when stop
            DisableControlAction(27, 75, true) -- Disable exit vehicle when Driving
        end
    end
end)

AddEventHandler('enterVehicle', function(vehicle)
    if not IsCar(vehicle) then return end

    vehData = { active = true, vehicle = vehicle }
    local ped = PlayerPedId()

    CreateThread(function()
        while vehData.active do
            Wait(0)
            if beltOn then
                DisableControlAction(0, 75, true)
            else
                Wait(100)
            end
        end
    end)

    CreateThread(function()
        while vehData.active do
            Wait(500)
            local car = vehicle
            if IsCar(car) then
                vehData.ped       = ped
                vehData.vehicle   = car
            else
                vehData = { active = false }
            end
        end
    end)

    Citizen.CreateThread(function()
        while vehData.active do
            local speed = GetEntitySpeed(vehicle)
            if not beltOn and IsPedInAnyVehicle(ped, false) and (speed * 3.6) > 50 then
                TriggerEvent('InteractSound_CL:PlayOnOne', 'seatbeltalarm', 0.3)
                Wait(10000)
            end
            Wait(5000)
        end
    end)

    Citizen.CreateThread(function()
        while vehData.active do
            Wait(10)

            if not isUiOpen then
                SendNUIMessage({ displayWindow = 'true' })
                isUiOpen = true
            end

            if not beltOn then
                speedBuffer[2] = speedBuffer[1]
                speedBuffer[1] = GetEntitySpeed(vehData.vehicle)

                if speedBuffer[2] ~= nil and GetEntitySpeedVector(vehData.vehicle, true).y > 1.0 and speedBuffer[1] > 19.25 and (speedBuffer[2] - speedBuffer[1]) > (speedBuffer[1] * 0.255) then
                    local co = GetEntityCoords(vehData.ped)
                    local fw = Fwv(vehData.ped)
                    SetEntityCoords(vehData.ped, co.x + fw.x, co.y + fw.y, co.z - 0.47, true, true, true)
                    SetEntityVelocity(vehData.ped, velBuffer[2].x, velBuffer[2].y, velBuffer[2].z)
                    Citizen.Wait(1)
                    SetPedToRagdoll(vehData.ped, 1000, 1000, 0, 0, 0, 0)
                end

                velBuffer[2] = velBuffer[1]
                velBuffer[1] = GetEntityVelocity(vehData.vehicle)
            else
                Citizen.Wait(500)
            end
        end

        if isUiOpen then
            SendNUIMessage({ displayWindow = 'false' })
            isUiOpen = false
        end
    end)
end)

AddEventHandler('exitVehicle', function()
    beltOn = false
    speedBuffer[1], speedBuffer[2] = 0.0, 0.0
    vehData = { active = false }
end)


RegisterNetEvent('seatbelt:beband')
AddEventHandler('seatbelt:beband', function()
    beltOn = true
    isUiOpen = true
    SendNUIMessage({ displayWindow = 'false' })
    ESX.ShowNotification('KamarBand Baste Shod')
    TriggerEvent('InteractSound_CL:PlayOnOne', 'buckle', 0.9)
end)