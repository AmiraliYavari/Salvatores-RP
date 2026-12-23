RegisterServerEvent('garage:addKeys')
AddEventHandler('garage:addKeys', function(model, plate)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer and plate then
        if not ConfigCarKey.VehicleBlacklist[string.lower(model or "")] then
            xPlayer.addInventoryItem("carkey", 1, nil, {
                carplate = plate,
            })
        end
    end
end)

RegisterServerEvent('garage:removeKeys')
AddEventHandler('garage:removeKeys', function(plate)
    if not plate then return end
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        local inv = xPlayer.GetInventoryServer()
        if inv then
            for slot, item in pairs(inv) do
                if item.name == "carkey" and item.info and item.info.carplate then
                    if item.info.carplate == plate then
                        xPlayer.removeInventoryItem("carkey", 1, tonumber(slot))
                    end
                end
            end
        end
    end
end)

RegisterServerEvent('s_carlock:synclock')
AddEventHandler('s_carlock:synclock', function(netId, toggle, Players)
    if netId and type(netId) == "number" then
        local vehicle = NetworkGetEntityFromNetworkId(netId)
        if DoesEntityExist(vehicle) then
            ESX.TriggerClientEvent('s_carlock:clientsynclock', Players, netId, toggle)
        end
    end
end)

----------------------------------------------

ESX.RegisterServerCallback('carlock:isVehicleOwner', function(source, cb, plate)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then
        DropPlayer(source, 'Shoma Be Relog Niyaz Darid')
    end
    local plate = tostring(plate):upper()
    MySQL.scalar('SELECT owner FROM owned_vehicles WHERE (owner = @player or owner = @gang) AND plate = @plate', {
        ['@player'] = xPlayer.identifier,
        ['@gang']   = xPlayer.gang.name,
        ['@plate']  = plate
    }, function(result)
        if result then
            cb(result == xPlayer.identifier or result == xPlayer.gang.name)
        else
            cb(false)
        end
    end)
end)
