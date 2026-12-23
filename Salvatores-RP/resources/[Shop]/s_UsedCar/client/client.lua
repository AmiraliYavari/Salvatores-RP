local peds = {}
local currentDisplayVehicle
local IsInShopMenu = false
ESX = nil
Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent(Config.GetSharedObject, function(obj) ESX = obj end)
        Citizen.Wait(200)
    end
end)

Citizen.CreateThread(function()
    if Config.UsedMarket.blip.enabled then
        Wait(2000)
        local blip = AddBlipForCoord(Config.UsedMarket.markercoord.x, Config.UsedMarket.markercoord.y,
            Config.UsedMarket.markercoord.z)
        SetBlipSprite(blip, Config.UsedMarket.blip.sprite)
        SetBlipDisplay(blip, 4)
        SetBlipScale(blip, Config.UsedMarket.blip.scale)
        SetBlipColour(blip, Config.UsedMarket.blip.color)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentSubstringPlayerName(Config.UsedMarket.blip.name)
        EndTextCommandSetBlipName(blip)
    end
end)


Citizen.CreateThread(function()
    local pedModel = Config.UsedMarket.pedModel -- Change this to the ped model you want for the NPC
    RequestModel(pedModel)
    while not HasModelLoaded(pedModel) do
        Wait(1)
    end
    local ped = CreatePed(4, pedModel, Config.UsedMarket.pedcoords, false, true)
    SetPedCanBeTargetted(ped, false)
    SetPedCanBeKnockedOffVehicle(ped, false)
    SetEntityAsMissionEntity(ped, true, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetEntityInvincible(ped, true)
    FreezeEntityPosition(ped, true)
    table.insert(peds, ped)
    local animationPlayed = false

    exports.ox_target:addLocalEntity(ped, {
        name = 'usedmarketcar',
        icon = 'fa-solid fa-comment',
        distance = 2.0,
        label = 'اگهی های ماشین',
        onSelect = function()
            openUsedCarShop()
        end,
    })

    while true do
        local sleep = true
        Wait(0)
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        local npcCoords = GetEntityCoords(ped)
        local distance = #(playerCoords - npcCoords)
        if not animationPlayed and distance < 2.0 then
            sleep = false
            TaskPlayAnim(ped, "gestures@m@standing@casual", "gesture_hello", 8.0, 1.0, -1, 16, 0, false, false, false)
            PlayAmbientSpeech1(ped, "GENERIC_HI", "SPEECH_PARAMS_FORCE_NORMAL_CLEAR")
            animationPlayed = true
        end
        if distance >= 2.0 and animationPlayed then
            animationPlayed = false
        end
        if sleep then Wait(1000) end
    end
end)

function openUsedCarShop()
    ESX.TriggerServerCallback('ataCarMarket:getAllAds', function(ads)
        for _, ad in ipairs(ads) do
            local vehicleData = ad.vehicle_data
            if vehicleData and vehicleData.model then
                local vehicleHash = vehicleData.model
                local availableSeats = GetVehicleModelNumberOfSeats(vehicleHash)
                vehicleData.available_seats = availableSeats

                local engineHealth = tonumber(vehicleData.engineHealth)
                if engineHealth then
                    local maxEngineHealth = 1000.0
                    local engineHealthPercentage = (engineHealth / maxEngineHealth) * 100
                    vehicleData.health_engine = math.floor(engineHealthPercentage)
                else
                    vehicleData.health_engine = 100 -- Set to 100% when engine health is nil
                end
            end
        end
        SendNUIMessage({
            action = 'SHOW_UI',
            ads = ads
        })
        SetNuiFocus(true, true)
    end)
end

RegisterNUICallback('Ready', function(data, cb)
    cb(Config.Ui)
end)

RegisterNUICallback('buyVehicle', function(data, cb)
    ESX.TriggerServerCallback('ataCarMarket:BuyVehicle', function(result)
        cb(result)
    end, data.plate)
end)

RegisterNetEvent('ataCarMarket:SpawnVehicle')
AddEventHandler('ataCarMarket:SpawnVehicle', function(model)
    local playerPed = PlayerPedId()
    local carModel = json.decode(model)
    ESX.Game.SpawnVehicle(carModel.model, Config.Coordinates.SpawnVehicleBUY.coord,
        Config.Coordinates.SpawnVehicleBUY.heading, function(vehicle)
            ESX.Game.SetVehicleProperties(vehicle, carModel)
            SetModelAsNoLongerNeeded(carModel.model)
            TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
            TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
                GetVehicleNumberPlateText(vehicle))
        end)
end)

RegisterNUICallback('testVehicle', function(data, cb)
    ESX.TriggerServerCallback('ataCarMarket:GetVehiclePreview', function(vehicles)
        SpawnTempVehicleTest(vehicles)
        cb(true)
    end, data.plate)
end)


SpawnTempVehicleTest = function(props)
    SetNuiFocus(false, false)
    local ply = PlayerPedId()
    local props = json.decode(props)
    local lastPostion = GetEntityCoords(ply)
    exports['s_core']:whiteStuff2('invisible', true)
    SetEntityVisible(ply, false)
    SetEntityCoords(ply, Config.Coordinates.SpawnTestVehicle.coord)
    IsInShopMenu = true
    StartShopRestriction()
    ESX.Game.SpawnLocalVehicle(props.model, Config.Coordinates.SpawnTestVehicle.coord,
        Config.Coordinates.SpawnTestVehicle.heading, function(vehicle)
            ESX.Game.SetVehicleProperties(vehicle, props)
            DeleteDisplayVehicleInsideShop()
            currentDisplayVehicle = vehicle
            SetModelAsNoLongerNeeded(props.model)
            TaskWarpPedIntoVehicle(ply, vehicle, -1)
            TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
                GetVehicleNumberPlateText(vehicle))
        end)
    Wait(15000)
    DeleteDisplayVehicleInsideShop()
    SetEntityCoords(ply, lastPostion)
    IsInShopMenu = false
    DeleteDisplayVehicleInsideShop()
    openUsedCarShop()
end



RegisterNUICallback('previewVehicle', function(data, cb)
    ESX.TriggerServerCallback('ataCarMarket:GetVehiclePreview', function(vehicles)
        SpawnTempVehicle(vehicles)
        cb(true)
    end, data.plate)
end)


SpawnTempVehicle = function(props)
    local ply = PlayerPedId()
    local props = json.decode(props)
    FreezeEntityPosition(ply, true)
    exports['s_core']:whiteStuff2('invisible', true)
    SetEntityVisible(ply, false)
    IsInShopMenu = true
    StartShopRestriction()
    ESX.Game.SpawnLocalVehicle(props.model, Config.Coordinates.SpawnPreviewVehicle.coord,
        Config.Coordinates.SpawnPreviewVehicle.heading, function(vehicle)
            DeleteDisplayVehicleInsideShop()
            currentDisplayVehicle = vehicle
            FreezeEntityPosition(vehicle, true)
            ESX.Game.SetVehicleProperties(vehicle, props)
            SetModelAsNoLongerNeeded(props.model)
            TaskWarpPedIntoVehicle(ply, vehicle, -1)
        end)
end

function StartShopRestriction()
    CreateThread(function()
        while IsInShopMenu do
            Wait(0)
            DisableControlAction(0, 75, true)
            DisableControlAction(27, 75, true)
            if IsDisabledControlJustReleased(0, 24) or IsDisabledControlJustReleased(0, 177) then
                DeleteDisplayVehicleInsideShop()
                openUsedCarShop()
                IsInShopMenu = false
                break
            end
        end
    end)
end

function DeleteDisplayVehicleInsideShop()
    local ply = PlayerPedId()
    FreezeEntityPosition(ply, false)
    exports['s_core']:whiteStuff2('invisible', false)
    SetEntityVisible(ply, true)
    local attempt = 0
    if currentDisplayVehicle and DoesEntityExist(currentDisplayVehicle) then
        while DoesEntityExist(currentDisplayVehicle) and not NetworkHasControlOfEntity(currentDisplayVehicle) and attempt < 100 do
            Wait(100)
            NetworkRequestControlOfEntity(currentDisplayVehicle)
            attempt = attempt + 1
        end
        if DoesEntityExist(currentDisplayVehicle) and NetworkHasControlOfEntity(currentDisplayVehicle) then
            ESX.Game.DeleteVehicle(currentDisplayVehicle)
        end
    end
end

RegisterNUICallback('closeMenu', function(data, cb)
    SetNuiFocus(false, false)
end)

RegisterNUICallback('mouseFree', function(data, cb)
    SetNuiFocus(false, false)
end)

RegisterNUICallback('getMyVehicle', function(data, cb)
    ESX.TriggerServerCallback('ataCarMarket:GetMyVehicles', function(vehicles)
        local myVehicle = {}
        for _, vehicleInfo in ipairs(vehicles) do
            local vehicleHash = vehicleInfo.model
            local vehicleDisplayName = GetDisplayNameFromVehicleModel(vehicleHash)
            local vehicleData = {
                name = vehicleDisplayName,
                plate = vehicleInfo.plate
            }
            table.insert(myVehicle, vehicleData)
        end
        cb(myVehicle)
    end)
end)


RegisterNUICallback('placeAd', function(data, cb)
    ESX.TriggerServerCallback('ataCarMarket:addAd', function(result)
    end, data)
    ESX.TriggerServerCallback('ataCarMarket:RemoveVehicle', function(result)
    end, data)
    cb(true)
end)


AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        DeleteDisplayVehicleInsideShop()
    end
end)

AddEventHandler('onResourceRestart', function(resource)
    if resource == GetCurrentResourceName() then
        DeleteDisplayVehicleInsideShop()
    end
end)
