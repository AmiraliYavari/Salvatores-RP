RegisterServerEvent('buyer:sell', function(token, k, itemName, amount)
    if not ESX.isValidToken(token) then return end
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    if not xPlayer then return end

    local amount = tonumber(amount)
    if not amount or amount <= 0 then
        return
    end

    local config = nil
    if buyerConfig[k] and buyerConfig[k].buyItems then
        config = buyerConfig[k].buyItems[itemName]
    end

    if config then
        if exports['s_inventory']:HasItem(_source, itemName, amount) then
            local price = ESX.Math.Round(config.price * amount)
            local xp = ESX.Math.Round((config.xp or 0) * amount)
            exports['s_inventory']:RemoveItem(_source, itemName, amount)
            xPlayer.addMoney(price)
            if xp > 0 then
                TriggerEvent("gangs:AddXP", _source, xp, 'Sell Items')
            end
        else
            TriggerClientEvent("esx:showNotification", _source, 'Item Kafi Nadarid')
        end
    end
end)

RegisterServerEvent('buyer:buy', function(token, k, itemName, amount)
    if not ESX.isValidToken(token) then return end
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    if not xPlayer then return end

    local amount = tonumber(amount)
    if not amount or amount <= 0 then
        return
    end

    local config = nil
    if buyerConfig[k] and buyerConfig[k].sellItem then
        config = buyerConfig[k].sellItem[itemName]
    end

    if config then
        local price = ESX.Math.Round(config.price * amount)
        if xPlayer.money >= price then
            xPlayer.removeMoney(price)
            exports['s_inventory']:AddItem(_source, itemName, amount)
        else
            TriggerClientEvent("esx:showNotification", _source, 'Shoma Poul Kafi Nadarid')
        end
    end
end)
