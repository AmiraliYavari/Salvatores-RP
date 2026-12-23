local products = {}

CreateThread(function()
    CreateTableMarket(function()
        SelectTableMarket(function(result)
            products = result
            print("[Place Market] Market Players Successfully Initialized")
        end)
    end)
end)

---------------- GENERAL
RegisterNetEvent('lg_market:Open')
AddEventHandler('lg_market:Open', function()
    local src = source
    TriggerClientEvent("lg_market:OpenMarket", src)
end)

RegisterNetEvent('lg_market:LoadProducts', function()
    local src = source
    local _, total_solds = GetSoldsPlayer(src)
    TriggerClientEvent("lg_market:LoadedProducts", src, products, total_solds)
end)

RegisterNetEvent('lg_market:LoadInventory', function()
    local src = source
    local inventory = GetInventory(src)
    TriggerClientEvent("lg_market:LoadedInventory", src, inventory)
end)

RegisterNetEvent('lg_market:LoadSolds', function()
    local src = source
    local solds, total_solds = GetSoldsPlayer(src)
    TriggerClientEvent("lg_market:LoadedSolds", src, solds, total_solds)
end)

RegisterNetEvent('lg_market:LoadMyAds', function()
    local src = source
    local myads = GetAnnouncementsPlayer(src)
    TriggerClientEvent("lg_market:LoadedMyAds", src, myads)
end)

RegisterNetEvent('lg_market:SellProduct', function(data)
    local src = source
    local identifier = GetIdentifier(src)
    local owner = GetName(src)
    local item = data.product
    local amount = data.amount
    local is_anonymous = data.anonymous

    if is_anonymous then
        owner = Translate.TR_ANONYMOUS
    end

    if IsItemBlackList(item.name) then
        TriggerClientEvent("lg_market:Error", src, Translate.TR_CANT_ITEM)
        return
    end

    if not HasItem(src, item.name, amount) then
        ShowNotification(src, Translate.TR_DONT_HAVE_ITEM)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_DONT_HAVE_ITEM)
        return
    end

    if amount <= 0 then
        ShowNotification(src, Translate.TR_DONT_HAVE_ITEM)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_DONT_HAVE_ITEM)
        return
    end

    if item.price < 0 then
        ShowNotification(src, Translate.TR_DONT_HAVE_MONEY)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_DONT_HAVE_MONEY)
        return
    end

    RemoveMoney(src, fee)
    RemoveInventoryItem(src, item.name, amount)

    InsertTableMarket(item.name, item.label, amount, item.weight, item.price, 0, owner, identifier, function(insertId)
        table.insert(products, {
            id = insertId,
            name = item.name,
            label = item.label,
            amount = amount,
            weight = item.weight,
            price = item.price,
            solds = 0,
            owner = owner,
            identifier = identifier,
        })

        ShowNotification(src, Translate.TR_ADVERTISE_SUCCESSFULL)
        TriggerClientEvent("lg_market:FinishedTransaction", src)
    end)

    local message = Translate.TR_DISCORD_AD_ITEM .. "\n"
    message = message .. Translate.TR_DISCORD_PLAYER .. ": " .. GetName(src) .. '\n'
    message = message .. Translate.TR_DISCORD_IDENTIFIER .. ": " .. identifier .. '\n'
    message = message .. Translate.TR_DISCORD_ITEM .. ": " .. item.label .. '\n'
    message = message .. Translate.TR_DISCORD_AMOUNT .. ": " .. amount .. '\n'
    message = message .. Translate.TR_DISCORD_VALUE .. ": " .. item.price .. '\n'
    sendWebhook(message)
end)

RegisterNetEvent('lg_market:BuyProduct', function(data)
    local src = source
    local identifier = GetIdentifier(src)
    local name = GetName(src)
    local item = data.product
    local amount = data.amount
    local real_item = GetProduct(item.id)

    if not real_item then
        ShowNotification(src, Translate.TR_NO_SALE)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_NO_SALE)
        return
    end

    if amount <= 0 then
        ShowNotification(src, Translate.TR_NO_SALE)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_NO_SALE)
        return
    end

    if amount > real_item.amount then
        ShowNotification(src, Translate.TR_NOT_AMOUNT)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_NOT_AMOUNT)
        return
    end

    if real_item.identifier == identifier then
        ShowNotification(src, Translate.TR_CANT_OWNER)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_CANT_OWNER)
        return
    end


    if not CanCarryItem(src, real_item.name, amount) then
        ShowNotification(src, Translate.TR_CANT_CARRY_ITEM)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_CANT_CARRY_ITEM)
        return
    end

    local money = GetMoney(src)
    local value = math.floor((item.price * amount) + (item.price * amount * Config.Config_General.application_fee))
    if value > money or value < 0 then
        ShowNotification(src, Translate.TR_DONT_HAVE_MONEY)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_DONT_HAVE_MONEY)
        return
    end

    real_item.amount = real_item.amount - amount
    real_item.solds = real_item.solds + amount

    RemoveMoney(src, value)
    AddInventoryItem(src, item.name, amount)

    UpdateTableMarket(real_item.id, real_item.amount, real_item.solds, function()
        ShowNotification(src, Translate.TR_BUY_SUCCESSFULL)
        TriggerClientEvent("lg_market:FinishedTransaction", src)
        local seller_src = GetSourceByIdentifier(real_item.identifier)
        if seller_src then
            ShowNotification(seller_src, real_item.label .. " x" .. amount .. " " .. Translate.TR_SELL_SUCCESSFULL)
        end
    end)

    local message = Translate.TR_DISCORD_BUY_ITEM .. "\n"
    message = message .. Translate.TR_DISCORD_PLAYER .. ": " .. name .. '\n'
    message = message .. Translate.TR_DISCORD_IDENTIFIER .. ": " .. identifier .. '\n'
    message = message .. Translate.TR_DISCORD_OWNER .. ": " .. real_item.owner .. '\n'
    message = message .. Translate.TR_DISCORD_IDENTIFIER .. ": " .. real_item.identifier .. '\n'
    message = message .. Translate.TR_DISCORD_ITEM .. ": " .. real_item.label .. '\n'
    message = message .. Translate.TR_DISCORD_AMOUNT .. ": " .. amount .. '\n'
    message = message .. Translate.TR_DISCORD_VALUE .. ": " .. value .. '\n'
    sendWebhook(message)
end)

RegisterNetEvent('lg_market:ReceiveItem', function(data)
    local src = source
    local identifier = GetIdentifier(src)
    local item = data.product
    local real_item, index_array = GetProduct(item.id)

    if not real_item then
        ShowNotification(src, Translate.TR_NO_EXIST)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_NO_EXIST)
        return
    end

    if real_item.identifier ~= identifier then
        ShowNotification(src, Translate.TR_NOT_OWNER)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_NOT_OWNER)
        return
    end

    local value = real_item.price * real_item.solds
    local bkp_solds = real_item.solds
    real_item.solds = 0

    AddMoney(src, value)

    if real_item.amount == 0 then
        DeleteTableMarket(real_item.id, function()
            ShowNotification(src, Translate.TR_RECEIVED_SUCCESSFULL)
            TriggerClientEvent("lg_market:FinishedTransaction", src)
        end)
        table.remove(products, index_array)
    else
        UpdateTableMarket(real_item.id, real_item.amount, real_item.solds, function()
            ShowNotification(src, Translate.TR_RECEIVED_SUCCESSFULL)
            TriggerClientEvent("lg_market:FinishedTransaction", src)
        end)
    end

    local message = Translate.TR_DISCORD_RECEIVE_ITEM .. "\n"
    message = message .. Translate.TR_DISCORD_PLAYER .. ": " .. real_item.owner .. '\n'
    message = message .. Translate.TR_DISCORD_IDENTIFIER .. ": " .. real_item.identifier .. '\n'
    message = message .. Translate.TR_DISCORD_ITEM .. ": " .. real_item.label .. '\n'
    message = message .. Translate.TR_DISCORD_AMOUNT .. ": " .. bkp_solds .. '\n'
    message = message .. Translate.TR_DISCORD_VALUE .. ": " .. value .. '\n'
    sendWebhook(message)
end)

RegisterNetEvent('lg_market:RemoveItem', function(data)
    local src = source
    local identifier = GetIdentifier(src)
    local item = data.product
    local real_item, index_array = GetProduct(item.id)

    if not real_item or real_item.amount <= 0 then
        ShowNotification(src, Translate.TR_NO_EXIST)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_NO_EXIST)
        return
    end

    if real_item.identifier ~= identifier then
        ShowNotification(src, Translate.TR_NOT_OWNER)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_NOT_OWNER)
        return
    end


    if not CanCarryItem(src, real_item.name, real_item.amount) then
        ShowNotification(src, Translate.TR_CANT_CARRY_ITEM)
        TriggerClientEvent("lg_market:Error", src, Translate.TR_CANT_CARRY_ITEM)
        return
    end

    AddInventoryItem(src, real_item.name, real_item.amount)
    local bkp_amount = real_item.amount
    real_item.amount = 0

    if real_item.amount == 0 and real_item.solds == 0 then
        DeleteTableMarket(real_item.id, function()
            ShowNotification(src, Translate.TR_REMOVE_SUCCESSFULL)
            TriggerClientEvent("lg_market:FinishedTransaction", src)
        end)
        table.remove(products, index_array)
    else
        UpdateTableMarket(real_item.id, real_item.amount, real_item.solds, function()
            ShowNotification(src, Translate.TR_REMOVE_SUCCESSFULL)
            TriggerClientEvent("lg_market:FinishedTransaction", src)
        end)
    end

    local message = Translate.TR_DISCORD_REMOVE_ITEM .. "\n"
    message = message .. Translate.TR_DISCORD_PLAYER .. ": " .. real_item.owner .. '\n'
    message = message .. Translate.TR_DISCORD_IDENTIFIER .. ": " .. real_item.identifier .. '\n'
    message = message .. Translate.TR_DISCORD_ITEM .. ": " .. real_item.label .. '\n'
    message = message .. Translate.TR_DISCORD_AMOUNT .. ": " .. bkp_amount .. '\n'
    sendWebhook(message)
end)

function GetSourceByIdentifier(identifier)
    for i, k in pairs(GetPlayers()) do
        local player_identifier = GetIdentifier(tonumber(k))
        if player_identifier == identifier then
            return k
        end
    end
    return nil
end

function IsItemBlackList(name)
    for i, k in pairs(Config.BlacklistItems) do
        if k == name then
            return true
        end
    end
    return false
end

function GetSoldsPlayer(source)
    local identifier = GetIdentifier(source)
    local solds = {}
    local value = 0

    for i, k in pairs(products) do
        if k.identifier == identifier and k.solds > 0 then
            table.insert(solds, k)
            value = value + (k.price * k.solds)
        end
    end

    return solds, value
end

function GetAnnouncementsPlayer(source)
    local identifier = GetIdentifier(source)
    local advertises = {}

    for i, k in pairs(products) do
        if k.identifier == identifier and k.amount > 0 then
            table.insert(advertises, k)
        end
    end

    return advertises
end

function GetProduct(id)
    for i, k in pairs(products) do
        if k.id == id then
            return k, i
        end
    end
    return nil
end

function HasAdvertisedItem(source, name)
    local identifier = GetIdentifier(source)
    for i, k in pairs(products) do
        if k.identifier == identifier and k.name == name then
            return true
        end
    end
    return false
end

function HasItem(source, name, amount)
    if exports['s_inventory']:HasItem(source, name, amount) then
        return true
    end
    return false
end

--------------- DISCORD

function sendWebhook(message)
    local send = {
        {
            ["color"] = WEBHOOK.COLOR,
            ["title"] = WEBHOOK.DISCORD_TITLE,

            ['thumbnail'] = {
                ['url'] = WEBHOOK.SIMBOL_IMG,
                ['height'] = WEBHOOK.HEIGHT_SIMBOL,
                ['width'] = WEBHOOK.WIDTH_SIMBOL
            },
            ["description"] = message,
            ["footer"] = {
                ["text"] = WEBHOOK.DISCORD_FOOTER,
                ['icon_url'] = WEBHOOK.DISCORD_FOOTER_IMG
            },
        }
    }
    PerformHttpRequest(WEBHOOK.DISCORD_URL, function(err, text, headers) end, 'POST',
        json.encode({ username = WEBHOOK.DISCORD_NAME, embeds = send, avatar_url = WEBHOOK.DISCORD_AVATAR }),
        { ['Content-Type'] = 'application/json' })
end
