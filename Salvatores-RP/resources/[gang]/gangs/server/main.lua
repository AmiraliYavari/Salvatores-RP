ESX = nil
local cuffTime = {}
local uncuffTime = {}
TriggerEvent(Config.ESX, function(obj) ESX = obj end)
-------------------------
----- ADMIN CMD
-------------------------

function IsPlayerCanOpenPanel(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= Config.permission or ESX.GangA[xPlayer.identifier] then
        return true
    else
        return false
    end
end

RegisterCommand(Config.OPENPANELCMD, function(source, args)
    if IsPlayerCanOpenPanel(source) then
        local AdminInfo = {
            Name = GetAdminName(source),
            Rank = GetAdminRank(source),
            Profile = GetAvatar(source),
        }
        TriggerClientEvent('For5M:OpenPanel', source, AdminInfo)
    end
end)

RegisterCommand(Config.ADDXPCMD, function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= Config.permission or ESX.GangA[xPlayer.identifier] then
        if args[1] and tonumber(args[2]) then
            TriggerEvent('For5M:AddGangXP', tonumber(args[2]), args[1])
        end
    end
end)

RegisterCommand(Config.REMOVEXPCMD, function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= Config.permission or ESX.GangA[xPlayer.identifier] then
        if args[1] and tonumber(args[2]) and Gangs[args[1]] and args[3] then
            local msg = table.concat(args, " ", 3)
            TriggerEvent('For5M:RemoveGangXP', tonumber(args[2]), args[1], msg)
        end
    end
end)

function GetAvatar(user)
    -- local url = ''
    -- local steamhex
    -- for _, id in ipairs(GetPlayerIdentifiers(user)) do
    --     if string.match(id, "steam:") then
    --         steamhex = id
    --         break
    --     end
    -- end
    -- if not steamhex then
    --     return Config.DefaultAvatar
    -- end
    -- local steamhex2 = tonumber(steamhex:gsub("steam:", ""), 16)
    -- local steamkey = Config.SteamWebApiKey
    -- local steamid = string.format("https://api.steampowered.com/ISteamUser/GetPlayerSummaries/v0002/?key=%s&steamids=%s",steamkey, tostring(steamhex2))
    -- steamid = GetInfoFromSteam(steamid)
    -- if steamid and type(steamid) == "table" and steamid.code == 200 then
    --     url = json.decode(steamid.data).response.players[1].avatarfull
    --     return url
    -- end
    return Config.DefaultAvatar
end

function GetInfoFromSteam(web)
    local data = nil
    local jsondata = {}
    PerformHttpRequest(web, function(errorCode, resultData, resultHeaders)
        data = { data = resultData, code = errorCode, headers = resultHeaders }
    end, "GET", #jsondata > 0 and json.encode(jsondata) or "", { ["Content-Type"] = "application/json" })
    local t = GetGameTimer()
    while data == nil and GetGameTimer() - t <= 5000 do
        Wait(10)
    end
    return data
end

Citizen.CreateThread(function()
    ESX.RegisterServerCallback('For5mG-garage:getvehiclebyplate', function(source, cb, plate)
        local src     = source
        local xPlayer = ESX.GetPlayerFromId(src)
        local gang    = xPlayer.gang.name
        local vehicle = ExecuteSql("SELECT `vehicle` FROM `owned_vehicles` WHERE `plate` = '" .. plate .. "' AND `owner` = '" .. gang .. "'")

        if vehicle[1] then
            cb(true)
        else
            cb(false)
        end
    end)
end)


RegisterServerEvent('For5M:SendLog')
AddEventHandler('For5M:SendLog', function(source, category, Text)
    local identifierlist = ExtractIdentifiers(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local data = {}
    data.playerid = source
    data.identifier = identifierlist.steam
    data.discord = identifierlist.discord
    data.category = category
    data.Text = Text
    data.gang = xPlayer.gang.name
    data.IconURL = Gangs[xPlayer.gang.name].logo
    data.Webhook = Gangs[xPlayer.gang.name].webhook
    SendLog(data)
end)
function SendLog(data)
    local color = '65352'
    local category = data.category
    local DiscordStart = data.Webhook
    local connect = {
        {
            ["color"] = color,
            ["title"] = category,
            ["description"] = '**Action:** ' ..
                data.Text ..
                '\n\n**ID:** ' .. data.playerid .. '\n**Identifier:** ' .. data.identifier .. '\n**Discord:** ' ..
                data.discord,
            ["footer"] = {
                ["text"] = data.gang .. ' - Logs',
                ["icon_url"] = data.IconURL,
            },
        }
    }
    PerformHttpRequest(DiscordStart, function(err, text, headers) end, 'POST',
        json.encode({ username = "Salvatores RP", embeds = connect }), { ['Content-Type'] = 'application/json' })
end

-------------------------- IDENTIFIERS

function ExtractIdentifiers(id)
    local identifiers = {
        steam = "",
        ip = "",
        discord = "",
        license = "",
        xbl = "",
        live = ""
    }

    for i = 0, GetNumPlayerIdentifiers(id) - 1 do
        local playerID = GetPlayerIdentifier(id, i)

        if string.find(playerID, "steam") then
            identifiers.steam = playerID
        elseif string.find(playerID, "ip") then
            identifiers.ip = playerID
        elseif string.find(playerID, "discord") then
            identifiers.discord = playerID
        elseif string.find(playerID, "license") then
            identifiers.license = playerID
        elseif string.find(playerID, "xbl") then
            identifiers.xbl = playerID
        elseif string.find(playerID, "live") then
            identifiers.live = playerID
        end
    end

    return identifiers
end

function ExecuteSql(query)
    local IsBusy = true
    local result = nil
    if MySQL == nil then
        exports.oxmysql:execute(query, function(data)
            result = data
            IsBusy = false
        end)
    else
        MySQL.query(query, {}, function(data)
            result = data
            IsBusy = false
        end)
    end
    while IsBusy do
        Citizen.Wait(0)
    end
    return result
end
