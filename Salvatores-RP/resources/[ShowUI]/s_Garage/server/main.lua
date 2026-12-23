ESX = nil
format = string.format
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)


RegisterServerEvent("atarevals:ready")
AddEventHandler("atarevals:ready", function()
    if Config.allvehiclegogarage then
        ParkVehicles()
    end
    checkgarages()
    print('^1 [S_Garage System] ^7: Garage System Ready To Work!')
end)


function ParkVehicles()
    MySQL.Async.execute('UPDATE owned_vehicles SET `stored` = true WHERE `stored` = @stored', {
        ['@stored'] = false
    }, function(rowsChanged)
        if rowsChanged > 0 then
            print(('^1 [S_Garage System] ^7: %s vehicle(s) have been stored!'):format(rowsChanged))
        end
    end)
end

ESX.RegisterServerCallback('s_Garage:getOutOwnedCars', function(source, cb)
    local ownedCars = {}
    xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.fetchAll(
        'SELECT * FROM owned_vehicles WHERE (owner = @player or LOWER(`owner`) = @gang) AND Type = @Type AND `stored` = @stored',
        {
            ['@player'] = xPlayer.identifier,
            ['@gang']   = string.lower(xPlayer.gang.name),
            ['@Type']   = 'car',
            ['@stored'] = false
        }, function(data)
            for _, v in pairs(data) do
                local vehicle = json.decode(v.vehicle)
                table.insert(ownedCars, vehicle)
            end
            cb(ownedCars)
        end)
end)

ESX.RegisterServerCallback('s_Garage:getOutOwnedAircrafts', function(source, cb)
    local ownedAircrafts = {}
    xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.fetchAll(
        'SELECT * FROM owned_vehicles WHERE (owner = @player or LOWER(`owner`) = @gang) AND Type = @Type AND `stored` = @stored',
        {
            ['@player'] = xPlayer.identifier,
            ['@gang']   = string.lower(xPlayer.gang.name),
            ['@Type']   = 'aircraft',
            ['@stored'] = false
        }, function(data)
            for _, v in pairs(data) do
                local vehicle = json.decode(v.vehicle)
                table.insert(ownedAircrafts, vehicle)
            end
            cb(ownedAircrafts)
        end)
end)


ESX.RegisterServerCallback('s_Garage:getOutOwnedBoats', function(source, cb)
    local ownedBoats = {}
    xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.fetchAll(
        'SELECT * FROM owned_vehicles WHERE (owner = @player or LOWER(`owner`) = @gang) AND Type = @Type AND `stored` = @stored',
        {
            ['@player'] = xPlayer.identifier,
            ['@gang']   = string.lower(xPlayer.gang.name),
            ['@Type']   = 'boat',
            ['@stored'] = false
        }, function(data)
            for _, v in pairs(data) do
                local vehicle = json.decode(v.vehicle)
                table.insert(ownedBoats, vehicle)
            end
            cb(ownedBoats)
        end)
end)


ESX.RegisterServerCallback('s_Garage:checkMoney', function(source, cb, vehicleType)
    local xPlayer = ESX.GetPlayerFromId(source)
    local price = 0


    if vehicleType == 'aircraft' then
        price = Config.impound.AircraftPoundPrice
    elseif vehicleType == 'boats' then
        price = Config.impound.BoatPoundPrice
    elseif vehicleType == 'cars' then
        price = Config.impound.CarPoundPrice
    end

    if xPlayer.money >= price then
        cb(true)
    else
        cb(false)
    end
end)


VehicleWanted = {}

RegisterServerEvent('s_Garage:ResponseFindVehicle')
AddEventHandler('s_Garage:ResponseFindVehicle', function(accessible, plate)
    if VehicleWanted[plate] then
        VehicleWanted[plate].setState(accessible)
    end
end)

RegisterServerEvent('s_Garage:StartFindingVehicle')
AddEventHandler('s_Garage:StartFindingVehicle', function(plate, vehicleType)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(source)

    local price = 0
    if vehicleType == 'cars' then
        price = Config.impound.CarPoundPrice
    elseif vehicleType == 'boats' then
        price = Config.impound.BoatPoundPrice
    elseif vehicleType == 'aircrafts' then
        price = Config.impound.AircraftPoundPrice
    end

    if not VehicleWanted[plate] then
        xPlayer.removeMoney(price)
        VehicleWanted[plate] = CreateVehicleWanted(plate, _source)
        TriggerClientEvent('esx:showNotification', source, '~o~Shoma Mablaqe ' .. price .. ' Pardakht Kardid, Ma Dar Hale Jostojoye Baraye Mashine Shoma Hastim!')
        local xplayers = ESX.GetExtendedPlayers()
        if #xplayers > 0 then
            for _, xPlayer in pairs(xplayers) do
                TriggerClientEvent('s_Garage:FindVehicle', xPlayer.source, plate)
            end
        end
    else
        TriggerClientEvent('esx:showNotification', source, '~g~Mashin Shoma Dar List Sabt Shod! ~o~Montazer Khabar Ma Bashid!')
    end
end)

ESX.RegisterServerCallback("s_Garage:getVehiclesinGarage", function(source, cb, garageName, garageInfo)
    local xPlayer = ESX.GetPlayerFromId(source)
    MySQL.query('SELECT * FROM `owned_vehicles` WHERE `owner` = @identifier AND `type` = @type ',
        {
            ['@identifier'] = xPlayer.identifier,
            ['@type']       = garageInfo.fortype,
        }, function(result)
            local vehicles = {}
            for i = 1, #result, 1 do
                if Config.SpecialGarage then
                    if result[i].parking == garageName then
                        table.insert(vehicles, {
                            props         = json.decode(result[i].vehicle),
                            plate         = result[i].plate,
                            parking       = result[i].parking,
                            stored        = result[i].stored,
                            specialgarage = true,
                        })
                    end
                else
                    table.insert(vehicles, {
                        props         = json.decode(result[i].vehicle),
                        plate         = result[i].plate,
                        parking       = result[i].parking,
                        stored        = result[i].stored,
                        specialgarage = false,
                    })
                end
            end
            cb(vehicles)
        end)
end)

ESX.RegisterServerCallback("s_Garage:getVehiclesinGarage2", function(source, cb, gang, type)
    local GarageJob = gang
    MySQL.query('SELECT * FROM `owned_vehicles` WHERE `owner` = @identifier AND `type` = @type', {
            ['@identifier'] = GarageJob,
            ['@type']       = type,
        }, function(result)
            local vehicles = {}
            for i = 1, #result, 1 do
                table.insert(vehicles, {
                    props         = json.decode(result[i].vehicle),
                    plate         = result[i].plate,
                    parking       = result[i].parking,
                    stored        = result[i].stored,
                    specialgarage = false,
                })
            end
            cb(vehicles)
        end)
end)

RegisterServerEvent("s_Garage:putOutVehicle")
AddEventHandler("s_Garage:putOutVehicle", function(plate)
    MySQL.Async.execute('UPDATE owned_vehicles SET `stored` = @stored WHERE `plate` = @plate', {
        ['@plate'] = plate,
        ['@stored'] = 0,
    })
end)

RegisterServerEvent("s_Garage:putInVehicle")
AddEventHandler("s_Garage:putInVehicle", function(plate, garage_name, props, damage)
    damage = damage or nil
    if damage ~= nil then
        MySQL.Async.execute(
            'UPDATE owned_vehicles SET `stored` = @stored, parking = @parking, vehicle = @vehicle, damage = @damage, body_damage = @bd, engine_damage = @ed WHERE plate = @plate',
            {
                ['@stored'] = 1,
                ['@plate'] = plate,
                ['@parking'] = garage_name,
                ['@vehicle'] = json.encode(props),
                ['@damage'] = json.encode(damage),
                ['@bd'] = damage.bodyHealth,
                ['@ed'] = damage.engineHealth
            }, function(rowsChanged)
                if rowsChanged == 0 then
                    print(('^1 [S_Garage System] ^7: %s exploited the garage!'):format(xPlayer.identifier))
                end
            end)
    else
        MySQL.Async.execute(
            'UPDATE owned_vehicles SET `stored` = @stored,parking = @parking, vehicle = @vehicle, body_damage = @bd, engine_damage = @ed WHERE plate = @plate',
            {
                ['@stored'] = 1,
                ['@plate'] = plate,
                ['@parking'] = garage_name,
                ['@vehicle'] = json.encode(props),
                ['@bd'] = 1000,
                ['@ed'] = 1000
            }, function(rowsChanged)
                if rowsChanged == 0 then
                    print(('^1 [S_Garage System] ^7: %s exploited the garage!'):format(xPlayer.identifier))
                end
            end)
    end
end)

RegisterServerEvent('s_Garage:antidublicate')
AddEventHandler('s_Garage:antidublicate', function(plate, key)
    plate = plate
    source = source
    local worldVehicles = GetAllVehicles()
    if #worldVehicles ~= 0 then
        for index, vehicle in pairs(worldVehicles) do
            if ESX.Math.Trim(plate) == ESX.Math.Trim(GetVehicleNumberPlateText(vehicle)) then
                print('^1[S_Garage System] : ^0player attempt to duplicate vehicle Player ID : ' .. source)
                DeleteEntity(vehicle)
            end
        end
    end
end)

ESX.RegisterServerCallback('s_Garage:getVehicledamage', function(source, cb, plate)
    MySQL.Async.fetchAll('SELECT damage FROM owned_vehicles WHERE plate = @plate', {
        ['@plate'] = plate
    }, function(result)
        if result[1].damage ~= nil then
            cb(json.decode(result[1].damage))
            return
        else
            cb(json.decode(
                '{"windows":[1,1,1,1,false,false,false,false,false,false],"engineHealth":1000.0,"doors":[false,false,false,false,false,false],"tyres":[false,false,false,false,false,false,false],"fuelLevel":100,"bodyHealth":1000}'))
            return
        end
    end)
end)

ESX.RegisterServerCallback('s_Garage:storeVehicle', function(source, cb, vehicleProps)
    local isFound = false
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local vehicules = getPlayerVehicles(xPlayer.identifier)
    local carInfo = {}
    local plate = vehicleProps.plate
    local model = vehicleProps.model
    for _, v in pairs(vehicules) do
        if (string.lower(plate) == string.lower(v.plate)) and tonumber(model) == tonumber(v.vehicle.model) then
            local vehprop = json.encode(vehicleProps)
            MySQL.Sync.execute('UPDATE owned_vehicles SET vehicle=@vehprop WHERE plate = @plate', {
                ['@vehprop'] = vehprop,
                ['@plate'] = string.lower(plate)
            })
            isFound = true
            carInfo = v
            break
        end
    end
    cb(isFound, carInfo)
end)

function getPlayerVehicles(identifier)
    local vehicles = {}
    local data = MySQL.Sync.fetchAll('SELECT * FROM owned_vehicles WHERE owner = @identifier', {
        ['@identifier'] = identifier
    })
    for _, v in pairs(data) do
        local vehicle = json.decode(v.vehicle)
        table.insert(vehicles, {
            id = v.id,
            plate = v.plate,
            vehicle = vehicle,
            job = v.job,
            type = v.type
        })
    end
    return vehicles
end

ESX.RegisterServerCallback('s_Garage:getVehicleGarage', function(source, cb, plate)
    MySQL.Async.fetchAll('SELECT * FROM owned_vehicles WHERE plate = @plate', {
        ['@plate'] = plate
    }, function(result)
        if result[1] then
            cb(result[1].parking)
        else
            cb(Config.defaultgarageCAR)
        end
    end)
end)


Citizen.CreateThread(function()
    TriggerEvent('atarevals:ready')
end)
