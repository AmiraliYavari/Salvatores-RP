RegisterNetEvent("charging:startstation", function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)

    local item = xPlayer.getInventoryItem('chargingcable').count
    if item <= 0 then
        return TriggerClientEvent("esx:showNotification", src, 'Braye Charging Goshi Niaz Be Kabl Charging Darid!')
    end

    TriggerClientEvent("charging:startclient", src)
end)

RegisterCommand('setBattery', function(source, args, rawCommand)
    local xPlayer = ESX.GetPlayerFromId(source)
    if tonumber(xPlayer.permission_level) >= 17 then
        local id = tonumber(args[1])
        local battery = tonumber(args[2])
        if battery and id then
            TriggerClientEvent("lb-phone:setBattery", id, battery)
        else
            TriggerClientEvent("chat:addMessage", source, {
                args = { "System", "/setbattery id %" }
            })
        end
    else
        TriggerClientEvent("chat:addMessage", source, {
            args = { "System", "Shoma Dastresi Nadarid" }
        })
    end
end)
