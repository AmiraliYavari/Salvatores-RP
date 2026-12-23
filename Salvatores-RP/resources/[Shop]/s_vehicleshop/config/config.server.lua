SV = {}

SV.Webhooks = {
    ['BUY'] = "https://discord.com/api/webhooks/1232309417442283551/P1eEvHfIsO5WCTNgRUkhIF3gwabPNDjxbvVS5yAR5AUEs9WNIjFCKPyY1P-m8UE3HZVN",
}

SV.WebhookText = {
    ['BUY_TITLE'] = "Player Bought Vehicle",
    ['BUY'] = "Player %s [%s] bought a vehicle %s (%s) [%s] for %s$"           -- (name, id, name vehicle, model, plate, price) [Example: Player vames [1] bought a vehicle Enus Windsor 2 (windsor2) [ET 76430] for 512500$]
}

SV.Webhook = function(webhook_id, title, description, footer)
    local DiscordWebHook = SV.Webhooks[webhook_id]
    local embeds = {
        {
            ["title"] = title,
            ["type"] = "rich",
            ["description"] = description,
            ["color"] = 5422079,
            ["footer"] = {
                ["text"] = footer .. ' - ' .. os.date(),
            },
        }
    }
    PerformHttpRequest(DiscordWebHook, function(err, text, headers) end, 'POST', json.encode({ username = name, embeds = embeds }), { ['Content-Type'] = 'application/json' })
end

SV.Ban = function(source)
    -- HERE ADD YOUR BAN SYSTEM IF YOU WANT, THATS BAN REASON FOR TRYING TO BUY VEHICLE THAT IS NOT IN THIS CAR DEALER
    -- local reason = "Trying cheating in the Car Dealer."
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    print('Trying cheating in the Car Dealer : ', xPlayer.identifier)
    -- TriggerEvent('example_ban', src, xPlayer.identifier, reason)
end

RegisterNetEvent('s_vehicleshop:addOwner', function(token, vehicleProps, vehicleTable, type)
    if Config.Core == "ESX" then
        if not ESX.isValidToken(token) then return end
        local xPlayer = ESX.GetPlayerFromId(source)
        local myMoney = xPlayer.money
        if myMoney >= vehicleTable.price then
            local TypeGarage = nil
            if type == 'car' then
                TypeGarage = 'Garage 1'
            elseif type == 'boat' then
                TypeGarage = 'Boat 1'
            elseif type == 'aircraft' then
                TypeGarage = 'Airport 1'
            end
            SV.Webhook('BUY', SV.WebhookText['BUY_TITLE'], SV.WebhookText['BUY']:format(GetPlayerName(source), source, vehicleTable.name, vehicleTable.model, vehicleProps.plate, vehicleTable.price), xPlayer.identifier)
            MySQL.insert("INSERT INTO owned_vehicles (owner, plate, vehicle, type, parking) VALUES (?, ?, ?, ?, ?)", {
                xPlayer.identifier,
                vehicleProps.plate,
                json.encode(vehicleProps),
                type,
                TypeGarage
            })
            xPlayer.removeMoney(vehicleTable.price)
        end
    end
end)

RegisterNetEvent('s_vehicleshop:addOwner2', function(token, vehicleProps, vehicleTable, type)
    if Config.Core == "ESX" then
        if not ESX.isValidToken(token) then return end
        local xPlayer = ESX.GetPlayerFromId(source)
        local myMoney = xPlayer.money
        if myMoney >= vehicleTable.price then
            if xPlayer.gang.name ~= 'nogang' and ESX.DoesGangExist(xPlayer.gang.name, 1) then
                SV.Webhook('BUY', SV.WebhookText['BUY_TITLE'], SV.WebhookText['BUY']:format(GetPlayerName(source), source, vehicleTable.name, vehicleTable.model, vehicleProps.plate, vehicleTable.price), xPlayer.identifier)
                MySQL.insert("INSERT INTO owned_vehicles (owner, plate, vehicle, type, parking) VALUES (?, ?, ?, ?, ?)",
                    {
                        xPlayer.gang.name,
                        vehicleProps.plate,
                        json.encode(vehicleProps),
                        type,
                        'Garage Gang'
                    })
                xPlayer.removeMoney(vehicleTable.price)
            end
        end
    end
end)

if Config.Core == "ESX" then
    ESX.RegisterServerCallback('s_vehicleshop:buyVehicle', function(source, cb, vehicleTable)
        local xPlayer = ESX.GetPlayerFromId(source)
        if vehicleTable and vehicleTable.price then
            local myMoney = xPlayer.money
            if myMoney >= vehicleTable.price then
                TriggerClientEvent('s_vehicleshop:notification', source, Config.Translate['notify.you_bought']:format(vehicleTable.name, vehicleTable.price), 5000, 'success')
                cb(true)
            else
                TriggerClientEvent('s_vehicleshop:notification', source, Config.Translate['notify.enought_money']:format(vehicleTable.name), 5000, 'error')
                cb(false)
            end
        else
            SV.Ban(source)
        end
    end)

    ESX.RegisterServerCallback('s_vehicleshop:buyVehicle2', function(source, cb, vehicleTable)
        local xPlayer = ESX.GetPlayerFromId(source)
        if vehicleTable and vehicleTable.price then
            local myMoney = xPlayer.money
            if myMoney >= vehicleTable.price then
                if xPlayer.gang.name ~= 'nogang' and ESX.DoesGangExist(xPlayer.gang.name, 1) then
                    TriggerClientEvent('s_vehicleshop:notification', source, Config.Translate['notify.you_bought']:format(vehicleTable.name, vehicleTable.price), 5000, 'success')
                    cb(true)
                else
                    TriggerClientEvent('s_vehicleshop:notification', source, 'Shoma Dakhel Gang Nistid', 5000, 'error')
                    cb(false)
                end
            else
                TriggerClientEvent('s_vehicleshop:notification', source, Config.Translate['notify.enought_money']:format(vehicleTable.name), 5000, 'error')
                cb(false)
            end
        else
            SV.Ban(source)
        end
    end)
end
