if Config.Core == "ESX" then
    if Config.CoreDefine ~= nil and Config.CoreDefine ~= "" then
        ESX = nil
        TriggerEvent(Config.CoreDefine, function(obj) 
            ESX = obj 
        end)
    else
        ESX = Config.CoreExport()
    end

    ESX.RegisterServerCallback('s_vehicleshop:buyTestDrive', function(source, cb, testDrivePrice)
        local xPlayer = ESX.GetPlayerFromId(source)
        if testDrivePrice then
            local bankMoney = xPlayer.money
            if bankMoney >= testDrivePrice then
                xPlayer.removeMoney(testDrivePrice)
                TriggerClientEvent('s_vehicleshop:notification', source, Config.Translate['notify.you_bought_test']:format(testDrivePrice), 5000, 'success')
                cb(true)
            else
                TriggerClientEvent('s_vehicleshop:notification', source, Config.Translate['notify.enought_money_for_test'], 4000, 'error')
                cb(false)
            end
        end
    end)

    ESX.RegisterServerCallback('s_vehicleshop:isPlateTaken', function(source, cb, plate)
        MySQL.Async.fetchAll('SELECT plate FROM owned_vehicles WHERE @plate = plate', {
            ['@plate'] = plate
        }, function (result)
            cb(result[1] ~= nil)
        end)
    end)
end

RegisterNetEvent("s_vehicleshop:setRoutingBucket")
AddEventHandler("s_vehicleshop:setRoutingBucket", function(token, isBack)
    if not ESX.isValidToken(token) then return end
    local src = source
    if isBack then
        SetPlayerRoutingBucket(src, 0)
        TriggerClientEvent('s_vehicleshop:settedRoutingBucket', src, false)
    else
        SetPlayerRoutingBucket(src, src)
        TriggerClientEvent('s_vehicleshop:settedRoutingBucket', src, true)
    end
end)


RegisterServerEvent('esx_vehicleshop:ChangeVehiclePlate')
AddEventHandler('esx_vehicleshop:ChangeVehiclePlate', function(vehicleProps, oldPlate)
    local _source = source
    local xPlayerSource = ESX.GetPlayerFromId(_source)
    if xPlayerSource.permission_level >= 17 then
        MySQL.update('UPDATE owned_vehicles SET vehicle = @vehicle, plate = @newPlate WHERE plate = @oldPlate',
            {
                ['@vehicle']  = json.encode(vehicleProps),
                ['@newPlate'] = vehicleProps.plate,
                ['@oldPlate'] = oldPlate
            }, function(rowsChanged)
                TriggerClientEvent('esx:showNotification', _source, 'Pelake Mashin Be Plate ' .. vehicleProps.plate .. ' Taqir Kard')
            end)
    else
        TriggerClientEvent('esx:deleteVehicle', _source)
        print(('esx_vehicleshop: %s attempted to inject vehicle!'):format(xPlayer.identifier))
    end
end)


RegisterServerEvent('esx_vehicleshop:setVehicleGang')
AddEventHandler('esx_vehicleshop:setVehicleGang', function(vehicleProps, gangname, type)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    if xPlayer.permission_level >= 17 then
        MySQL.update(
            'INSERT INTO owned_vehicles (owner, plate, vehicle, type, job) VALUES (@owner, @plate, @vehicle, @type, @job)',
            {
                ['@owner']   = gangname,
                ['@plate']   = vehicleProps.plate,
                ['@vehicle'] = json.encode(vehicleProps),
                ['@type']    = type,
                ['@job']     = 'gang'
            }, function(rowsChanged)
                TriggerClientEvent('esx:showNotification', _source, 'Mashin Add Shod Ba Pelak: ' .. vehicleProps.plate)
            end)
    else
        TriggerClientEvent('esx:deleteVehicle', _source)
        print(('esx_vehicleshop: %s attempted to inject vehicle!'):format(xPlayer.identifier))
    end
end)


RegisterServerEvent('esx_vehicleshop:AdminSetVehicleOwnedPlayerId')
AddEventHandler('esx_vehicleshop:AdminSetVehicleOwnedPlayerId', function(playerId, vehicleProps, type)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xPlayerSource = ESX.GetPlayerFromId(source)
    if xPlayerSource.permission_level >= 17 then
        MySQL.update(
            'INSERT INTO owned_vehicles (owner, plate, vehicle, type) VALUES (@owner, @plate, @vehicle, @type)',
            {
                ['@owner']   = xPlayer.identifier,
                ['@plate']   = vehicleProps.plate,
                ['@vehicle'] = json.encode(vehicleProps),
                ['@type']    = type
            }, function(rowsChanged)
                TriggerClientEvent('esx:showNotification', _source, "Mashin Add Shod Ba Pelak: " .. vehicleProps.plate)
            end)
    else
        TriggerClientEvent('esx:deleteVehicle', _source)
        print(('esx_vehicleshop: %s attempted to inject vehicle!'):format(xPlayer.identifier))
    end
end)