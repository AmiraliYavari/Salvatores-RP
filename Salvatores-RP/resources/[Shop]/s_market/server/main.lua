ESX = nil
TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)

local shops = {}

-- buy in shop
local items = {
    ["cocacola"] = { price = 150, label = "Coca Cola", Categories = 'drinks' },
    ["fanta"] = { price = 150, label = "Fanta", Categories = 'drinks' },
    ["sprite"] = { price = 150, label = "Sprite", Categories = 'drinks' },
    ["chocolate"] = { price = 50, label = "Shokolat", Categories = 'fruits' },
    ["sandwitch"] = { price = 150, label = "Sandwich", Categories = 'fastfood' },
    ["bread"] = { price = 50, label = "Noon", Categories = 'fastfood' },
    ["cigarette"] = { price = 50, label = "Cigar", Categories = 'tools' },
    ["lighter"] = { price = 200, label = "Fandak", Categories = 'tools' },
    ["seed_mango"] = { price = 50, label = "Seed Mango", Categories = 'tools' },
    ["seed_potato"] = { price = 50, label = "Seed Potato", Categories = 'tools' },
    ["seed_lemon"] = { price = 50, label = "Seed Lemon", Categories = 'tools' },
    ["seed_strawberry"] = { price = 50, label = "Seed Strawberry", Categories = 'tools' },
    ["seed_orange"] = { price = 50, label = "Seed Orange", Categories = 'tools' },
    ["seed_grape"] = { price = 50, label = "Seed Grape", Categories = 'tools' },
    ["seed_tomato"] = { price = 50, label = "Seed Tomato", Categories = 'tools' },
    ["seed_lettuce"] = { price = 50, label = "Seed Lettuce", Categories = 'tools' },
    ["water"] = { price = 50, label = "Ab", Categories = 'drinks' },
    ["milk"] = { price = 50, label = "Milk", Categories = 'drinks' },
    ["soda_water"] = { price = 100, label = "Soda Water", Categories = 'drinks' },
    ["chips"] = { price = 75, label = "Chips", Categories = 'fruits' },
    ["cream"] = { price = 50, label = "Cream", Categories = 'fruits' },
    ["cheese"] = { price = 50, label = "Cheese", Categories = 'fruits' },
    ["flour"] = { price = 30, label = "Flour", Categories = 'fruits' },
    ["egg"] = { price = 20, label = "Egg", Categories = 'fruits' },
    ["pmatcha"] = { price = 30, label = "Matcha Powder", Categories = 'fruits' },
    ["bubble"] = { price = 30, label = "Bubble", Categories = 'fruits' },
    -- ["radio"] = { price = 500, label = "Radio", Categories = 'tools' },
    -- ["phone"] = { price = 500, label = "Phone", Categories = 'tools' },
    -- ["chargingcable"] = { price = 75, label = "Kabel Charge", Categories = 'tools' },
    ["fishingrod"] = { price = 700, label = "Chob Mahi Giri", Categories = 'tools' },
    ["tbc_apple"] = { price = 500, label = "Apple Tanbaku", Categories = 'tools' },
    ["tbc_grape"] = { price = 500, label = "Grape Tanbaku", Categories = 'tools' },
    ["tbc_orange"] = { price = 500, label = "Orange Tanbaku", Categories = 'tools' },

}   

-- buy in Bestsellers
local Bestsellers = {
    ["water"] = { price = 50, label = "Ab", Categories = 'drinks' },
    ["bread"] = { price = 50, label = "Noon", Categories = 'fastfood' },
    ["chocolate"] = { price = 50, label = "Shokolat", Categories = 'fruits' },
    ["cocacola"] = { price = 150, label = "Coca Cola", Categories = 'drinks' },
}

-- buy for owner
local Bestsellers2 = {
    ["water"] = { price = 1, label = "Ab", Categories = 'drinks' },
    ["bread"] = { price = 2.5, label = "Noon", Categories = 'fastfood' },
    ["chocolate"] = { price = 1, label = "Shokolat", Categories = 'fruits' },
    ["cocacola"] = { price = 5, label = "Coca Cola", Categories = 'drinks' },
}

local sellerItems = {
    ["cocacola"] = { price = 5, label = "Coca Cola", Categories = 'drinks' },
    ["fanta"] = { price = 2.5, label = "Fanta", Categories = 'drinks' },
    ["sprite"] = { price = 2.5, label = "Sprite", Categories = 'drinks' },
    ["chocolate"] = { price = 1, label = "Shokolat", Categories = 'fruits' },
    ["sandwitch"] = { price = 10, label = "Sandwich", Categories = 'fastfood' },
    ["bread"] = { price = 2.5, label = "Noon", Categories = 'fastfood' },
    ["cigarette"] = { price = 7.5, label = "Cigar", Categories = 'tools' },
    ["lighter"] = { price = 25, label = "Fandak", Categories = 'tools' },
    ["water"] = { price = 1, label = "Ab", Categories = 'drinks' },
    ["chips"] = { price = 4, label = "Chips", Categories = 'fruits' },
    ["cream"] = { price = 25, label = "Cream", Categories = 'fruits' },
    ["cheese"] = { price = 25, label = "Cheese", Categories = 'fruits' },
    ["flour"] = { price = 15, label = "Flour", Categories = 'fruits' },
    ["egg"] = { price = 10, label = "Egg", Categories = 'fruits' },
    -- ["phone"] = { price = 350, label = "Phone", Categories = 'tools' },
    -- ["radio"] = { price = 250, label = "Radio", Categories = 'tools' },
    -- ["chargingcable"] = { price = 55, label = "Kabel Charge", Categories = 'tools' },
    ["fishingrod"] = { price = 20, label = "Chob Mahi Giri", Categories = 'tools' },
}


MySQL.ready(function()
    local allShops = MySQL.query.await('SELECT * FROM owned_shops')

    for i = 1, #allShops, 1 do
        local shopNumber = allShops[i].number
        local inventory = json.decode(allShops[i].inventory) or {}

        local updatedInventory = {}

        if next(inventory) == nil then
            for itemName, _ in pairs(sellerItems) do
                updatedInventory[itemName] = 0
            end
        else
            for itemName, count in pairs(inventory) do
                if sellerItems[itemName] then
                    updatedInventory[itemName] = count
                end
            end

            for itemName, _ in pairs(sellerItems) do
                if not updatedInventory[itemName] then
                    updatedInventory[itemName] = 0
                end
            end
        end

        shops[shopNumber] = {
            identifier = allShops[i].owner,
            money = allShops[i].money,
            name = allShops[i].name,
            inventory = updatedInventory
        }

        MySQL.update('UPDATE owned_shops SET inventory = @inventory WHERE number = @shopnumber', {
            ['@inventory'] = json.encode(updatedInventory),
            ['@shopnumber'] = shopNumber
        })
    end
end)


RegisterNetEvent('s_market:buyItem')
AddEventHandler('s_market:buyItem', function(item, count, shopNumber, paytype)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local price = 0

    if shops[shopNumber].identifier ~= "government" then
        if not shops[shopNumber].inventory[item] then
            shops[shopNumber].inventory[item] = 0
            MySQL.update('UPDATE owned_shops SET inventory = @inventory WHERE number = @shopnumber', {
                ['@inventory'] = json.encode(shops[shopNumber].inventory),
                ['@shopnumber'] = shopNumber
            })
        end

        if shops[shopNumber].inventory[item] < count then
            TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 },
                'Maghaze Mored Nazar Meghdar Kafi Az Mahsol Mored Nazar Ra Nadard')
            return
        end
        price = items[item].price * count
        if paytype == 'bank' and xPlayer.bank < price then
            TriggerClientEvent('esx:showNotification', src, 'Mablagh Kafi Dar Bank Nadarid!')
            return
        elseif paytype == 'cash' and xPlayer.money < price then
            TriggerClientEvent('esx:showNotification', src, 'Shoma Poul Kafi Nadarid!')
            return
        end

        if not xPlayer.addInventoryItem(item, count) then
            return
        end

        shops[shopNumber].inventory[item] = shops[shopNumber].inventory[item] - count
        if paytype == 'bank' then
            xPlayer.removeBank(price)
        elseif paytype == 'cash' then
            xPlayer.removeMoney(price)
        end
        TriggerClientEvent('s_market:refresharea', src)
        TriggerClientEvent("esx:showNotification", src,
            'Shoma <span style="color: green">$' .. price .. '</span> Kharid Kardid')
        shops[shopNumber].money = shops[shopNumber].money + price
        MySQL.update(
            'UPDATE owned_shops SET `money` = money + @price, inventory = @inventory WHERE number = @shopnumber',
            {
                ['@price'] = price,
                ['@inventory'] = json.encode(shops[shopNumber].inventory),
                ['@shopnumber'] = shopNumber
            })
    else
        price = items[item].price * count
        if paytype == 'bank' and xPlayer.bank < price then
            TriggerClientEvent('esx:showNotification', src, 'Mablagh Kafi Dar Bank Nadarid!')
            return
        elseif paytype == 'cash' and xPlayer.money < price then
            TriggerClientEvent('esx:showNotification', src, 'Shoma Poul Kafi Nadarid!')
            return
        end

        if not xPlayer.addInventoryItem(item, count) then
            return
        end

        if paytype == 'bank' then
            xPlayer.removeBank(price)
        elseif paytype == 'cash' then
            xPlayer.removeMoney(price)
        end
        TriggerClientEvent('s_market:refresharea', src)
        TriggerClientEvent("esx:showNotification", src,
            'Shoma <span style="color: green">$' .. price .. '</span> Kharid Kardid')
    end
end)

ESX.RegisterServerCallback('s_market:depositmoney', function(source, cb, shopNumber)
    local xPlayer = ESX.GetPlayerFromId(source)

    local identifier = xPlayer.identifier
    if shops[shopNumber].identifier == identifier then
        if shops[shopNumber].money >= 1000 then
            local xPlayer = ESX.GetPlayerFromId(source)
            xPlayer.addMoney(shops[shopNumber].money)
            cb(shops[shopNumber].money)
            shops[shopNumber].money = 0

            MySQL.update('UPDATE owned_shops SET `money` = 0 WHERE number = @shopnumber', {
                ['@shopnumber'] = shopNumber
            })
        else
            TriggerClientEvent("esx:showNotification", source, "Hade aghal mablagh bardashtan poul ~g~$1000 ~w~ast!")
            cb(false)
        end
    else
        cb(false)
    end
end)

-- [Show inventory event]
ESX.RegisterServerCallback('s_market:getinventory', function(source, cb, shopNumber)
    local xPlayer = ESX.GetPlayerFromId(source)

    local identifier = xPlayer.identifier
    if shops[shopNumber].identifier == identifier then
        local itemObj = {}
        for k, v in pairs(shops[shopNumber].inventory) do
            itemObj[k] = { label = ESX.GetItemLabel(k), count = v }
        end
        cb(itemObj)
    else
        cb(false)
    end
end)

-- [Get buy prices]
ESX.RegisterServerCallback('s_market:getbuyprices', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)

    local identifier = xPlayer.identifier
    if isOwnerOfAnyShop(identifier) then
        cb({ items = sellerItems, bestsellers = Bestsellers2 })
    else
        cb(false, false)
    end
end)

-- [Get Sell prices]
ESX.RegisterServerCallback('s_market:getShopItemPrices', function(source, cb)
    cb({ items = items, bestsellers = Bestsellers })
end)

-- [Put item in stock]
ESX.RegisterServerCallback('s_market:buyStock', function(source, cb, stock)
    local xPlayer = ESX.GetPlayerFromId(source)

    local identifier = xPlayer.identifier
    if isOwnerOfAnyShop(identifier) then
        local xPlayer = ESX.GetPlayerFromId(source)
        local price = sellerItems[stock.item].price * stock.count

        if xPlayer.money >= price then
            xPlayer.removeMoney(price)
            xPlayer.addInventoryItem(stock.item, stock.count)
            cb({ item = stock.item, count = stock.count, price = price })
        else
            TriggerClientEvent("esx:showNotification", source,
                "~h~You dont have enough money for~g~ " .. sellerItems[stock.item].label .. " ~w~!")
            cb(false)
        end
    else
        cb(false)
    end
end)

-- [Gut stock in items]
ESX.RegisterServerCallback('s_market:putStock', function(source, cb, shopNumber, stock)
    local xPlayer = ESX.GetPlayerFromId(source)

    local identifier = xPlayer.identifier
    if shops[shopNumber].identifier == identifier then
        local xPlayer = ESX.GetPlayerFromId(source)
        local xItem = xPlayer.getInventoryItem(stock.item)
        if xItem.count >= stock.count then
            xPlayer.removeInventoryItem(stock.item, stock.count)
            shops[shopNumber].inventory[stock.item] = shops[shopNumber].inventory[stock.item] + stock.count
            cb({ item = stock.item, count = stock.count })

            MySQL.update('UPDATE owned_shops SET `inventory` = @inventory WHERE number = @shopnumber', {
                ['@shopnumber'] = shopNumber,
                ['@inventory'] = json.encode(shops[shopNumber].inventory)
            })
        else
            TriggerClientEvent("esx:showNotification", source, "~h~You dont have enough of ~g~" .. stock.item .. " ~w~!")
            cb(false)
        end
    else
        cb(false)
    end
end)

TriggerEvent('es:addAdminCommand', 'addshop', 17, function(source, args, user)
        if args[1] and tonumber(args[2]) then
            local shopNumber = tonumber(args[2])
            if shops[shopNumber] then
                local name
                local identifier
                if args[1] == "gov" then
                    name = 'Government'
                    identifier = "government"
                elseif tonumber(args[1]) then
                    if GetPlayerName(tonumber(args[1])) then
                        local xPlayer = ESX.GetPlayerFromId(tonumber(args[1]))
                        name = xPlayer.fullname
                        identifier = xPlayer.identifier
                    else
                        TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
                            " Player Mored Nazar Peyda Nashod")
                    end
                end
                if name and identifier then
                    shops[shopNumber].name = name
                    shops[shopNumber].identifier = identifier
                    TriggerClientEvent('s_market:clChangedata', -1, shopNumber,
                        {
                            name = shops[shopNumber].name,
                            identifier = shops[shopNumber].identifier,
                            id = source
                        })
                    MySQL.update('UPDATE owned_shops SET `owner` = @owner, `name` = @name WHERE number = @shopnumber',
                        {
                            ['@shopnumber'] = shopNumber,
                            ['@owner'] = shops[shopNumber].identifier,
                            ['@name'] = shops[shopNumber].name,
                        })
                    TriggerClientEvent('chat:addMessage', source,
                        { args = { '^1[SYSTEM]', "^0Shop Ba Movafaghiyat Update Shod" } })
                end
            else
                TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
                    " Shop Mored Nazar Vojud Nadard")
            end
        else
            TriggerClientEvent('chat:addMessage', source,
                { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/addshop id shop)" } })
        end
    end, function(source, args, user)
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
    end,
    { help = "Add Shop To Owner", params = { { name = "ID", help = "The ID" }, { name = "Shop", help = "Shop Number" } } })

ESX.RegisterServerCallback('s_market:GetStatus', function(source, cb, shopNumber)
    if shops[shopNumber] then
        cb({
            name = shops[shopNumber].name,
            money = shops[shopNumber].money
        })
    else
        cb(false)
    end
end)

AddEventHandler('esx:playerLoaded', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local ownedShops = {}

    for k, v in pairs(shops) do
        if v.identifier == xPlayer.identifier then
            table.insert(ownedShops, k)
        end
    end

    if ownedShops ~= {} then
        TriggerClientEvent('s_market:passTheShops', source, ownedShops)
    end
end)

function isOwnerOfAnyShop(identifier)
    for k, v in pairs(shops) do
        if v.identifier == identifier then
            return true
        end
    end

    return false
end

function RobShop(shopNumber, money)
    if shops[shopNumber] then
        local robbedMoney = (shops[shopNumber].money * 30) / 100
        if robbedMoney > 40000 then
            shops[shopNumber].money = shops[shopNumber].money - robbedMoney
            MySQL.update('UPDATE owned_shops SET money = money - @remove WHERE number = @shopnumber', {
                ['@remove'] = robbedMoney,
                ['@shopnumber'] = shopNumber
            })
            return robbedMoney
        else
            return 40000
        end
    else
        return 40000
    end
end

exports('RobShop', RobShop)


AddEventHandler('onResourceStart', function(resourceName)
    if (GetCurrentResourceName() == resourceName) then
        Wait(2000)
        local xPlayers = ESX.GetPlayers()
        for i = 1, #xPlayers, 1 do
            local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
            local ownedShops = {}
            for k, v in pairs(shops) do
                if v.identifier == xPlayer.identifier then
                    table.insert(ownedShops, k)
                end
            end
            if ownedShops ~= {} then
                TriggerClientEvent('s_market:passTheShops', xPlayer.source, ownedShops)
            end
        end
    end
end)
