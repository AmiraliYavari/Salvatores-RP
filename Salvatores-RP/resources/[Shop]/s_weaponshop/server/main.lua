ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)


ESX.RegisterServerCallback('codem-weaponshop:buyWeapon', function(source, cb, weapon, WeaponAttachment, money)
    local xPlayer = ESX.GetPlayerFromId(source)
    local price = money
    local weaponName = weapon
    if not ESX.CanCarryItem(source, weapon, 1) then
        TriggerClientEvent('esx:showNotification', source, _U('already_owned'), _U("map_blip"), "error", 5000)
        cb(false)
    else
        if xPlayer.money >= price then
            xPlayer.removeMoney(price)
            if weaponName ~= '' and weaponName ~= nil then
                xPlayer.addInventoryItem(weaponName, 1)
            end
            cb(true)
        else
            TriggerClientEvent('esx:showNotification', source, _U('notenoughmoney'), _U("map_blip"), "error", 5000)
            cb(false)
        end
    end
end)