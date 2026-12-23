local speed = 2000.0 -- GetVehicleModelMaxSpeed(model) / 2 -- vehicle's speed

local access = {
    [GetHashKey("btaxi")] = true,
    [GetHashKey("taxi1")] = true,
    [GetHashKey("ptaxi")] = true,
    
    -- new car shop vip
    [GetHashKey("rmodmustang")] = true,
    [GetHashKey("urus")] = true,
    [GetHashKey("i8")] = true,
    [GetHashKey("i82")] = true,
    [GetHashKey("lex")] = true,
    [GetHashKey("bmwg07")] = true,
    [GetHashKey("19raptor")] = true,
}

local autopilotActive = false
local blipX = 0.0
local blipY = 0.0
local blipZ = 0.0
RegisterNetEvent("autopilot:start")
AddEventHandler("autopilot:start", function(source)
    local player = GetPlayerPed(-1)
    local vehicle = GetVehiclePedIsIn(player, false)
    local model = GetEntityModel(vehicle)
    local displaytext = GetDisplayNameFromVehicleModel(model)
    if vehicle == 0 then return ESX.ShowNotification('Shoma Savar Hich Mashini Nistid') end
    local plate = GetVehicleNumberPlateText(vehicle)
    local blip = GetFirstBlipInfoId(8)

    local canuse = false
    if access[model] then
        canuse = true
    end
    if canuse then
        if autopilotActive then return ESX.ShowNotification('Auto pilot dar hal hazer faal ast!') end
        if (blip ~= nil and blip ~= 0) then
            local coord = GetBlipCoords(blip)
            blipX = coord.x
            blipY = coord.y
            blipZ = coord.z
            TaskVehicleDriveToCoordLongrange(player, vehicle, blipX, blipY, blipZ, GetVehicleModelMaxSpeed(model),
                447, 2.0)
            autopilotActive = true
            Citizen.CreateThread(function()
                while autopilotActive do
                    Citizen.Wait(200)
                    local coords = GetEntityCoords(GetPlayerPed(-1))
                    local blip = GetFirstBlipInfoId(8)
                    local dist = Vdist(coords.x, coords.y, coords.z, blipX, blipY, coords.z)
                    if dist <= 10 then
                        local player = GetPlayerPed(-1)
                        local vehicle = GetVehiclePedIsIn(player, false)
                        ClearPedTasks(player)
                        SetVehicleForwardSpeed(vehicle, 19.0)
                        Citizen.Wait(200)
                        SetVehicleForwardSpeed(vehicle, 15.0)
                        Citizen.Wait(200)
                        SetVehicleForwardSpeed(vehicle, 11.0)
                        Citizen.Wait(200)
                        SetVehicleForwardSpeed(vehicle, 6.0)
                        Citizen.Wait(200)
                        SetVehicleForwardSpeed(vehicle, 0.0)
                        ESX.ShowNotification("Shoma Be Maghasd Residid")
                        autopilotActive = false
                    end
                end
            end)

            Citizen.CreateThread(function()
                while autopilotActive do
                    ESX.ShowHelpNotification("Dokme ~INPUT_MP_TEXT_CHAT_TEAM~ Jahat Cancel Kardan Auto Pilot")
                    Citizen.Wait(10)
                end
            end)
        else
            ESX.ShowNotification("Shoma Hich Makani Ra Dar Gps Pin Nakardid")
        end
    else
        ESX.chatMessage('in Mashin Ghabeliat Auto Pilot Ra Nadarad')
    end
end)

AddEventHandler('onKeyDown', function(key)
    if key == "y" then
        if autopilotActive then
            ClearPedTasks(PlayerPedId())
            autopilotActive = false
        end
    end
end)

RegisterCommand("ap", function()
    TriggerEvent("autopilot:start")
end)

Citizen.CreateThread(function()
    TriggerEvent('chat:addSuggestion', '/ap', 'Auto pilot')
end)
