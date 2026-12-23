ESX = exports['essentialmode']:getSharedObject()

local PlayerJailData = {}
local PlayerUpdateTime = {}

TriggerEvent('es:addAdminCommand', 'jail', 3, function(source, args, user)
        local Reason = table.concat(args, " ", 3)
        if args[1] and tonumber(args[2]) and tonumber(args[2]) > 0 and Reason then
            local Time = tonumber(args[2])
            local xTargetId = tonumber(args[1])
            local jailData = {
                time = Time,
                type = "admin",
            }
            if not string.find(args[1], "steam:") and not string.find(args[1], "licenseauth:") then
                local xTarget = ESX.GetPlayerFromId(xTargetId)
                if xTarget then
                    PlayerJailData[xTarget.identifier] = jailData
                    -- PlayerUpdateTime[xTarget.identifier] = nil
                    TriggerClientEvent('esx_jail:SentencePlayer', xTargetId, jailData.type, jailData.time, nil, nil, nil)
                    TriggerClientEvent('chat:addMessage', -1, {
                        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 168, 0, 0.4); border-radius: 3px;"><i class="far fa-newspaper"></i> [Punishment]<br>  {0}</div>',
                        args = { "^1" .. GetPlayerName(xTargetId) .. "^0 Be Elate^1 " .. Reason .. "^0 Be Modat ^2" .. Time .. " ^0Daghighe Admin Jail Shod" }
                    })
                    exports["DiscordLogs"]:CreateLog({
                        category = "jail",
                        title = "Jail Player",
                        action = "Online",
                        color = "luminousvividpink",
                        players = {
                            { id = source,    role = "Admin" },
                            { id = xTargetId, role = "Player" },
                        },
                        info = {
                            { name = "Dalil", value = Reason },
                            { name = "Time",  value = Time },
                        },
                    })
                else
                    TriggerClientEvent('chat:addMessage', source,
                        { args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
                end
            else
                if ESX.DoesSteamHexExist(args[1]) then
                    MySQL.Async.execute("UPDATE users SET jail = @jail WHERE identifier = @identifier", {
                        ['@jail'] = json.encode(jailData),
                        ['@identifier'] = args[1]
                    })
                    TriggerClientEvent('chat:addMessage', -1, {
                        template =
                        '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 168, 0, 0.4); border-radius: 3px;"><i class="far fa-newspaper"></i> [Punishment]<br>  {0}</div>',
                        args = { "^1" .. args[1] .. "^0 Be Elat^1 " .. Reason .. "^0 Be Modat ^2" .. Time .. " ^0Daghighe Admin Jail Shod" }
                    })
                    exports["DiscordLogs"]:CreateLog({
                        category = "jail",
                        title = "Jail Player",
                        action = "Offline",
                        color = "luminousvividpink",
                        players = {
                            { id = source, role = "Admin" },
                        },
                        info = {
                            { name = "SteamHex", value = args[1] },
                            { name = "Dalil",    value = Reason },
                            { name = "Time",     value = Time },
                        },
                    })
                else
                    TriggerClientEvent('chat:addMessage', source,
                        { args = { '^1[SYSTEM]', 'Steam Vared Shode Eshtebah Ast' } })
                end
            end
        else
            TriggerClientEvent('chat:addMessage', source,
                { args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/jail id time dalil)' } })
        end
    end, function(source, args, user)
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
    end,
    { help = "Admin Jail", params = { { name = "ID / STEAM", help = "Player The ID or SteamHex" }, { name = "Time", help = "Jail Time" }, { name = "Reason", help = "Jail Reason" } } })


TriggerEvent('es:addAdminCommand', 'unjail', 10, function(source, args, user)
    if tonumber(args[1]) then
        local xTargetId = tonumber(args[1])
        local xTarget = ESX.GetPlayerFromId(xTargetId)
        if xTarget then
            if PlayerJailData[xTarget.identifier] and PlayerJailData[xTarget.identifier].time > 0 then
                PlayerJailData[xTarget.identifier].time = 0
                -- PlayerUpdateTime[xTarget.identifier] = nil
                TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Player Mored Nazar UnJail Shodid")
                TriggerClientEvent('esx_jail:unJailSelf', xTargetId)

                exports["DiscordLogs"]:CreateLog({
                    category = "jail",
                    title = "Jail Player",
                    action = "UnJail",
                    color = "luminousvividpink",
                    players = {
                        { id = source,    role = "Admin" },
                        { id = xTargetId, role = "Player" }
                    },
                })
            else
                TriggerClientEvent('chat:addMessage', source,
                    { args = { '^1[SYSTEM]', 'Player Mored Nazar Jail Nist' } })
            end
        else
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
        end
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/unjail id)' } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "UnJail", params = { { name = "ID", help = "Player The ID" } } })


RegisterServerEvent("esx_jail:UpdateTime")
AddEventHandler("esx_jail:UpdateTime", function(token)
    if not ESX.isValidToken(token) then return end
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        local identifier = xPlayer.identifier
        -- local currentTime = os.time()
        -- if not PlayerUpdateTime[identifier] then
        --     PlayerUpdateTime[identifier] = 0
        -- end
        -- local timE = currentTime - PlayerUpdateTime[identifier]
        -- if timE >= 30 then
            if PlayerJailData[identifier] and PlayerJailData[identifier].time > 0 then
                PlayerJailData[identifier].time = PlayerJailData[identifier].time - 1
                -- PlayerUpdateTime[identifier] = currentTime
                if PlayerJailData[identifier].time <= 0 then
                    PlayerJailData[identifier].time = 0
                    TriggerClientEvent('esx_jail:unJailSelf', src)
                end
            end
        -- end
    end
end)

local Spam = {}
RegisterServerEvent("esx_jail:sendto")
AddEventHandler("esx_jail:sendto", function(token, xtarget, time, reason, unjail)
    if not ESX.isValidToken(token) then return end
    local src = source
    local target = tonumber(xtarget)
    local xPlayer = ESX.GetPlayerFromId(src)
    local XTarget = ESX.GetPlayerFromId(target)

    if xPlayer and XTarget and ESX.militaryJobs2[xPlayer.job.name] then
        if time <= 60 and reason and unjail then
            if not Spam[src] then
                Spam[src] = true

                local playerCoords = GetEntityCoords(GetPlayerPed(target))
                local jailCoords = { x = playerCoords.x, y = playerCoords.y, z = playerCoords.z }

                local jailDistance = 5.0
                for k, v in pairs(Config.CanJail) do
                    if v.unjail.x == unjail.x and v.unjail.y == unjail.y and v.unjail.z == unjail.z then
                        jailDistance = v.distance
                        break
                    end
                end

                local jailData = {
                    time = time,
                    type = "normal",
                    coords = jailCoords,
                    distance = jailDistance,
                    unjail = unjail
                }

                PlayerJailData[XTarget.identifier] = jailData
                -- PlayerUpdateTime[XTarget.identifier] = nil
                TriggerClientEvent('esx_jail:SentencePlayer', target, jailData.type, jailData.time, jailData.coords, jailData.unjail, jailData.distance)
                TriggerClientEvent('esx_jail:notifications', -1, "^3" .. XTarget.fullname .. " ^0Zendani Shod Be Dalil^8:^0 " .. reason)
                TriggerClientEvent("esx:showNotification", src, GetPlayerName(target) .. " Zendani Shod Be Modat " .. time .. " Daghighe")

                SetTimeout(3000, function() Spam[src] = nil end)
            else
                TriggerClientEvent("esx:showNotification", src, "Lotfan Spam Nakonid")
            end
        else
            TriggerClientEvent("esx:showNotification", src, "Syntax Dorost Nist")
        end
    else
        TriggerClientEvent("esx:showNotification", src, "Shoma Dastresi Nadarid")
    end
end)


ESX.RegisterServerCallback("esx_jail:retriveJail", function(source, cb)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        local identifier = xPlayer.identifier
        MySQL.Async.fetchAll("SELECT jail FROM users WHERE identifier = @identifier", { ["@identifier"] = identifier },
            function(result)
                if result and result[1] and result[1].jail then
                    local jailData = json.decode(result[1].jail)
                    if jailData and jailData.time > 0 then
                        PlayerJailData[identifier] = jailData
                        cb(jailData)
                    else
                        cb({ time = 0 })
                    end
                else
                    cb({ time = 0 })
                end
            end)
    end
end)

AddEventHandler('esx:playerDropped', function(source, xPlayer)
    if xPlayer then
        local identifier = xPlayer.identifier
        if PlayerJailData[identifier] then
            local jailData = PlayerJailData[identifier]
            if jailData.time <= 0 then
                MySQL.Async.execute("UPDATE users SET jail = NULL WHERE identifier = @identifier",
                    { ['@identifier'] = identifier })
            else
                MySQL.Async.execute("UPDATE users SET jail = @jail WHERE identifier = @identifier",
                    { ['@jail'] = json.encode(jailData), ['@identifier'] = identifier })
            end
            -- PlayerUpdateTime[identifier] = nil
            PlayerJailData[identifier] = nil
        end
    end
end)
