ESX = nil
TriggerEvent(Config.GetSharedObject, function(obj) ESX = obj end)


ESX.RegisterServerCallback('ataCarMarket:BuyVehicle', function(source, cb, plate)
    local xPlayer = ESX.GetPlayerFromId(source)
    local result
    local record = ExecuteSql("SELECT ad_data FROM `ata_carmarket` WHERE plate = '" .. plate .. "' ")

    if record[1] ~= nil then
        local ad_data = json.decode(record[1].ad_data)
        if Config.BuyWithBank then
            local bank = xPlayer.bank
            if bank >= tonumber(ad_data.price) then
                local record = ExecuteSql("SELECT * FROM `ata_carmarket` WHERE plate = '" .. plate .. "' ")
                if record then
                    for _, ad in pairs(record) do
                        xPlayer.removeBank(tonumber(ad_data.price))
                        UpdateCash(ad.owner, tonumber(ad_data.price))
                        TriggerClientEvent('ataCarMarket:SpawnVehicle', source, ad.vehicle_data)
                        ad.owner = xPlayer.identifier
                        AddExpiredCarToOwnerDatabase(ad)
                        ExecuteSql("DELETE FROM `ata_carmarket` WHERE `id` = '" .. ad.id .. "' ")
                        result = 3
                    end
                end
            else
                result = 1
            end
        else
            local money = xPlayer.money
            if money >= tonumber(ad_data.price) then
                local record = ExecuteSql("SELECT * FROM `ata_carmarket` WHERE plate = '" .. plate .. "' ")
                if record then
                    for _, ad in pairs(record) do
                        xPlayer.removeMoney(tonumber(ad_data.price))
                        UpdateCash(ad.owner, tonumber(ad_data.price))
                        TriggerClientEvent('ataCarMarket:SpawnVehicle', source, ad.vehicle_data)
                        ad.owner = xPlayer.identifier
                        AddExpiredCarToOwnerDatabase(ad)
                        ExecuteSql("DELETE FROM `ata_carmarket` WHERE `id` = '" .. ad.id .. "' ")
                        result = 3
                    end
                end
            else
                result = 2
            end
        end
    else
        print('ERROR 1663')
    end

    cb(result)
end)


ESX.RegisterServerCallback('ataCarMarket:getAllAds', function(source, cb)
    local result = ExecuteSql("SELECT id, ad_data, vehicle_data FROM `ata_carmarket` ")

    if result then
        local processedResult = {}

        for _, record in ipairs(result) do
            local id = record.id
            local adData = json.decode(record.ad_data)
            local vehicleData = json.decode(record.vehicle_data)
            if adData then
                local newData = {}
                newData.id = id
                for key, value in pairs(adData) do
                    newData[key] = value
                end
                newData.vehicle_data = vehicleData
                table.insert(processedResult, newData)
            else
                print("Error: adData is nil for id " .. id .. ". ERROR : 1332")
            end
        end

        cb(processedResult)
    else
        cb(nil)
    end
end)

ESX.RegisterServerCallback('ataCarMarket:GetMyVehicles', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local result = ExecuteSql("SELECT vehicle FROM `owned_vehicles` WHERE owner = '" .. xPlayer.identifier .. "'")
    if result ~= nil then
        local vehicles = {}
        for _, entry in ipairs(result) do
            local vehicleData = json.decode(entry.vehicle)
            if vehicleData then
                local vehicleInfo = {
                    model = vehicleData.model,
                    plate = vehicleData.plate
                }
                table.insert(vehicles, vehicleInfo)
            end
        end

        cb(vehicles)
    else
        cb(false)
    end
end)


ESX.RegisterServerCallback('ataCarMarket:GetVehiclePreview', function(source, cb, plate)
    local xPlayer = ESX.GetPlayerFromId(source)
    local record = ExecuteSql("SELECT vehicle_data FROM `ata_carmarket` WHERE plate = '" .. plate .. "' ")
    if record[1] ~= nil then
        cb(record[1].vehicle_data)
    else
        print('ERROR 1661')
    end
end)


ESX.RegisterServerCallback('ataCarMarket:addAd', function(source, cb, adData)
    local xPlayer = ESX.GetPlayerFromId(source)
    local result = ExecuteSql("SELECT * FROM `owned_vehicles` WHERE plate = '" .. adData.myAdData.plate .. "'")
    local json = require("json")
    local serializedAdData = json.encode(adData.myAdData)
    local escapedSerializedAdData = serializedAdData:gsub("\n", "\\n")
    if result ~= nil then
        local plate = result[1].plate
        local vehicleProp = result[1].vehicle
        local vehicleOwner = result[1].owner
        local currentTime = os.time()
        local adDurationDays = adData.myAdData.numDays
        local expiredTime = currentTime + (adDurationDays * 86400)
        ExecuteSql("INSERT INTO `ata_carmarket` SET owner = '" ..
        vehicleOwner ..
        "', `plate` = '" ..
        plate ..
        "', `vehicle_data` = '" ..
        vehicleProp ..
        "', `ad_data` = '" ..
        escapedSerializedAdData .. "', `expired` = " .. expiredTime .. ", `created` = " .. currentTime)
        ExecuteSql("DELETE FROM `owned_vehicles` WHERE plate = '" .. plate .. "'")
    end
end)


function checkAndDeleteExpiredAds()
    local currentTime = os.time() -- Get the current time in Unix timestamp format

    local result = ExecuteSql("SELECT * FROM `ata_carmarket` WHERE `expired` <= '" .. currentTime .. "' ")

    if result then
        for _, ad in pairs(result) do
            AddExpiredCarToOwnerDatabase(ad)
            ExecuteSql("DELETE FROM `ata_carmarket` WHERE `id` = '" .. ad.id .. "' ")
        end
    end
end

checkAndDeleteExpiredAds()

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(3600000)
        checkAndDeleteExpiredAds()
    end
end)


ESX.RegisterServerCallback("ataCarMarket:RemoveVehicle", function(source, cb, adData)
    plate = adData.myAdData.plate
    local worldVehicles = GetAllVehicles()
    if #worldVehicles ~= 0 then
        for index, vehicle in pairs(worldVehicles) do
            if ESX.Math.Trim(plate) == ESX.Math.Trim(GetVehicleNumberPlateText(vehicle)) then
                DeleteEntity(vehicle)
                return cb(true)
            elseif index == #worldVehicles then
                return cb(false)
            end
        end
    else
        return cb(false)
    end
end)
