ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
local JoinCoolDown = {}
local BannedAlready = false
local BannedAlready2 = false
local isBypassing = false
local isBypassing2 = false
local DatabaseStuff = {}
local BannedAccounts = {}

AddEventHandler('esx:playerLoaded', function(source)
    local source = source
    local Steam = "NONE"
    local Lice = "NONE"
    local Live = "NONE"
    local Xbox = "NONE"
    local Discord = "NONE"
    local IP = "NONE"
    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("steam:")) == "steam:" then
            Steam = v
        elseif string.sub(v, 1, string.len("license:")) == "license:" then
            Lice = v
        elseif string.sub(v, 1, string.len("live:")) == "live:" then
            Live = v
        elseif string.sub(v, 1, string.len("xbl:")) == "xbl:" then
            Xbox = v
        elseif string.sub(v, 1, string.len("discord:")) == "discord:" then
            Discord = v
        elseif string.sub(v, 1, string.len("ip:")) == "ip:" then
            IP = v
        end
    end
    if GetNumPlayerTokens(source) == 0 or GetNumPlayerTokens(source) == nil or GetNumPlayerTokens(source) < 0 or GetNumPlayerTokens(source) == "null" or GetNumPlayerTokens(source) == "**Invalid**" or not GetNumPlayerTokens(source) then
        DiscordLog(source, "Player Token Numbers Are Unknown")
        DropPlayer(source, "BanSystem: \n There Is A Problem Retrieving Your VMP Information \n Please Restart VMP")
        return
    end
    for a, b in pairs(BannedAccounts) do
        for c, d in pairs(b) do
            for e, f in pairs(json.decode(d.Tokens)) do
                for g = 0, GetNumPlayerTokens(source) - 1 do
                    if GetPlayerToken(source, g) == f or d.License == tostring(Lice) or d.Live == tostring(Live) or d.Xbox == tostring(Xbox) or d.Discord == tostring(Discord) or d.IP == tostring(IP) or d.Steam == tostring(Steam) then
                        if os.time() < tonumber(d.Expire) then
                            BannedAlready2 = true
                            if d.Steam ~= tostring(Steam) then
                                isBypassing2 = true
                            end
                            break
                        else
                            CreateUnbanThread(tostring(d.Steam))
                            break
                        end
                    end
                end
            end
        end
    end
    if BannedAlready2 then
        BannedAlready2 = false
        DiscordLog(source, "Tried To Join But He/She Is Banned (Kicked From Server When Loaded Into Server(Was Banned))")
        DropPlayer(source, "kick Reason: You Were Banned From Server")
    end
    if isBypassing2 then
        isBypassing2 = false
        DiscordLog(source, "Tried To Join Using Bypass Method (Changed Steam Hex(New Account Banned When Loaded To Server))")
        BanNewAccount(tonumber(source), "Tried To Bypass BanSystem", os.time() + (300 * 86400))
        DropPlayer(source, "kick Reason: You Were Banned From Server")
    end
end)

AddEventHandler('Initiate:BanSql', function(hex, id, reason, name, day, xAdmin)
    local time
    if tonumber(day) == 0 then
        time = 9999
    else
        time = day
    end
    MySQL.Async.execute(
        'UPDATE banlist SET Reason = @Reason, isBanned = @isBanned, Expire = @Expire, Admin = @Admin WHERE Steam = @Steam',
        {
            ['@isBanned'] = 1,
            ['@Reason'] = reason,
            ['@Steam'] = hex,
            ['@Expire'] = os.time() + (time * 86400),
            ['@Admin'] = xAdmin or 'Console'
        })
    TriggerClientEvent('chat:addMessage', -1, {
        template =
        '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 131, 0, 0.4); border-radius: 3px;"><i class="fas fa-exclamation-triangle"></i> [Punishment]<br>  {1}</div>',
        args = { name, '^1' .. name .. ' ^0Banned, Reason: ^1' .. reason .. " ^0Duration: ^1" .. time .. " ^0 Days." }
    })
    DiscordLog(id, 'Ban Player To Server Be Dalil '..reason)
    DropPlayer(id, 'You Were Banned: ' .. reason)
    SetTimeout(5000, function()
        ReloadBans()
    end)
end)

AddEventHandler('TargetPlayerIsOffline', function(hex, reason, xAdmin, day)
    local Ttime
    if tonumber(day) == 0 then
        Ttime = 999
    else
        Ttime = day
    end
    MySQL.Async.fetchAll('SELECT Steam FROM banlist WHERE Steam = @Steam',
        {
            ['@Steam'] = hex
        }, function(data)
            if data[1] then
                MySQL.Async.execute(
                    'UPDATE banlist SET Reason = @Reason, isBanned = @isBanned, Expire = @Expire, Admin = @Admin WHERE Steam = @Steam',
                    {
                        ['@isBanned'] = 1,
                        ['@Reason'] = reason,
                        ['@Steam'] = hex,
                        ['@Expire'] = os.time() + (Ttime * 86400),
                        ['@Admin'] = GetPlayerName(xAdmin) or 'Console'
                    })
                TriggerClientEvent('chat:addMessage', -1, {
                    template =
                    '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 131, 0, 0.4); border-radius: 3px;"><i class="fas fa-exclamation-triangle"></i> [Punishment]<br>  {1}</div>',
                    args = { hex, '^1' .. hex .. ' ^0Banned, Reason: ^1' .. reason .. " ^0Duration: ^1" .. Ttime .. " ^0 Days." }
                })
                local xPlayer = ESX.GetPlayerFromIdentifier(hex)
                if xPlayer then
                    DropPlayer(xPlayer.source, 'You Were Banned: ' .. reason)
                end
                SetTimeout(5000, function()
                    ReloadBans()
                end)
            else
                TriggerClientEvent('chatMessage', xAdmin, "[Database]", { 255, 0, 0 },
                    " ^0SteamHex Vared Shode Eshtebah Hast")
            end
        end)
end)

AddEventHandler('playerConnecting', function(name, setKickReason)
    local source = source
    local Steam = "NONE"
    local Lice = "NONE"
    local Live = "NONE"
    local Xbox = "NONE"
    local Discord = "NONE"
    local IP = "NONE"
    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("steam:")) == "steam:" then
            Steam = v
        elseif string.sub(v, 1, string.len("license:")) == "license:" then
            Lice = v
        elseif string.sub(v, 1, string.len("live:")) == "live:" then
            Live = v
        elseif string.sub(v, 1, string.len("xbl:")) == "xbl:" then
            Xbox = v
        elseif string.sub(v, 1, string.len("discord:")) == "discord:" then
            Discord = v
        elseif string.sub(v, 1, string.len("ip:")) == "ip:" then
            IP = v
        end
    end

    -- if (Steam == nil or Lice == nil or Steam == "" or Lice == "" or Steam == "NONE" or Lice == "NONE") then
    --     setKickReason("\n \n BanSystem: \n Your Steam App Is Not Opened, First Open Steam App. \n Restart VMP")
    --     CancelEvent()
    --     return
    -- end

    if GetNumPlayerTokens(source) == 0 or GetNumPlayerTokens(source) == nil or GetNumPlayerTokens(source) < 0 or GetNumPlayerTokens(source) == "null" or GetNumPlayerTokens(source) == "**Invalid**" or not GetNumPlayerTokens(source) then
        DiscordLog(source, "Max Token Numbers Are nil")
        setKickReason("\n \n BanSystem: \n There Is A Problem Retrieving Your VMP Information \n Please Restart VMP")
        CancelEvent()
        return
    end

    -- if JoinCoolDown[Steam] == nil then
    --     JoinCoolDown[Steam] = os.time()
    -- elseif os.time() - JoinCoolDown[Steam] < 15 then
    --     setKickReason("\n \n ErrorCode : #12\n \n Don't Spam The Connect Button")
    --     CancelEvent()
    --     return
    -- else
    --     JoinCoolDown[Steam] = nil
    -- end

    for a, b in pairs(BannedAccounts) do
        for c, d in pairs(b) do
            for e, f in pairs(json.decode(d.Tokens)) do
                for g = 0, GetNumPlayerTokens(source) - 1 do
                    if GetPlayerToken(source, g) == f or d.License == tostring(Lice) or d.Live == tostring(Live) or d.Xbox == tostring(Xbox) or d.Discord == tostring(Discord) or d.IP == tostring(IP) or d.Steam == tostring(Steam) then
                        if os.time() < tonumber(d.Expire) then
                            BannedAlready = true
                            if d.Steam ~= tostring(Steam) then
                                isBypassing = true
                            end
                            setKickReason("\n \nShoma Az Server Ban Shodid: \n Ban ID: #" .. d.ID ..
                                "\n Reason: " .. d.Reason ..
                                "\n Tavasot: " .. d.Admin ..
                                "\n Expiration: You Have Been Banned For #" ..
                                math.floor(((tonumber(d.Expire) - os.time()) / 86400)) .. " Day(s)! \nHWID: " .. f)
                            CancelEvent()
                            break
                        else
                            CreateUnbanThread(tostring(d.Steam))
                            break
                        end
                    end
                end
            end
        end
    end
    if not BannedAlready and not isBypassing then
        InitiateDatabase(tonumber(source))
    end
    if BannedAlready then
        BannedAlready = false
        DiscordLog(source, "Tried To Join But He/She Is Banned (Rejected From Joining Before Loading Into Server)")
    end
    if isBypassing then
        isBypassing = false
        DiscordLog(source,
            "Tried To Join Using Bypass Method (Changed Steam Hex(New Account Banned Before Loading Into Server))")
        BanNewAccount(tonumber(source), "Tried To Bypass BanSystem", os.time() + (300 * 86400))
    end
end)

function CreateUnbanThread(Steam)
    MySQL.Async.fetchAll('SELECT Steam FROM banlist WHERE Steam = @Steam',
        {
            ['@Steam'] = Steam
        }, function(data)
            if data[1] then
                MySQL.Async.execute(
                    'UPDATE banlist SET Reason = @Reason, isBanned = @isBanned, Expire = @Expire, Admin = @Admin WHERE Steam = @Steam',
                    {
                        ['@isBanned'] = 0,
                        ['@Reason'] = "",
                        ['@Steam'] = Steam,
                        ['@Expire'] = 0,
                        ['@Admin'] = 'Unknown'
                    })
                SetTimeout(5000, function()
                    ReloadBans()
                end)
            end
        end)
end

function InitiateDatabase(source)
    local source = source
    local ST = "None"
    local LC = "None"
    local LV = "None"
    local XB = "None"
    local DS = "None"
    local IiP = "None"
    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("steam:")) == "steam:" then
            ST = v
        elseif string.sub(v, 1, string.len("license:")) == "license:" then
            LC = v
        elseif string.sub(v, 1, string.len("live:")) == "live:" then
            LV = v
        elseif string.sub(v, 1, string.len("xbl:")) == "xbl:" then
            Xbox = v
        elseif string.sub(v, 1, string.len("discord:")) == "discord:" then
            DS = v
        elseif string.sub(v, 1, string.len("ip:")) == "ip:" then
            IiP = v
        end
    end
    if ST == "None" then
        print(source .. " Failed To Create User")
        return
    end
    DatabaseStuff[ST] = {}
    for i = 0, GetNumPlayerTokens(source) - 1 do
        table.insert(DatabaseStuff[ST], GetPlayerToken(source, i))
    end
    MySQL.Async.fetchAll('SELECT * FROM banlist WHERE Steam = @Steam',
        {
            ['@Steam'] = ST
        }, function(data)
            if data[1] == nil then
                MySQL.Async.execute(
                    'INSERT INTO banlist (Steam, License, Tokens, Discord, IP, Xbox, Live, Reason, Expire, isBanned, Admin) VALUES (@Steam, @License, @Tokens, @Discord, @IP, @Xbox, @Live, @Reason, @Expire, @isBanned, @Admin)',
                    {
                        ['@Steam'] = ST,
                        ['@License'] = LC,
                        ['@Discord'] = DS,
                        ['@Xbox'] = XB,
                        ['@IP'] = IiP,
                        ['@Live'] = LV,
                        ['@Reason'] = "",
                        ['@Tokens'] = json.encode(DatabaseStuff[ST]),
                        ['@Expire'] = 0,
                        ['@isBanned'] = 0,
                        ['@Admin'] = 'Unknown'
                    })
                DatabaseStuff[ST] = nil
            end
        end)
end

function BanNewAccount(source, Reason, Time)
    local source = source
    local ST = "None"
    local LC = "None"
    local LV = "None"
    local XB = "None"
    local DS = "None"
    local IiP = "None"
    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("steam:")) == "steam:" then
            ST = v
        elseif string.sub(v, 1, string.len("license:")) == "license:" then
            LC = v
        elseif string.sub(v, 1, string.len("live:")) == "live:" then
            LV = v
        elseif string.sub(v, 1, string.len("xbl:")) == "xbl:" then
            Xbox = v
        elseif string.sub(v, 1, string.len("discord:")) == "discord:" then
            DS = v
        elseif string.sub(v, 1, string.len("ip:")) == "ip:" then
            IiP = v
        end
    end
    if ST == "None" then
        print(source .. " Failed To Create User")
        return
    end
    DatabaseStuff[ST] = {}
    for i = 0, GetNumPlayerTokens(source) - 1 do
        table.insert(DatabaseStuff[ST], GetPlayerToken(source, i))
    end
    MySQL.Async.fetchAll('SELECT * FROM banlist WHERE Steam = @Steam',
        {
            ['@Steam'] = ST

        }, function(data)
            if data[1] == nil then
                MySQL.Async.execute(
                    'INSERT INTO banlist (Steam, License, Tokens, Discord, IP, Xbox, Live, Reason, Expire, isBanned, Admin) VALUES (@Steam, @License, @Tokens, @Discord, @IP, @Xbox, @Live, @Reason, @Expire, @isBanned, @Admin)',
                    {
                        ['@Steam'] = ST,
                        ['@License'] = LC,
                        ['@Discord'] = DS,
                        ['@Xbox'] = XB,
                        ['@IP'] = IiP,
                        ['@Live'] = LV,
                        ['@Reason'] = Reason,
                        ['@Tokens'] = json.encode(DatabaseStuff[ST]),
                        ['@Expire'] = Time,
                        ['@isBanned'] = 1,
                        ['@Admin'] = 'SYSTEM'
                    })
                DatabaseStuff[ST] = nil
                SetTimeout(5000, function()
                    ReloadBans()
                end)
            end
        end)
end

-- RegisterCommand('ban', function(source, args)
--     local xPlayer = ESX.GetPlayerFromId(source)
--     local target = tonumber(args[1])
--     if IsPlayerAllowedToBan(source) or source == 0 then
--         if args[1] and tonumber(args[2]) and tostring(args[3]) then
--             if tonumber(args[1]) then
--                 if GetPlayerName(target) then
--                     for k, v in ipairs(GetPlayerIdentifiers(target)) do
--                         if string.sub(v, 1, string.len("steam:")) == "steam:" then
--                             Hex = v
--                         end
--                     end
--                     TriggerEvent('Initiate:BanSql', Hex, tonumber(target), table.concat(args, " ", 3),
--                         GetPlayerName(target), tonumber(args[2]), GetPlayerName(xPlayer.source))
--                 else
--                     TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
--                         " ^0Player Mored Nazar Peyda Nashod")
--                 end
--             else
--                 if string.find(args[1], "steam:") ~= nil then
--                     TriggerEvent('TargetPlayerIsOffline', args[1], table.concat(args, " ", 3), tonumber(xPlayer.source),
--                         tonumber(args[2]))
--                 else
--                     TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
--                         " ^0Incorrect Steam Hex.")
--                 end
--             end
--         else
--             TriggerClientEvent('chat:addMessage', source,
--                 { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/ban id days reason)" } })
--         end
--     else
--         if source ~= 0 then
--             TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^0Insufficient Permissions")
--         end
--     end
-- end)

local function ban(source, hex, days, resaon)
	if string.find(hex, "steam:") ~= nil then
		TriggerEvent('TargetPlayerIsOffline', hex, resaon, source, days)
	elseif string.find(hex, "licenseauth:") ~= nil then
		MySQL.Async.execute("UPDATE users_auth SET isBanned = 1 WHERE license = @license", { ["@license"] = hex }, function(rows)
			if rows > 0 then
				local xPlayer = ESX.GetPlayerFromIdentifier(hex)
				if xPlayer then
                    DiscordLog(xPlayer.source, resaon)
                    Wait(100)
					DropPlayer(xPlayer.source, 'You Were Banned: ' .. resaon)
				end
                TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^0Player Mored Nazar Ban Shod")
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^0Player Mored Nazar Peyda Nashod")
			end
		end)
	else
		TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "^0Incorrect Steam Hex")
	end
end

TriggerEvent('es:addAdminCommand', 'ban', 15, function(source, args, user)
	if args[1] and tonumber(args[2]) and tostring(args[3]) then
		if tonumber(args[1]) then
			local xPlayer2 = ESX.GetPlayerFromId(tonumber(args[1]))
			if xPlayer2 then
				ban(source, xPlayer2.identifier, tonumber(args[2]), table.concat(args, " ", 3))
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^0Player Mored Nazar Peyda Nashod")
			end
		else
			ban(source, args[1], tonumber(args[2]), table.concat(args, " ", 3))
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/ban id days reason)" } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "Ban Player", params = { { name = "ID OR STEAM", help = "ID" }, { name = "Days", help = "Days" }, { name = "Reason", help = "Reason" } } })

RegisterCommand('unban', function(source, args)
    if IsPlayerAllowedToBan(source) or source == 0 then
        if tostring(args[1]) then
            MySQL.Async.fetchAll('SELECT Steam FROM banlist WHERE Steam = @Steam',
                {
                    ['@Steam'] = args[1]
                }, function(data)
                    if data[1] then
                        MySQL.Async.execute(
                            'UPDATE banlist SET Reason = @Reason, isBanned = @isBanned, Expire = @Expire, Admin = @Admin WHERE Steam = @Steam',
                            {
                                ['@isBanned'] = 0,
                                ['@Reason'] = "",
                                ['@Steam'] = args[1],
                                ['@Expire'] = 0,
                                ['@Admin'] = "Unknown"
                            })
                        UnBanLog(source, args[1])
                        SetTimeout(5000, function()
                            ReloadBans()
                        end)
                        TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^2Unabn Success.")
                    else
                        TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
                            " ^0The Entered Steam Is Incorrect.")
                    end
                end)
        else
            TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^0The Entered Steam Is Incorrect.")
        end
    else
        if source ~= 0 then
            TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^0Insufficient Permissions")
        end
    end
end)

RegisterCommand('banreload', function(source, args)
    if source == 0 then
        ReloadBans()
        print("^0Ban List Reloaded")
    else
        if IsPlayerAllowedToBan(source) then
            ReloadBans()
            TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " ^0Ban List Reloaded")
        end
    end
end)

RegisterServerEvent("S_BanSystem:CheckBan")
AddEventHandler("S_BanSystem:CheckBan", function(hex)
    local source = source
    MySQL.Async.fetchAll('SELECT * FROM banlist WHERE Steam = @Steam',
        {
            ['@Steam'] = hex
        }, function(data)
            if data[1] then
                if data[1].isBanned == 1 then
                    DiscordLog(source, "Tried To Bypass BanSystem(KVP Method)")
                    DropPlayer(source, "kick Reason: You Were Banned")
                end
            end
        end)
end)

RegisterServerEvent("S_BanSystem:BanMe")
AddEventHandler("S_BanSystem:BanMe", function(Reason, Time)
    local source = source
    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("steam:")) == "steam:" then
            Cheat = v
        end
    end
    TriggerEvent('Initiate:BanSql', Cheat, tonumber(source), tostring(Reason), GetPlayerName(source), tonumber(Time),
        'BanMe')
end)

function ReloadBans()
    Citizen.CreateThread(function()
        BannedAccounts = {}
        MySQL.Async.fetchAll('SELECT * FROM banlist', {}, function(info)
            for i = 1, #info do
                if info[i].isBanned == 1 then
                    Citizen.Wait(2)
                    table.insert(BannedAccounts, { info[i] })
                end
            end
        end)
    end)
end

function BanThis(source, Reason, Times)
    local time = Times
    for k, v in ipairs(GetPlayerIdentifiers(source)) do
        if string.sub(v, 1, string.len("steam:")) == "steam:" then
            STP = v
        end
    end
    if Times == nil or not Times then
        time = 365
    end
    TriggerEvent('Initiate:BanSql', STP, tonumber(source), tostring(Reason), GetPlayerName(source), tonumber(time),
        'BanMe')
end

MySQL.ready(function()
    ReloadBans()
    print("Ban List Loaded")
end)

function IsPlayerAllowedToBan(player)
    local xPlayer = ESX.GetPlayerFromId(player)
    if xPlayer and tonumber(xPlayer.permission_level) >= 15 then
        return true
    else
        return false
    end
end

function UnBanLog(source, steam)
    exports["DiscordLogs"]:CreateLog({
        category = "ban",
        title = "UnBan Player To Server",
        color = "green",
        players = {
            { id = source, role = "Admin" },
        },
        info = {
            { name = "SteamHex", value = steam },
        },
    })
end

function DiscordLog(source, method)
    exports["DiscordLogs"]:CreateLog({
        category = "ban",
        title = "Ban Player To Server",
        color = "red",
        players = {
            { id = source, role = "Player" },
        },
        info = {
            { name = "Dalil", value = method },
        },
    })
end
