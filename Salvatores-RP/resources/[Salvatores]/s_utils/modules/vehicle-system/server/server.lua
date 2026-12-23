RegisterNetEvent('esx_vehiclecontol:fixcar')
AddEventHandler('esx_vehiclecontol:fixcar', function(netId, Players)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        ESX.TriggerClientEvent('esx_vehiclecontol:fixcarcl', Players, netId)
    end
end)

ESX.RegisterServerCallback('chopshop:server:isChopped', function(source, cb, plate)
    local result = MySQL.Sync.fetchAll('SELECT chopped FROM owned_vehicles WHERE plate = @plate', {
        ['@plate'] = plate
    })
    if result and #result > 0 then
        cb(result[1].chopped == true or result[1].chopped == 1)
    else
        cb(false)
    end
end)

RegisterNetEvent('chopshop:server:fixVehicle', function(plate)
    if plate and plate ~= '' then
        plate = ESX.Math.Trim(plate)
        MySQL.Async.execute('UPDATE owned_vehicles SET chopped = 0 WHERE plate = @plate',
            {
                ['@plate'] = plate
            },
            function(rows)
            end)
    end
end)

ESX.RegisterServerCallback('chopshop:server:usePich', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        if exports['s_inventory']:CheckItemValid(source, 'lockpick', 1) then
            xPlayer.removeInventoryItem('lockpick', 1)
            cb(true)
        else
            cb(false)
        end
    else
        cb(false)
    end
end)

ESX.RegisterServerCallback('s_vehicles:server:OwnedCar', function(source, cb, plate)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and plate then
        plate            = ESX.Math.Trim(plate)
        local identifier = xPlayer.identifier
        local gangName   = xPlayer.gang.name
        MySQL.query('SELECT 1 FROM owned_vehicles WHERE plate = @plate LIMIT 1', {
            ['@plate'] = plate
        }, function(exists)
            if exists and #exists > 0 then
                MySQL.query('SELECT 1 FROM owned_vehicles WHERE owner IN (@player, @gang) AND plate = @plate LIMIT 1', {
                    ['@player'] = identifier,
                    ['@gang']   = gangName,
                    ['@plate']  = plate
                }, function(owner)
                    cb(#owner > 0, true)
                end)
            else
                cb(false, false)
            end
        end)
    else
        cb(false, false)
    end
end)