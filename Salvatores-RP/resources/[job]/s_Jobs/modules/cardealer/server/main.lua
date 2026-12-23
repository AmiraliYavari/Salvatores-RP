RegisterNetEvent('SellerCar:Transfer', function(plate, target)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(target)
    if xPlayer and xTarget then
        if xPlayer.job.name == 'cardealer' then
            if src ~= target then
                local owner = ESX.GetPlayerFromPlate(plate)
                if owner then
                    if owner == xPlayer.identifier then
                        MySQL.update('UPDATE `owned_vehicles` SET `owner` = ? WHERE `plate` = ?', { xTarget.identifier, plate })
                        TriggerClientEvent('esx:showNotification', src, "Mashin Braye Player Morod Nazar Add Shod")
                        TriggerClientEvent('esx:showNotification', xTarget.source, "Mashin Be Nam Shoma Shod")
                    else
                        TriggerClientEvent('esx:showNotification', src, "In Mashin Braye Car Dealer Nist")
                    end
                else
                    TriggerClientEvent('esx:showNotification', src, "In Mashin Vojud Nadard")
                end
            else
                TriggerClientEvent('esx:showNotification', src, "Nmitavanid Braye Khod In Car Anjam Bedi")
            end
        end
    end
end)
