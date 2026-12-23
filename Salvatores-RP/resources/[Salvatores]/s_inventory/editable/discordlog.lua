DiscordWebhook = {
    ['trunk']            = "http://log.slvcollective.ir/api/webhook/",
    ['glovebox']         = "http://log.slvcollective.ir/api/webhook/",
    ['stash']            = "http://log.slvcollective.ir/api/webhook/",
    ['drop']             = "http://log.slvcollective.ir/api/webhook/",
    ['give']             = "http://log.slvcollective.ir/api/webhook/",
    ['additem']          = "http://log.slvcollective.ir/api/webhook/",
    ['player']           = "http://log.slvcollective.ir/api/webhook/",
    ['shop']             = "http://log.slvcollective.ir/api/webhook/",
    ['cheater']          = "http://log.slvcollective.ir/api/webhook/",
    ['checkserveritems'] = "http://log.slvcollective.ir/api/webhook/",
    ['duplicateitems']   = "http://log.slvcollective.ir/api/webhook/"
}

local Colors = {
    ['default'] = 14423100,
    ['blue'] = 255,
    ['red'] = 16711680,
    ['green'] = 65280,
    ['white'] = 16777215,
    ['black'] = 0,
    ['orange'] = 16744192,
    ['yellow'] = 16776960,
    ['pink'] = 16761035,
    ["lightgreen"] = 65309,
}

RegisterNetEvent('codem-inventory:CreateLog', function(title, color, message, source, webhooktype)
    if not Config.UseDiscordWebhooks then return end
    local logQueue = {}
    if not webhooktype then webhooktype = "additem" end
    local webHook = DiscordWebhook[webhooktype]
    if not source then source = "Unknown" end
    local info = message.info and message.info.series or nil
    local description = ""
    if message and info then
        description = "Player: **" .. message.playername .. "**\n"
        description = description .. "Item: **" .. message.itemname .. "**\n"
        description = description .. "Amount: **" .. message.amount .. "**\n"
        description = description .. "Action : **" .. message.reason .. "**\n"
        description = description .. "Series : **" .. info .. "**\n"
    else
        description = "Player: **" .. message.playername .. "**\n"
        description = description .. "Item: **" .. message.itemname .. "**\n"
        description = description .. "Amount: **" .. message.amount .. "**\n"
        description = description .. "Action : **" .. message.reason .. "**\n"
    end

    local embedData = {
        {
            ['title'] = title or "Envanter Log",
            ['color'] = Colors[color] or Colors['default'] or 14423100,
            ['footer'] = {
                ['text'] = os.date('%Y-%m-%d %H:%M:%S') or false,
            },
            ['description'] = description,
            ['author'] = {
                ['name'] = 'Salvatores Inventory Logs',
                ['icon_url'] = 'https://s6.uupload.ir/files/salva_1ctr.png',
            },
        }
    }
    logQueue = { webhook = webHook, data = embedData }
    local postData = { username = 'fcqvgwdbkjals128e7dasdadkqpow7e91267et', embeds = embedData }
    PerformHttpRequest(webHook, function(err, text, headers) end, 'POST', json.encode(postData),
        { ['Content-Type'] = 'application/json' })
end)


RegisterNetEvent('codem-inventory:cheaterlogs', function(logdata)
    local description = ""


    description = "Oyuncu: **" .. logdata.playername .. "**\n"
    description = description .. "Event: **" .. logdata.event .. "**\n"
    local embedData = {
        {
            ['title'] = "Cheater Log",
            ['color'] = 14423100,
            ['footer'] = {
                ['text'] = os.date('%Y-%m-%d %H:%M:%S') or false,
            },
            ['description'] = description,
            ['author'] = {
                ['name'] = 'Salvatores Inventory Logs',
                ['icon_url'] = 'https://s6.uupload.ir/files/salva_1ctr.png',
            },
        }
    }
    local postData = { username = 'Salvatores Inventory Log', embeds = embedData }
    PerformHttpRequest(DiscordWebhook['cheater'], function(err, text, headers) end, 'POST', json.encode(postData),
        { ['Content-Type'] = 'application/json' })
end)
