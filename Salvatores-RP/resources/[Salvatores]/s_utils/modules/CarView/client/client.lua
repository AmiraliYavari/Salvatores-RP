ConfigCarView = {}

ConfigCarView.CarShow = {
    { model = 'divo',    coords = vec(-793.98, -218.77, 36.82, 250.17), showroom = true, name = "Divo" },
    { model = 'i8',      coords = vec(-784.69, -213.15, 37.17, 120.08),  showroom = true, name = "I8" },
    { model = 'zentorno',      coords = vec4(-785.90, -223.88, 36.79, 81.24),  showroom = true, name = "Zentorno" },
    { model = 'locust',    coords = vec4(-795.36, -229.39, 36.48, 265.28), showroom = true, name = "Locust" },
    -- { model = 'brutus2',     coords = vec4(-791.72, -235.82, 36.55, 269.44), showroom = true, name = "Brutus" },
    { model = 'euros',     coords = vec4(-787.56, -242.87, 36.71, 2.77),   showroom = true, name = "Euros" },
    { model = 'faction3',  coords = vec4(-803.71, -215.08, 36.57, 266.19), showroom = true, name = "Faction 3" },
    { model = 'dominator7', coords = vec4(-794.69, -209.00, 36.81, 166.51), showroom = true, name = "Dominator ASP" },
}

ConfigCarView.DisplaySettings = {
    spawnDistance = 80.0,
    despawnDistance = 100.0,
    labelDistance = 5.0,
    freezeVehicles = true,
    invincible = true,
    plateText = "SHOWROOM",
    checkInterval = 500,
}

local dVehicles = {}

local function SpawnVehicle(vehicleData)
    local model = GetHashKey(vehicleData.model)
    ESX.Streaming.RequestModel(model)
    local vehicle = CreateVehicle(model, vehicleData.coords.x, vehicleData.coords.y, vehicleData.coords.z, vehicleData.coords.w, false, false)

    local timeout = 0
    while not DoesEntityExist(vehicle) and timeout < 5000 do
        Wait(10)
        timeout = timeout + 10
    end

    if DoesEntityExist(vehicle) then
        SetEntityAsMissionEntity(vehicle, false, true)
        SetVehicleNeedsToBeHotwired(vehicle, false)
        SetVehicleNumberPlateText(vehicle, ConfigCarView.DisplaySettings.plateText)
        SetVehRadioStation(vehicle, "OFF")
        SetEntityHeading(vehicle, vehicleData.coords.w)

        if ConfigCarView.DisplaySettings.freezeVehicles then
            FreezeEntityPosition(vehicle, true)
        end

        if ConfigCarView.DisplaySettings.invincible then
            SetEntityInvincible(vehicle, true)
            SetEntityCanBeDamaged(vehicle, false)
        end

        SetVehicleDoorsLocked(vehicle, 3)
        SetVehicleDoorsLockedForAllPlayers(vehicle, true)
        SetModelAsNoLongerNeeded(model)
        return vehicle
    end

    return nil
end

local function DespawnVehicle(item)
    if DoesEntityExist(item.vehicle) then
        DeleteEntity(item.vehicle)
    end
    item.vehicle = nil
    item.spawned = false
end

local function SpawnAllVehicles()
    for _, vehicleData in ipairs(ConfigCarView.CarShow) do
        if vehicleData.showroom then
            table.insert(dVehicles, {
                vehicle = nil,
                data = vehicleData,
                spawned = false
            })
        end
    end
end

CreateThread(function()
    while true do
        Wait(0)
        local sleep = true
        local pCoords = GetEntityCoords(cache.ped)
        for _, item in ipairs(dVehicles) do
            local vehicleData = item.data
            local distance = #(pCoords - vector3(vehicleData.coords.x, vehicleData.coords.y, vehicleData.coords.z))
            if distance <= ConfigCarView.DisplaySettings.spawnDistance and not item.spawned then
                local vehicle = SpawnVehicle(vehicleData)
                if vehicle then
                    item.vehicle = vehicle
                    item.spawned = true
                end
                sleep = false
            end
            if distance > ConfigCarView.DisplaySettings.despawnDistance and item.spawned then
                DespawnVehicle(item)
                sleep = true
            end
        end
        if sleep then Wait(1000) end
    end
end)

CreateThread(function()
    while true do
        Wait(0)
        local sleep = true
        local pCoords = GetEntityCoords(cache.ped)
        for _, item in ipairs(dVehicles) do
            if item.spawned and DoesEntityExist(item.vehicle) then
                local vCoords = GetEntityCoords(item.vehicle)
                local distance = #(pCoords - vCoords)
                if distance <= ConfigCarView.DisplaySettings.labelDistance then
                    local labelPos = vector3(vCoords.x, vCoords.y, vCoords.z + 1.0)
                    local name = item.data.name or "Unknown"
                    ESX.Game.Utils.DrawText3D(labelPos, name, 0.8)
                    sleep = false
                end
            end
        end
        if sleep then Wait(1000) end
    end
end)

RegisterNetEvent("esx:playerLoaded")
AddEventHandler("esx:playerLoaded", function()
    Wait(15000)
    SpawnAllVehicles()
end)

AddEventHandler("onResourceStop", function(resourceName)
    if GetCurrentResourceName() == resourceName then
        for _, item in ipairs(dVehicles) do
            if DoesEntityExist(item.vehicle) then
                DeleteEntity(item.vehicle)
            end
        end
    end
end)
