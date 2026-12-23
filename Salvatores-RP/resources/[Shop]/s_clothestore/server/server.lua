if Config.Core == "ESX" then
    ESX = Config.CoreExport()

    ESX.RegisterServerCallback('vms_clothestore:payForClothes', function(source, cb, storeid, type)
        local xPlayer = ESX.GetPlayerFromId(source)
        local store = Config.Stores[storeid]
        if not store then
            cb(false)
            return
        end
        local price = tonumber(store.price)
        if type == "cash" then
            if xPlayer.money >= price then
                xPlayer.removeMoney(price)
                TriggerClientEvent('esx:showNotification', source, Config.Translate["you_paid"]:format(price))
                cb(true)
            else
                TriggerClientEvent('esx:showNotification', source, Config.Translate["enought_money"])
                cb(false)
                return
            end
        elseif type == 'bank' then
            if xPlayer.bank >= price then
                xPlayer.removeBank(price)
                TriggerClientEvent('esx:showNotification', source, Config.Translate["you_paid"]:format(price))
                cb(true)
            else
                TriggerClientEvent('esx:showNotification', source, Config.Translate["enought_money"])
                cb(false)
            end
        end
    end)

    ESX.RegisterServerCallback('vms_clothestore:checkPropertyDataStore', function(source, cb)
        local xPlayer = ESX.GetPlayerFromId(source)
        TriggerEvent('esx_datastore:getDataStore', 'property', xPlayer.identifier, function(store)
            cb(store ~= nil)
        end)
    end)

    ESX.RegisterServerCallback('vms_clothestore:getPlayerDressing', function(source, cb)
        local xPlayer = ESX.GetPlayerFromId(source)
        TriggerEvent('esx_datastore:getDataStore', 'property', xPlayer.identifier, function(store)
            local count = store.count('dressing')
            local labels = {}
            for i = 1, count, 1 do
                local entry = store.get('dressing', i)
                labels[#labels + 1] = entry.label
            end
            cb(labels)
        end)
    end)

    ESX.RegisterServerCallback('vms_clothestore:getPlayerOutfit', function(source, cb, num)
        local xPlayer = ESX.GetPlayerFromId(source)
        if xPlayer and xPlayer.identifier and num then
            TriggerEvent('esx_datastore:getDataStore', 'property', xPlayer.identifier, function(store)
                if store then
                    local outfit = store.get('dressing', num)
                    if outfit then
                        cb(outfit.skin)
                    end
                end
            end)
        end
    end)

    RegisterServerEvent('vms_clothestore:saveOutfit')
    AddEventHandler('vms_clothestore:saveOutfit', function(label, skin)
        local xPlayer = ESX.GetPlayerFromId(source)
        TriggerEvent('esx_datastore:getDataStore', 'property', xPlayer.identifier, function(store)
            local dressing = store.get('dressing')
            if dressing == nil then
                dressing = {}
            end
            dressing[#dressing + 1] = { label = label, skin = skin }
            store.set('dressing', dressing)
            store.save()
            TriggerClientEvent('esx:showNotification', source, Config.Translate["saved_clothes"]:format(label))
        end)
    end)

    RegisterServerEvent('vms_clothestore:removeClothe')
    AddEventHandler('vms_clothestore:removeClothe', function(id)
        local xPlayer = ESX.GetPlayerFromId(source)
        TriggerEvent('esx_datastore:getDataStore', 'property', xPlayer.identifier, function(store)
            local dressing = store.get('dressing') or {}
            for k, v in pairs(dressing) do
                if v.label == id then
                    table.remove(dressing, k)
                end
            end
            store.set('dressing', dressing)
            TriggerClientEvent('esx:showNotification', source, Config.Translate["removed_clothes"])
        end)
    end)
end
