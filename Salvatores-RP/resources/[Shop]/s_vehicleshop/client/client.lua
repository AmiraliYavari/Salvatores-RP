local currentVehicleshop = nil
local currentVehicle = nil
local spawnedVehs = {}
local vehicle = nil
local isInRoutingBucket = false

if Config.Core == "ESX" then
    if Config.CoreDefine ~= nil and Config.CoreDefine ~= "" then
        ESX = nil
        Citizen.CreateThread(function()
            while ESX == nil do
                TriggerEvent(Config.CoreDefine, function(obj) ESX = obj end)
                Citizen.Wait(0)
            end
        end)
    else
        ESX = Config.CoreExport()
    end

    RegisterNetEvent(Config.PlayerLoaded)
    AddEventHandler(Config.PlayerLoaded, function(xPlayer)
        ESX.PlayerData = xPlayer
    end)

    RegisterNetEvent(Config.JobUpdated)
    AddEventHandler(Config.JobUpdated, function(job)
        ESX.PlayerData.job = job
    end)
end

Citizen.CreateThread(function()
    Citizen.Wait(250)
    if Config.UseTarget and Config.TargetResource == "ox_target" or Config.Menu == "ox_lib" then
        local import = LoadResourceFile('ox_lib', 'init.lua')
        local chunk = assert(load(import, '@@ox_lib/init.lua'))
        chunk()
    end
    if Config.UseTarget then
        for k, v in pairs(Config.VehicleShops) do
            Config.Target(k, v)
        end
    end
end)

local NumberCharset = {}
local LetterCharset = {}

for i = 48, 57 do NumberCharset[#NumberCharset + 1] = string.char(i) end
for i = 65, 90 do LetterCharset[#LetterCharset + 1] = string.char(i) end

local function RandomChar()
    if math.random(0, 1) == 0 then
        return LetterCharset[math.random(#LetterCharset)]
    else
        return NumberCharset[math.random(#NumberCharset)]
    end
end

function GeneratePlate()
    local plate = ''
    local done = false
    while not done do
        Wait(0)
        plate = ''
        for i = 1, 8 do
            plate = plate .. RandomChar()
        end
        ESX.TriggerServerCallback('s_vehicleshop:isPlateTaken', function(isTaken)
            done = not isTaken
        end, plate)
    end
    return plate
end

local function deleteShowedVehicle()
    for i, v in pairs(spawnedVehs) do
        if DoesEntityExist(v) then
            DeleteEntity(v)
        end
        table.remove(spawnedVehs, i)
    end
    if DoesEntityExist(vehicle) then
        DeleteEntity(vehicle)
        vehicle = nil
    end
end

local function spawnCar(modelName)
    currentVehicle = modelName
    local model = (type(modelName) == 'number' and modelName or GetHashKey(modelName))
    Citizen.CreateThread(function()
        deleteShowedVehicle()
        local modelHash = model
        modelHash = (type(modelHash) == 'number' and modelHash or GetHashKey(modelHash))
        if not HasModelLoaded(modelHash) and IsModelInCdimage(modelHash) then
            RequestModel(modelHash)
            while not HasModelLoaded(modelHash) do
                Citizen.Wait(1)
            end
        end
        vehicle = CreateVehicle(model, currentVehicleshop.carCoords, false, false)
        Config.VehicleInShowRoom(vehicle)
        FreezeEntityPosition(vehicle, true)
        SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
        table.insert(spawnedVehs, vehicle)
        local timeout = 0
        SetEntityAsMissionEntity(vehicle, true, false)
        SetVehicleHasBeenOwnedByPlayer(vehicle, true)
        SetVehicleNeedsToBeHotwired(vehicle, false)
        SetVehRadioStation(vehicle, 'OFF')
        SetModelAsNoLongerNeeded(model)
        RequestCollisionAtCoord(currentVehicleshop.carCoords)
        while not HasCollisionLoadedAroundEntity(vehicle) and timeout < 2000 do
            Citizen.Wait(0)
            timeout = timeout + 1
        end
        if cb then
            cb(vehicle)
        end
    end)
end

RegisterNUICallback("action", function(data)
    if data.action == "close" then
        SetEntityCoords(PlayerPedId(), currentVehicleshop.pcoords)
        if DoesCamExist(cam) then
            DestroyCam(cam, true)
            RenderScriptCams(false, true, 1)
            cam = nil
        end
        deleteShowedVehicle()
        if Config.UseRoutingBucketsInShowRoom then
            ESX.TriggerServerEvent("s_vehicleshop:setRoutingBucket", true)
        end
        Config.Hud:Enable()
        SetNuiFocus(false, false)
        if Config.SoundsEffects then
            PlaySoundFrontend(-1, 'OK', 'HUD_FRONTEND_DEFAULT_SOUNDSET', 1)
        end
    elseif data.action == "select" then
        spawnCar(data.model)
        if Config.SoundsEffects then
            PlaySoundFrontend(-1, "NAV_LEFT_RIGHT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
        end
    elseif data.action == "select-color" then
        if vehicle and DoesEntityExist(vehicle) then
            if Config.UseVehicleColorsRGB then
                SetVehicleCustomPrimaryColour(vehicle, data.color.r, data.color.g, data.color.b)
                SetVehicleCustomSecondaryColour(vehicle, data.color.r, data.color.g, data.color.b)
            else
                SetVehicleColours(vehicle, data.color.index, data.color.index)
            end
            if Config.SoundsEffects then
                PlaySoundFrontend(-1, "NAV_LEFT_RIGHT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
            end
        end
    elseif data.action == "select-category" then
        PlaySoundFrontend(-1, "NAV_LEFT_RIGHT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
    elseif data.action == "rotate-right" then
        if vehicle and DoesEntityExist(vehicle) then
            SetEntityRotation(vehicle, GetEntityRotation(vehicle) + vector3(0, 0, 5), false, false, 2, false)
        end
    elseif data.action == "rotate-left" then
        if vehicle and DoesEntityExist(vehicle) then
            SetEntityRotation(vehicle, GetEntityRotation(vehicle) - vector3(0, 0, 5), false, false, 2, false)
        end
    elseif data.action == "buy" then
        if Config.Core == "ESX" then
            if not ESX.checkCooldown('buyvehicle', 5000) then return Config.Notification('Spam Nakon', 5000, 'error') end
            ESX.TriggerServerCallback('s_vehicleshop:buyVehicle', function(callback)
                if callback then
                    if Config.UseRoutingBucketsInShowRoom then
                        ESX.TriggerServerEvent("s_vehicleshop:setRoutingBucket", true)
                        while isInRoutingBucket do
                            Citizen.Wait(10)
                        end
                    end
                    SendNUIMessage({ action = 'bought' })
                    if Config.UseFadeWithSpawn then
                        DoScreenFadeOut(600)
                        Citizen.Wait(600)
                    end
                    Citizen.CreateThread(function()
                        RequestModel(GetHashKey(currentVehicle))
                        while not HasModelLoaded(GetHashKey(currentVehicle)) do
                            Wait(1000)
                        end
                        local customPrimaryColor = { GetVehicleCustomPrimaryColour(vehicle) }
                        local customSecondaryColor = { GetVehicleCustomSecondaryColour(vehicle) }
                        local indexPrimaryColor, indexSecondaryColor = GetVehicleColours(vehicle)
                        local myPed = PlayerPedId()
                        ESX.Game.SpawnVehicle(currentVehicle,vec(currentVehicleshop.buyCoords.x, currentVehicleshop.buyCoords.y, currentVehicleshop.buyCoords.z), currentVehicleshop.buyCoords.w, function(vehicle)
                            local id = NetworkGetNetworkIdFromEntity(vehicle)
                            SetNetworkIdCanMigrate(id, true)
                            SetEntityAsMissionEntity(vehicle, true, true)
                            SetVehicleHasBeenOwnedByPlayer(vehicle, true)
                            SetVehicleNeedsToBeHotwired(vehicle, false)
                            SetModelAsNoLongerNeeded(vehicle)
                            SetVehRadioStation(vehicle, 'OFF')
                            local newPlate = GeneratePlate()
                            local vehicleProps = ESX.Game.GetVehicleProperties(vehicle)
                            vehicleProps.plate = newPlate
                            SetVehicleNumberPlateText(vehicle, newPlate)
                            SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
                            SetVehicleDirtLevel(vehicle, 0)
                            if Config.UseVehicleColorsRGB then
                                SetVehicleCustomPrimaryColour(vehicle, tonumber(customPrimaryColor[1]), tonumber(customPrimaryColor[2]), tonumber(customPrimaryColor[3]))
                                SetVehicleCustomSecondaryColour(vehicle, tonumber(customSecondaryColor[1]), tonumber(customSecondaryColor[2]), tonumber(customSecondaryColor[3]))
                            else
                                SetVehicleColours(vehicle, tonumber(indexPrimaryColor), tonumber(indexSecondaryColor))
                            end
                            ESX.TriggerServerEvent('s_vehicleshop:addOwner', vehicleProps, currentVehicleshop.vehicles[currentVehicle], currentVehicleshop.type)
                            TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), GetVehicleNumberPlateText(vehicle))
	                        exports['s_fuel']:SetFuel(vehicle, 100)
                        end)
                        if DoesCamExist(cam) then
                            DestroyCam(cam, true)
                            RenderScriptCams(false, true, 1)
                            cam = nil
                        end
                        deleteShowedVehicle()
                        Config.Hud:Enable()
                        SetNuiFocus(false, false)
                        if Config.UseFadeWithSpawn then
                            DoScreenFadeIn(800)
                        end
                        if Config.SoundsEffects then
                            PlaySoundFrontend(-1, 'OK', 'HUD_FRONTEND_DEFAULT_SOUNDSET', 1)
                        end
                    end)
                end
            end, currentVehicleshop.vehicles[currentVehicle])
        end
    elseif data.action == "buy2" then
        if Config.Core == "ESX" then
            if not ESX.checkCooldown('buyvehicle', 5000) then return Config.Notification('Spam Nakon', 5000, 'error') end
            ESX.TriggerServerCallback('s_vehicleshop:buyVehicle2', function(callback)
                if callback then
                    if Config.UseRoutingBucketsInShowRoom then
                        ESX.TriggerServerEvent("s_vehicleshop:setRoutingBucket", true)
                        while isInRoutingBucket do
                            Citizen.Wait(10)
                        end
                    end
                    SendNUIMessage({ action = 'bought' })
                    if Config.UseFadeWithSpawn then
                        DoScreenFadeOut(600)
                        Citizen.Wait(600)
                    end
                    Citizen.CreateThread(function()
                        RequestModel(GetHashKey(currentVehicle))
                        while not HasModelLoaded(GetHashKey(currentVehicle)) do
                            Wait(1000)
                        end
                        local customPrimaryColor = { GetVehicleCustomPrimaryColour(vehicle) }
                        local customSecondaryColor = { GetVehicleCustomSecondaryColour(vehicle) }
                        local indexPrimaryColor, indexSecondaryColor = GetVehicleColours(vehicle)
                        local myPed = PlayerPedId()
                        ESX.Game.SpawnVehicle(currentVehicle, vec(currentVehicleshop.buyCoords.x, currentVehicleshop.buyCoords.y, currentVehicleshop.buyCoords.z), currentVehicleshop.buyCoords.w, function(vehicle)
                            local id = NetworkGetNetworkIdFromEntity(vehicle)
                            SetNetworkIdCanMigrate(id, true)
                            SetEntityAsMissionEntity(vehicle, true, true)
                            SetVehicleHasBeenOwnedByPlayer(vehicle, true)
                            SetVehicleNeedsToBeHotwired(vehicle, false)
                            SetModelAsNoLongerNeeded(vehicle)
                            SetVehRadioStation(vehicle, 'OFF')
                            local newPlate = GeneratePlate()
                            local vehicleProps = ESX.Game.GetVehicleProperties(vehicle)
                            vehicleProps.plate = newPlate
                            SetVehicleNumberPlateText(vehicle, newPlate)
                            SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
                            SetVehicleDirtLevel(vehicle, 0)
                            if Config.UseVehicleColorsRGB then
                                SetVehicleCustomPrimaryColour(vehicle, tonumber(customPrimaryColor[1]), tonumber(customPrimaryColor[2]), tonumber(customPrimaryColor[3]))
                                SetVehicleCustomSecondaryColour(vehicle, tonumber(customSecondaryColor[1]), tonumber(customSecondaryColor[2]), tonumber(customSecondaryColor[3]))
                            else
                                SetVehicleColours(vehicle, tonumber(indexPrimaryColor), tonumber(indexSecondaryColor))
                            end
                            ESX.TriggerServerEvent('s_vehicleshop:addOwner2', vehicleProps, currentVehicleshop.vehicles[currentVehicle], currentVehicleshop.type)
                            TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), GetVehicleNumberPlateText(vehicle))
	                        exports['s_fuel']:SetFuel(vehicle, 100)
                        end)
                        if DoesCamExist(cam) then
                            DestroyCam(cam, true)
                            RenderScriptCams(false, true, 1)
                            cam = nil
                        end
                        deleteShowedVehicle()
                        Config.Hud:Enable()
                        SetNuiFocus(false, false)
                        if Config.UseFadeWithSpawn then
                            DoScreenFadeIn(800)
                        end
                        if Config.SoundsEffects then
                            PlaySoundFrontend(-1, 'OK', 'HUD_FRONTEND_DEFAULT_SOUNDSET', 1)
                        end
                    end)
                end
            end, currentVehicleshop.vehicles[currentVehicle])
        end
    elseif data.action == "test" then
        local canTestDrive = true
        if currentVehicleshop.testDrivePrice and currentVehicleshop.testDrivePrice > 0 then
            canTestDrive = nil
            if Config.Core == "ESX" then
                ESX.TriggerServerCallback('s_vehicleshop:buyTestDrive', function(callback)
                    canTestDrive = callback
                end, currentVehicleshop.testDrivePrice)
            end
            while canTestDrive == nil do
                Wait(15)
            end
        end
        if canTestDrive then
            SetNuiFocus(false, false)
            Config.Hud:Enable()
            if DoesCamExist(cam) then
                DestroyCam(cam, true)
                RenderScriptCams(false, true, 1)
                cam = nil
            end
            if vehicle and DoesEntityExist(vehicle) then
                if Config.UseRoutingBucketsOnTestDrive then
                    ESX.TriggerServerEvent("s_vehicleshop:setRoutingBucket")
                else
                    ESX.TriggerServerEvent("s_vehicleshop:setRoutingBucket", true)
                end
                Wait(50)
                TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), ESX.GetPlate(vehicle))
	            exports['s_fuel']:SetFuel(vehicle, 100)
                FreezeEntityPosition(vehicle, false)
                SetVehicleUndriveable(vehicle, false)
                SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
                SetPedCoordsKeepVehicle(PlayerPedId(), vec(Config.TestDrive.coords.x, Config.TestDrive.coords.y, Config.TestDrive.coords.z))
                SetEntityHeading(vehicle, Config.TestDrive.coords.w)
                SendNUIMessage({ action = "startTest" })
            end
            if Config.SoundsEffects then
                PlaySoundFrontend(-1, 'OK', 'HUD_FRONTEND_DEFAULT_SOUNDSET', 1)
            end
            Citizen.CreateThread(function()
                local start = GetGameTimer() / 1000
                Citizen.CreateThread(function()
                    while Config.TestDrive.displayTimer and GetGameTimer() / 1000 - start < Config.TestDrive.time do
                        if Config.TestDrive.displayTimer then
                            local myVehicleCoords = GetEntityCoords(vehicle)
                            local timer = math.floor(Config.TestDrive.time - (GetGameTimer() / 1000 - start))
                            DrawText3D(myVehicleCoords.x, myVehicleCoords.y, myVehicleCoords.z + 1.0, Config.Translate['3dtext.time_remaining']:format(timer))
                        end
                        Citizen.Wait(1)
                    end
                end)
                SetVehicleDoorsLocked(vehicle, 2)
                while GetGameTimer() / 1000 - start < Config.TestDrive.time and DoesEntityExist(vehicle) and not IsEntityDead(PlayerPedId()) do
                    if #(GetEntityCoords(PlayerPedId()) - vec(Config.TestDrive.coords.x, Config.TestDrive.coords.y, Config.TestDrive.coords.z)) > Config.TestDrive.maxDistance then
                        SetPedCoordsKeepVehicle(PlayerPedId(), vec(Config.TestDrive.coords.x, Config.TestDrive.coords.y, Config.TestDrive.coords.z))
                        SetEntityHeading(vehicle, Config.TestDrive.coords.w)
                    end
                    if GetVehiclePedIsIn(PlayerPedId(), false) == 0 and DoesEntityExist(vehicle) then
                        SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
                    end
                    Wait(1000)
                end
                TriggerServerEvent("garage:removeKeys", GetVehicleNumberPlateText(vehicle))
                SetPedCoordsKeepVehicle(PlayerPedId(), currentVehicleshop.carCoords)
                FreezeEntityPosition(vehicle, true)
                SetEntityHeading(vehicle, currentVehicleshop.carCoords.w)
                SetVehicleDoorsLocked(vehicle, 1)
                SetVehicleDirtLevel(vehicle)
                ESX.SetVehicleFixed(vehicle, false)
                cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", 0)
                SetCamCoord(cam, currentVehicleshop.camCoord.x, currentVehicleshop.camCoord.y, currentVehicleshop.camCoord.z)
                PointCamAtCoord(cam, currentVehicleshop.carCoords.x, currentVehicleshop.carCoords.y + 1.0, currentVehicleshop.carCoords.z)
                SetCamActive(cam, true)
                RenderScriptCams(true, true, 1)
                SetNuiFocus(true, true)
                SendNUIMessage({ action = "stopTest" })
                if Config.UseRoutingBucketsInShowRoom then
                    ESX.TriggerServerEvent("s_vehicleshop:setRoutingBucket")
                end
                Config.Hud:Disable()
                if Config.SoundsEffects then
                    PlaySoundFrontend(-1, 'CHECKPOINT_UNDER_THE_BRIDGE', 'HUD_MINI_GAME_SOUNDSET', 0)
                end
            end)
        end
    end
end)

function openVehicleshop(shop)
    local access = true
    if shop.requiredJob then
        access = false
        if ESX.PlayerData.job then
            if ESX.PlayerData.job.name == shop.requiredJob then
                if type(shop.requiredJobGrade) == "table" then
                    for _, rank in ipairs(shop.requiredJobGrade) do
                        if ESX.PlayerData.job.grade == rank then
                            access = true
                        end
                    end
                else
                    if ESX.PlayerData.job.grade == shop.requiredJobGrade then
                        access = true
                    end
                end
            end
        end
    end
    if access then
        currentVehicleshop = shop
        SetEntityCoords(PlayerPedId(), vec(shop.carCoords.x, shop.carCoords.y, shop.carCoords.z + 0.5))
        cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", 0)
        SetCamCoord(cam, shop.camCoord.x, shop.camCoord.y, shop.camCoord.z)
        PointCamAtCoord(cam, shop.carCoords.x, shop.carCoords.y + 1.0, shop.carCoords.z)
        SetCamActive(cam, true)
        RenderScriptCams(true, true, 1)
        Config.Hud:Disable()
        if Config.SoundsEffects then
            PlaySoundFrontend(-1, 'OK', 'HUD_FRONTEND_DEFAULT_SOUNDSET', 1)
        end
        if Config.UseRoutingBucketsInShowRoom then
            ESX.TriggerServerEvent("s_vehicleshop:setRoutingBucket")
        end
        SetNuiFocus(true, true)
        SendNUIMessage({
            action = 'open',
            vehicles = shop.vehicles,
            categories = shop.categories,
            name = shop.name,
            icon = shop.icon,
            testDrive = shop.testDrive,
            testDrivePrice = shop.testDrivePrice,
        })
    else
        Config.Notification('Shoma Dastresi Be In Vehicle Shop Ra Nadarid', 5000, 'error')
    end
end

RegisterNetEvent("s_vehicleshop:settedRoutingBucket", function(toggle)
    isInRoutingBucket = toggle
end)

RegisterNetEvent("s_vehicleshop:open", function(id)
    local v = Config.VehicleShops[id]
    openVehicleshop(v)
end)

RegisterNetEvent('s_vehicleshop:notification', function(message, time, type)
    Config.Notification(message, time, type)
end)



function GetVehicle(id)
    if Vehicles[id] then
        return Vehicles[id]
    end
    return nil
end

function GetVehiclePrice(shopId, vehicleModel)
    local vehicle = GetVehicle(shopId, vehicleModel)
    if vehicle then
        return vehicle.price
    end
    return nil
end

exports("GetVehiclePrice", GetVehiclePrice)