ESX = exports['essentialmode']:getSharedObject()

local Queue = {}

Queue.MaxPlayers = GetConvarInt("sv_maxclients", 30)
Queue.Debug = GetConvar("sv_debugqueue", "true") == "true" and true or false
Queue.DisplayQueue = GetConvar("sv_displayqueue", "false") == "true" and true or false
Queue.InitHostName = GetConvar("sv_hostname")


local _Queue = {}
_Queue.QueueList = {}
_Queue.PlayerList = {}
_Queue.PlayerCount = 0
_Queue.Priority = {}
_Queue.Connecting = {}
_Queue.JoinCbs = {}
_Queue.TempPriority = {}
_Queue.JoinDelay = GetGameTimer() + Config.JoinDelay and Config.JoinDelay or 0

local tostring = tostring
local tonumber = tonumber
local ipairs = ipairs
local pairs = pairs
local print = print
local string_len = string.len
local string_sub = string.sub
local string_format = string.format
local string_lower = string.lower
local math_abs = math.abs
local math_floor = math.floor
local math_random = math.random
local os_time = os.time
local table_insert = table.insert
local table_remove = table.remove

Queue.InitHostName = Queue.InitHostName ~= "default FXServer" and Queue.InitHostName or false

for id, power in pairs(Config.Priority) do
    _Queue.Priority[string_lower(id)] = power
end

function Queue:DebugPrint(msg)
    if Queue.Debug then
        msg = "^3QUEUE: ^0" .. tostring(msg) .. "^7"
        print(msg)
    end
end

function Queue:HexIdToSteamId(hexId)
    local cid = math_floor(tonumber(string_sub(hexId, 7), 16))
    local steam64 = math_floor(tonumber(string_sub(cid, 2)))
    local a = steam64 % 2 == 0 and 0 or 1
    local b = math_floor(math_abs(6561197960265728 - steam64 - a) / 2)
    local sid = "steam_0:" .. a .. ":" .. (a == 1 and b - 1 or b)
    return sid
end

function Queue:IsSteamRunning(src)
    for _, id in ipairs(GetPlayerIdentifiers(src)) do
        if string_sub(id, 1, 5) == "steam" then
            return true
        end
    end

    return false
end

function Queue:GetPlayerCount()
    return _Queue.PlayerCount
end

function Queue:GetSize()
    return #_Queue.QueueList
end

function Queue:ConnectingSize()
    return #_Queue.Connecting
end

function Queue:GetQueueList()
    return _Queue.QueueList
end

function Queue:GetPriorityList()
    return _Queue.Priority
end

function Queue:GetPlayerList()
    return _Queue.PlayerList
end

function Queue:GetTempPriorityList()
    return _Queue.TempPriority
end

function Queue:GetConnectingList()
    return _Queue.Connecting
end

function Queue:IsInQueue(ids, rtnTbl, bySource, connecting)
    local connList = Queue:GetConnectingList()
    local queueList = Queue:GetQueueList()

    for genericKey1, genericValue1 in ipairs(connecting and connList or queueList) do
        local inQueue = false

        if not bySource then
            for genericKey2, genericValue2 in ipairs(genericValue1.ids) do
                if inQueue then break end

                for genericKey3, genericValue3 in ipairs(ids) do
                    if genericValue3 == genericValue2 then
                        inQueue = true
                        break
                    end
                end
            end
        else
            inQueue = ids == genericValue1.source
        end

        if inQueue then
            if rtnTbl then
                return genericKey1, connecting and connList[genericKey1] or queueList[genericKey1]
            end

            return true
        end
    end

    return false
end

function Queue:IsPriority(ids)
    local prio = false
    local tempPower, tempEnd = Queue:HasTempPriority(ids)
    local prioList = Queue:GetPriorityList()

    for _, id in ipairs(ids) do
        id = string_lower(id)

        if prioList[id] then
            prio = prioList[id]
            break
        end

        if string_sub(id, 1, 5) == "steam" then
            local steamid = Queue:HexIdToSteamId(id)
            if prioList[steamid] then
                prio = prioList[steamid]
                break
            end
        end
    end

    if tempPower or prio then
        if tempPower and prio then
            return tempPower > prio and tempPower or prio
        else
            return tempPower or prio
        end
    end

    return false
end

function Queue:HasTempPriority(ids)
    local tmpPrio = Queue:GetTempPriorityList()

    for _, id in pairs(ids) do
        id = string_lower(id)

        if tmpPrio[id] then return tmpPrio[id].power, tmpPrio[id].endTime, id end

        if string_sub(id, 1, 5) == "steam" then
            local steamid = Queue:HexIdToSteamId(id)
            if tmpPrio[steamid] then return tmpPrio[steamid].power, tmpPrio[steamid].endTime, id end
        end
    end

    return false
end

function Queue:AddToQueue(ids, connectTime, name, src, deferrals, point, roleStrings)
    if Queue:IsInQueue(ids) then return end
    local tmp = {
        source = src,
        ids = ids,
        name = name,
        priority = Queue:IsPriority(ids) or (src == "debug" and math_random(0, 15)),
        timeout = 0,
        point = point,
        roleStrings = roleStrings,
        deferrals = deferrals,
        firstconnect = connectTime,
        queuetime = function() return (os_time() - connectTime) end
    }

    local _pos = false
    local queueCount = Queue:GetSize() + 1
    local queueList = Queue:GetQueueList()
    if Config.enableDiscordWhitelist then
        local tempPos = 0
        for pos, data in ipairs(queueList) do
            if data.point >= point then
                _pos = pos + 1
            end
        end
    else
        for pos, data in ipairs(queueList) do
            if tmp.priority then
                if not data.priority then
                    _pos = pos
                else
                    if tmp.priority > data.priority then
                        _pos = pos
                    end
                end


                if _pos then
                    Queue:DebugPrint(string_format("%s[%s] was prioritized and placed %d/%d in queue", tmp.name, ids[1],
                        _pos, queueCount))
                    break
                end
            end
        end
    end


    if not _pos then
        _pos = Queue:GetSize() + 1
        Queue:DebugPrint(string_format("%s[%s] was placed %d/%d in queue", tmp.name, ids[1], _pos, queueCount))
    end
    table_insert(queueList, _pos, tmp)
end

function Queue:RemoveFromQueue(ids, bySource, byIndex)
    local queueList = Queue:GetQueueList()

    if byIndex then
        if queueList[byIndex] then
            table_remove(queueList, byIndex)
        end

        return
    end

    if Queue:IsInQueue(ids, false, bySource) then
        local pos, data = Queue:IsInQueue(ids, true, bySource)
        table_remove(queueList, pos)
    end
end

function Queue:TempSize()
    local count = 0

    for _pos, data in pairs(Queue:GetQueueList()) do
        if Queue:HasTempPriority(data.ids) then count = count + 1 end
    end

    return count > 0 and count or false
end

function Queue:IsInConnecting(ids, bySource, refresh)
    local inConnecting, tbl = Queue:IsInQueue(ids, refresh and true or false, bySource and true or false, true)

    if not inConnecting then return false end

    if refresh and inConnecting and tbl then
        Queue:GetConnectingList()[inConnecting].timeout = 0
    end

    return true
end

function Queue:RemoveFromConnecting(ids, bySource, byIndex)
    local connList = Queue:GetConnectingList()

    if byIndex then
        if connList[byIndex] then
            table_remove(connList, byIndex)
        end

        return
    end

    for genericKey1, genericValue1 in ipairs(connList) do
        local inConnecting = false

        if not bySource then
            for genericKey2, genericValue2 in ipairs(genericValue1.ids) do
                if inConnecting then break end

                for genericKey3, genericValue3 in ipairs(ids) do
                    if genericValue3 == genericValue2 then
                        inConnecting = true
                        break
                    end
                end
            end
        else
            inConnecting = ids == genericValue1.source
        end

        if inConnecting then
            table_remove(connList, genericKey1)
            return true
        end
    end

    return false
end

function Queue:AddToConnecting(ids, ignorePos, autoRemove, done)
    local function remove()
        if not autoRemove then return end

        done(Config.Language.connectingerr)
        Queue:RemoveFromConnecting(ids)
        Queue:RemoveFromQueue(ids)
        Queue:DebugPrint("Player could not be added to the connecting list")
    end

    local connList = Queue:GetConnectingList()

    if Queue:ConnectingSize() + Queue:GetPlayerCount() + 1 > Queue.MaxPlayers then
        remove()
        return false
    end

    if ids[1] == "debug" then
        table_insert(connList,
            { source = ids[1], ids = ids, name = ids[1], firstconnect = ids[1], priority = ids[1], timeout = 0 })
        return true
    end

    if Queue:IsInConnecting(ids) then Queue:RemoveFromConnecting(ids) end

    local pos, data = Queue:IsInQueue(ids, true)
    if not ignorePos and (not pos or pos > 1) then
        remove()
        return false
    end

    table_insert(connList, data)
    Queue:RemoveFromQueue(ids)

    return true
end

function Queue:GetIds(src)
    local ids = GetPlayerIdentifiers(src)
    local ip = GetPlayerEndpoint(src)

    ids = (ids and ids[1]) and ids or (ip and { "ip:" .. ip } or false)
    ids = ids ~= nil and ids or false

    if ids and #ids > 1 then
        for k, id in ipairs(ids) do
            if string_sub(id, 1, 3) == "ip:" and not Queue:IsPriority({ id }) then table_remove(ids, k) end
        end
    end

    return ids
end

function Queue:AddPriority(id, power, temp)
    if not id then return false end

    if type(id) == "table" then
        for _id, power in pairs(id) do
            if _id and type(_id) == "string" and power and type(power) == "number" then
                Queue:GetPriorityList()[_id] = power
            else
                Queue:DebugPrint("Error adding a priority id, invalid data passed")
                return false
            end
        end

        return true
    end

    power = (power and type(power) == "number") and power or 10

    if temp then
        local tempPower, tempEnd, tempId = Queue:HasTempPriority({ id })
        id = tempId or id

        Queue:GetTempPriorityList()[string_lower(id)] = { power = power, endTime = os_time() + temp }
    else
        Queue:GetPriorityList()[string_lower(id)] = power
    end

    return true
end

function Queue:RemovePriority(id)
    if not id then return false end
    id = string_lower(id)
    Queue:GetPriorityList()[id] = nil
    return true
end

function Queue:UpdatePosData(src, ids, deferrals)
    local pos, data = Queue:IsInQueue(ids, true)
    data.source = src
    data.ids = ids
    data.timeout = 0
    data.firstconnect = os_time()
    data.name = GetPlayerName(src)
    data.deferrals = deferrals
end

function Queue:NotFull(firstJoin)
    local canJoin = Queue:GetPlayerCount() + Queue:ConnectingSize() < Queue.MaxPlayers
    if firstJoin and canJoin then canJoin = Queue:GetSize() <= 1 end
    return canJoin
end

function Queue:SetPos(ids, newPos)
    if newPos <= 0 or newPos > Queue:GetSize() then return false end

    local pos, data = Queue:IsInQueue(ids, true)
    local queueList = Queue:GetQueueList()

    table_remove(queueList, pos)
    table_insert(queueList, newPos, data)
end

function Queue:CanJoin(src, cb)
    local allow = true

    for _, data in ipairs(_Queue.JoinCbs) do
        print(data)
        print("Hello")
        local await = true

        data.func(src, function(reason)
            if reason and type(reason) == "string" then
                allow = false
                cb(reason)
            end
            await = false
        end)

        while await do Citizen.Wait(0) end

        if not allow then return end
    end

    if allow then cb(false) end
end

function Queue:OnJoin(cb, resource)
    if not cb then return end

    local tmp = { resource = resource, func = cb }
    table_insert(_Queue.JoinCbs, tmp)
end

exports("GetQueueExports", function()
    return Queue
end)

function GetPlayerRole(identifier)
    local discordID = nil
    if not Config.enableDiscordWhitelist then
        print("enableDiscordWhitelist is disabled")
        return nil, "enableDiscordWhitelist is disabled"
    end
    if type(identifier) == "number" then
        local ids = GetPlayerIdentifiers(identifier)
        for _, id in ipairs(ids) do
            if string.sub(id, 1, string.len("discord:")) == "discord:" then
                discordID = id
                break
            end
        end
    elseif type(identifier) == "string" and string.sub(identifier, 1, string.len("discord:")) == "discord:" then
        discordID = identifier
    end

    if not discordID then
        return nil, "No valid Discord ID found"
    end

    local roleData = nil
    PerformHttpRequest(
    "https://discord.com/api/v10/guilds/" .. Config.discordServerGuild .. "/members/" .. string.sub(discordID, 9),
        function(errorCode, rdata, resultHeaders)
            if errorCode == 200 then
                local res = json.decode(rdata)
                local roles = json.encode(res.roles)

                for key, roleConfig in pairs(Config.Roles) do
                    if string.find(roles, roleConfig.roleID) then
                        roleData = { role = key, points = roleConfig.point }
                        break
                    end
                end
            end
        end, "GET", "", { ["Content-type"] = "application/json", ["Authorization"] = "Bot " .. Config.discordBotToken })

    while roleData == nil do
        Citizen.Wait(0)
    end

    if roleData then
        return roleData.role, roleData.points
    else
        return nil, "Role not found"
    end
end

exports("GetPlayerRole", function(identifier)
    return GetPlayerRole(identifier)
end)

local AuthSessions = {}

local function GenerateLicense()
    return "licenseauth:" .. tostring(os.time()) .. tostring(math.random(100000,999999))
end

local function ExecuteSql(query, params, cb)
    exports.oxmysql:execute(query, params, function(result)
        if cb then
            cb(result) 
        end
    end)
end

local function ExecuteSqlSync(query, data)
    return MySQL.Sync.fetchAll(query, data)
end

local function GetPlayerIP(src)
    return GetPlayerEndpoint(src)
end

local function GetPlayerHWID(src)
    local hwids = {}
    for i = 0, GetNumPlayerTokens(src) - 1 do
       hwids[#hwids + 1] = GetPlayerToken(src, i)
    end
    local hw = table.concat(hwids, ":")
    return hw
end

local function BanConnectedAccounts(ip, hwid)
    ExecuteSql([[ UPDATE users_auth SET isBanned = 1 WHERE ip = @ip OR hwid = @hwid ]], {
        ['@ip'] = ip,
        ['@hwid'] = hwid
    })
end

local function CheckBan(ip, hwid)
    local result = ExecuteSqlSync([[ SELECT id FROM users_auth WHERE (ip = @ip OR hwid = @hwid) AND isBanned = 1 LIMIT 1 ]], {
        ['@ip'] = ip,
        ['@hwid'] = hwid
    })
    if result and #result > 0 then
        -- BanConnectedAccounts(ip, hwid)
        return true
    end
    return false
end

local function BanPlayer(license)
    local result = ExecuteSqlSync([[ SELECT * FROM users_auth WHERE license = @license LIMIT 1 ]], {
        ['@license'] = license
    })
    if result and #result > 0 then
        local user = result[1]
        ExecuteSql([[ UPDATE users_auth SET isBanned = 1 WHERE license = @license OR ip = @ip OR hwid = @hwid ]], {
            ['@license'] = license,
            ['@ip'] = user.ip,
            ['@hwid'] = user.hwid
        })
    end
end

local function AddErrorToCard(card, message)
    if not card or type(card) ~= "string" then return card end
    local status, decode = pcall(json.decode, card)
    if not status or not decode or not decode.body then
        return card
    end
    local errorBlock = {
        type = "TextBlock",
        text = tostring(message),
        color = "Attention",
        weight = "Bolder",
        size = "Medium",
        horizontalAlignment = "center",
        wrap = true,
        spacing = "Medium"
    }
    table.insert(decode.body, #decode.body + 1, errorBlock)
    return json.encode(decode)
end

local MainMenuCard = [[
{
  "actions": [
    { "title": "ورود به حساب", "type": "Action.Submit", "data": { "action": "login_menu" } },
    { "title": "ساخت حساب", "type": "Action.Submit", "data": { "action": "register_menu" } }
  ],
  "version": "1.3",
  "type": "AdaptiveCard",
  "body": [
    { "type": "TextBlock", "weight": "Bolder", "horizontalAlignment": "center", "text": "Salvatores RolePlay", "size": "ExtraLarge" },
    { "type": "TextBlock", "spacing": "Small", "horizontalAlignment": "center", "text": "به سرور سالواتورز خوش آمدید", "size": "Medium" },
    { "type": "TextBlock", "spacing": "Small", "horizontalAlignment": "center", "text": "─────────────────────────────" },
    { "wrap": true, "type": "TextBlock", "spacing": "None", "text": "استیم شما یافت نشد - این سیستم برای راحتی شما برای ورود به سرور طراحی شده امیدوارم از بازی کردن لذت ببرید", "horizontalAlignment": "center", "size": "Small" },
    { "type": "TextBlock", "spacing": "Small", "horizontalAlignment": "center", "text": "─────────────────────────────" },
    { "weight": "Bolder", "horizontalAlignment": "center", "text": ":نوع ورود خود را انتخاب کنید", "size": "Medium" }
  ]
}
]]

local RegisterMenuCard = [[
{
  "actions": [
    { "title": "ثبت نام و ورود", "type": "Action.Submit", "data": { "action": "register_submit" } },
    { "title": "بازگشت", "type": "Action.Submit", "data": { "action": "main_menu" } }
  ],
  "version": "1.3",
  "type": "AdaptiveCard",
  "body": [
    { "type": "TextBlock", "text": "ساخت حساب کاربری", "weight": "Bolder", "horizontalAlignment": "center", "size": "Large" },
    { "type": "TextBlock", "text": "لطفاً اطلاعات زیر را وارد کنید:", "horizontalAlignment": "center" },
    { "type": "Input.Text", "id": "username", "label": "نام کاربری", "placeholder": "Username(Min 3)" },
    { "type": "Input.Text", "id": "password", "label": "رمز عبور", "placeholder": "Password(Min 4)", "isPassword": true }
  ]
}
]]

local LoginMenuCard = [[
{
  "actions": [
    { "title": "ورود", "type": "Action.Submit", "data": { "action": "login_submit" } },
    { "title": "بازگشت", "type": "Action.Submit", "data": { "action": "main_menu" } }
  ],
  "version": "1.3",
  "type": "AdaptiveCard",
  "body": [
    { "type": "TextBlock", "text": "ورود به حساب کاربری", "weight": "Bolder", "horizontalAlignment": "center", "size": "Large" },
    { "type": "TextBlock", "text": ":لطفا اطلاعات خود را به صورت صحیح و کامل وارد کنید", "horizontalAlignment": "center" },
    { "type": "Input.Text", "id": "username", "label": "نام کاربری", "placeholder": "Username" },
    { "type": "Input.Text", "id": "password", "label": "رمز عبور", "placeholder": "Password", "isPassword": true }
  ]
}
]]

local function playerConnect(name, setKickReason, deferrals)
    local src = source
    local ids = Queue:GetIds(src)
    local name = GetPlayerName(src)
    local connectTime = os_time()
    local connecting = true
    deferrals.defer()
    local point = 0
    local RoleStrings = ""
    if Config.AntiSpam then
        for i = Config.AntiSpamTimer, 0, -1 do
            deferrals.update(string.format(Config.PleaseWait, i))
            Citizen.Wait(1000)
        end
    end

    Citizen.CreateThread(function()
        while connecting do
            Citizen.Wait(100)
            if not connecting then return end
            deferrals.update(Config.Language.connecting)
        end
    end)

    Citizen.Wait(500)

    local function done(msg, _deferrals)
        connecting = false
        local deferrals = _deferrals or deferrals
        if msg then deferrals.update(tostring(msg) or "") end
        Citizen.Wait(500)
        if not msg then
            deferrals.done()
            if Config.EnableGrace then Queue:AddPriority(ids[1], Config.GracePower, Config.GraceTime) end
        else
            deferrals.done(tostring(msg) or "")
            CancelEvent()
        end
        return
    end

    local function update(msg, _deferrals)
        local deferrals = _deferrals or deferrals
        connecting = false
        deferrals.update(tostring(msg) or "")
    end

    if not ids then
        done(Config.Language.idrr)
        CancelEvent()
        Queue:DebugPrint("Dropped " .. name .. ", couldn't retrieve any of their id's")
        return
    end

    if Config.RequireSteam and not Queue:IsSteamRunning(src) then
        connecting = false
        AuthSessions[ids[1]] = {
            step = "main_menu",
            data = {},
            deferrals = deferrals,
            ids = ids,
            src = src,
            name = name,
            connectTime = connectTime,
            point = point,
            RoleStrings = RoleStrings
        }
        deferrals.presentCard(MainMenuCard, function(data)
            AuthResponse(ids[1], data, done, update)
        end)
        return
    end

    local allow
    Queue:CanJoin(src, function(reason)
        if reason == nil or allow ~= nil then return end
        if reason == false or #_Queue.JoinCbs <= 0 then
            allow = true
            return
        end
        if reason then
            allow = false
            done(reason and tostring(reason) or "You were blocked from joining")
            Queue:RemoveFromQueue(ids)
            Queue:RemoveFromConnecting(ids)
            Queue:DebugPrint(string_format("%s[%s] was blocked from joining; Reason: %s", name, ids[1], reason))
            CancelEvent()
            return
        end
        allow = true
    end)

    while allow == nil do Citizen.Wait(0) end
    if not allow then return end

    if Config.PriorityOnly and not Queue:IsPriority(ids) then
        done(Config.Language.wlonly)
        return
    end

    local rejoined = false
    if Queue:IsInConnecting(ids, false, true) then
        Queue:RemoveFromConnecting(ids)
        if Queue:NotFull() then
            if not Queue:IsInQueue(ids) then
                Queue:AddToQueue(ids, connectTime, name, src, deferrals, point, RoleStrings)
            end
            local added = Queue:AddToConnecting(ids, true, true, done)
            if not added then
                CancelEvent()
                return
            end
            done()
            return
        else
            rejoined = true
        end
    end

    if Queue:IsInQueue(ids) then
        rejoined = true
        Queue:UpdatePosData(src, ids, deferrals)
        Queue:DebugPrint(string_format("%s[%s] has rejoined queue after cancelling", name, ids[1]))
    else
        Queue:AddToQueue(ids, connectTime, name, src, deferrals, point, RoleStrings)
        if rejoined then
            Queue:SetPos(ids, 1)
            rejoined = false
        end
    end

    local pos, data = Queue:IsInQueue(ids, true)
    if not pos or not data then
        done(Config.Language.err .. " [1]")
        Queue:RemoveFromQueue(ids)
        Queue:RemoveFromConnecting(ids)
        CancelEvent()
        return
    end

    if Queue:NotFull(true) and _Queue.JoinDelay <= GetGameTimer() then
        local added = Queue:AddToConnecting(ids, true, true, done)
        if not added then
            CancelEvent()
            return
        end
        done()
        Queue:DebugPrint(name .. "[" .. ids[1] .. "] is loading into the server")
        return
    end

    update(string_format(Config.Language.pos ..((Queue:TempSize() and Config.ShowTemp) and " (" .. Queue:TempSize() .. " temp)" or "00:00:00"), pos, Queue:GetSize(), ""))
    if rejoined then return end
    while true do
        Citizen.Wait(500)
        local pos, data = Queue:IsInQueue(ids, true)
        local function remove(msg)
            if data then
                if msg then
                    update(msg, data.deferrals)
                end
                Queue:RemoveFromQueue(data.source, true)
                Queue:RemoveFromConnecting(data.source, true)
            else
                Queue:RemoveFromQueue(ids)
                Queue:RemoveFromConnecting(ids)
            end
        end

        if not data or not data.deferrals or not data.source or not pos then
            remove("[Queue] Removed from queue, queue data invalid :(")
            Queue:DebugPrint(tostring(name .."[" .. ids[1] .. "] was removed from the queue because they had invalid data"))
            return
        end

        local endPoint = GetPlayerEndpoint(data.source)
        if not endPoint then data.timeout = data.timeout + 0.5 else data.timeout = 0 end
        if data.timeout >= Config.QueueTimeOut and os_time() - connectTime > 5 then
            remove("[Queue] Removed due to timeout")
            Queue:DebugPrint(name .. "[" .. ids[1] .. "] was removed from the queue because they timed out")
            return
        end

        if pos <= 1 and Queue:NotFull() and _Queue.JoinDelay <= GetGameTimer() then
            local added = Queue:AddToConnecting(ids)
            update(Config.Language.joining, data.deferrals)
            Citizen.Wait(500)
            if not added then
                done(Config.Language.connectingerr)
                CancelEvent()
                return
            end
            done(nil, data.deferrals)
            if Config.EnableGrace then Queue:AddPriority(ids[1], Config.GracePower, Config.GraceTime) end
            Queue:RemoveFromQueue(ids)
            Queue:DebugPrint(name .. "[" .. ids[1] .. "] is loading into the server")
            return
        end

        local seconds = data.queuetime()
        local qTime = string_format("%02d", math_floor((seconds % 86400) / 3600)) ..":" ..string_format("%02d", math_floor((seconds % 3600) / 60)) ..":" .. string_format("%02d", math_floor(seconds % 60))

        local msg = string_format(Config.Language.pos .. ((Queue:TempSize() and Config.ShowTemp) and " (" .. Queue:TempSize() .. " temp)" or ""), pos, Queue:GetSize(), qTime)
        update(msg, data.deferrals)
    end
end
AddEventHandler("playerConnecting", playerConnect)


local function Start(src, session, done, update)
    local ids = session.ids
    local name = session.name
    local deferrals = session.deferrals
    local connectTime = session.connectTime
    local point = session.point
    local RoleStrings = session.RoleStrings
    local allow
    Queue:CanJoin(src, function(reason)
        if reason == nil or allow ~= nil then return end
        if reason == false or #_Queue.JoinCbs <= 0 then
            allow = true
            return
        end
        if reason then
            allow = false
            done(reason and tostring(reason) or "You were blocked from joining")
            Queue:RemoveFromQueue(ids)
            Queue:RemoveFromConnecting(ids)
            Queue:DebugPrint(string_format("%s[%s] was blocked from joining; Reason: %s", name, ids[1], reason))
            CancelEvent()
            return
        end
        allow = true
    end)

    while allow == nil do Citizen.Wait(0) end
    if not allow then return end

    if Config.PriorityOnly and not Queue:IsPriority(ids) then
        done(Config.Language.wlonly)
        return
    end

    local rejoined = false
    if Queue:IsInConnecting(ids, false, true) then
        Queue:RemoveFromConnecting(ids)
        if Queue:NotFull() then
            if not Queue:IsInQueue(ids) then
                Queue:AddToQueue(ids, connectTime, name, src, deferrals, point, RoleStrings)
            end
            local added = Queue:AddToConnecting(ids, true, true, done)
            if not added then
                CancelEvent()
                return
            end
            done()
            return
        else
            rejoined = true
        end
    end

    if Queue:IsInQueue(ids) then
        rejoined = true
        Queue:UpdatePosData(src, ids, deferrals)
        Queue:DebugPrint(string_format("%s[%s] has rejoined queue after cancelling", name, ids[1]))
    else
        Queue:AddToQueue(ids, connectTime, name, src, deferrals, point, RoleStrings)
        if rejoined then
            Queue:SetPos(ids, 1)
            rejoined = false
        end
    end

    local pos, data = Queue:IsInQueue(ids, true)
    if not pos or not data then
        done(Config.Language.err .. " [1]")
        Queue:RemoveFromQueue(ids)
        Queue:RemoveFromConnecting(ids)
        CancelEvent()
        return
    end

    if Queue:NotFull(true) and _Queue.JoinDelay <= GetGameTimer() then
        local added = Queue:AddToConnecting(ids, true, true, done)
        if not added then
            CancelEvent()
            return
        end
        done()
        Queue:DebugPrint(name .. "[" .. ids[1] .. "] is loading into the server")
        return
    end

    update(string_format(Config.Language.pos ..((Queue:TempSize() and Config.ShowTemp) and " (" .. Queue:TempSize() .. " temp)" or "00:00:00"), pos, Queue:GetSize(), ""))
    if rejoined then return end
    while true do
        Citizen.Wait(500)
        local pos, data = Queue:IsInQueue(ids, true)
        local function remove(msg)
            if data then
                if msg then
                    update(msg, data.deferrals)
                end
                Queue:RemoveFromQueue(data.source, true)
                Queue:RemoveFromConnecting(data.source, true)
            else
                Queue:RemoveFromQueue(ids)
                Queue:RemoveFromConnecting(ids)
            end
        end

        if not data or not data.deferrals or not data.source or not pos then
            remove("[Queue] Removed from queue, queue data invalid :(")
            Queue:DebugPrint(tostring(name .."[" .. ids[1] .. "] was removed from the queue because they had invalid data"))
            return
        end

        local endPoint = GetPlayerEndpoint(data.source)
        if not endPoint then data.timeout = data.timeout + 0.5 else data.timeout = 0 end
        if data.timeout >= Config.QueueTimeOut and os_time() - connectTime > 5 then
            remove("[Queue] Removed due to timeout")
            Queue:DebugPrint(name .. "[" .. ids[1] .. "] was removed from the queue because they timed out")
            return
        end

        if pos <= 1 and Queue:NotFull() and _Queue.JoinDelay <= GetGameTimer() then
            local added = Queue:AddToConnecting(ids)
            update(Config.Language.joining, data.deferrals)
            Citizen.Wait(500)
            if not added then
                done(Config.Language.connectingerr)
                CancelEvent()
                return
            end
            done(nil, data.deferrals)
            if Config.EnableGrace then Queue:AddPriority(ids[1], Config.GracePower, Config.GraceTime) end
            Queue:RemoveFromQueue(ids)
            Queue:DebugPrint(name .. "[" .. ids[1] .. "] is loading into the server")
            return
        end

        local seconds = data.queuetime()
        local qTime = string_format("%02d", math_floor((seconds % 86400) / 3600)) ..":" ..string_format("%02d", math_floor((seconds % 3600) / 60)) ..":" .. string_format("%02d", math_floor(seconds % 60))

        local msg = string_format(Config.Language.pos .. ((Queue:TempSize() and Config.ShowTemp) and " (" .. Queue:TempSize() .. " temp)" or ""), pos, Queue:GetSize(), qTime)
        update(msg, data.deferrals)
    end
end

function AuthResponse(src, data, done, update)
    local session = AuthSessions[src]
    if not session then return end
    local action = data.action
    if action == "main_menu" then
        session.UserData = nil
        session.deferrals.presentCard(MainMenuCard, function(d, r) AuthResponse(src, d, done, update) end)
    elseif action == "register_menu" then
        session.UserData = nil
        session.deferrals.presentCard(RegisterMenuCard, function(d, r) AuthResponse(src, d, done, update) end)
    elseif action == "register_submit" then
        session.UserData = nil
        local username = data.username
        local password = data.password
        if not username or not password or #username < 3 or #password < 4 then
            local errorcard = AddErrorToCard(RegisterMenuCard, "اطلاعات وارد شده نامعتبر است (نام کاربری حداقل ۳ حرف - رمز عبور حداقل ۴ حرف)")
            session.deferrals.presentCard(errorcard, function(d, r) AuthResponse(src, d, done, update) end)
            return
        end
        username = string_lower(username)
        local ip = GetPlayerIP(session.src)
        local hwid = GetPlayerHWID(session.src)
        if CheckBan(ip, hwid) then
            done("شما از سرور بن شده‌اید")
            return
        end
        ExecuteSql("SELECT * FROM `users_auth` WHERE `username` = @username", {
            ['@username'] = username
        }, function(result)
            if result and #result > 0 then
                local errorcard = AddErrorToCard(RegisterMenuCard, "نام کاربری قبلا ثبت شده است")
                session.deferrals.presentCard(errorcard, function(d, r) AuthResponse(src, d, done, update) end)
            else
                local license = GenerateLicense()
                ExecuteSql("INSERT INTO `users_auth` (`username`, `password`, `license`, `created_at`, `ip`, `hwid`, `isBanned`) VALUES (@username, @password, @license, NOW(), @ip, @hwid, 0)", {
                    ['@username'] = username,
                    ['@password'] = password,
                    ['@license'] = license,
                    ['@ip'] = ip,
                    ['@hwid'] = hwid
                }, function(result)
                    if result then
                        session.UserData = { username = username, license = license, connect = true }
                        TriggerEvent('esx:PlayerConnectingSuccess', session.ids[1], license)
                        Start(session.src, session, done, update)
                    else
                        done("خطا در پردازش اطلاعات لطفا بعدا تلاش کنید")
                    end
                end)
            end
        end)
    elseif action == "login_menu" then
        session.UserData = nil
        session.deferrals.presentCard(LoginMenuCard, function(d, r) AuthResponse(src, d, done, update) end)
    elseif action == "login_submit" then
        session.UserData = nil
        local username = data.username
        local password = data.password
        if not username or not password or #username < 3 or #password < 4 then
            local errorcard = AddErrorToCard(RegisterMenuCard, "لطفا تمام فیلدها را پر کنید")
            session.deferrals.presentCard(errorcard, function(d, r) AuthResponse(src, d, done, update) end)
            return
        end
        username = string_lower(username)
        ExecuteSql("SELECT * FROM `users_auth` WHERE `username` = @username", {
            ['@username'] = username
        }, function(result)
            if result and #result > 0 then
                local user = result[1]
                if user.password == password then
                    local ip = GetPlayerIP(session.src)
                    local hwid = GetPlayerHWID(session.src)
                    if CheckBan(ip, hwid) or tonumber(user.isBanned) == 1 then
                        -- BanConnectedAccounts(ip, hwid)
                        done("شما از سرور بن شده‌اید")
                        return
                    end
                    local Player = ESX.GetPlayerFromIdentifier(user.license)
                    if Player then
                        done("این حساب کاربری هم‌اکنون در سرور حضور دارد")
                        return
                    end
                    ExecuteSql([[ UPDATE users_auth SET ip = @ip, hwid = @hwid WHERE id = @id ]], {
                        ['@ip'] = ip,
                        ['@hwid'] = hwid,
                        ['@id'] = user.id
                    })
                    session.UserData = { username = username, license = user.license, connect = true }
                    TriggerEvent('esx:PlayerConnectingSuccess', session.ids[1], user.license)
                    Start(session.src, session, done, update)
                else
                    local errorcard = AddErrorToCard(LoginMenuCard, "نام کاربری یا رمز عبور اشتباه است")
                    session.deferrals.presentCard(errorcard, function(d, r) AuthResponse(src, d, done, update) end)
                end
            else
                local errorcard = AddErrorToCard(LoginMenuCard, "نام کاربری یا رمز عبور اشتباه است")
                session.deferrals.presentCard(errorcard, function(d, r) AuthResponse(src, d, done, update) end)
            end
        end)
    end
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(60000)
        for ids, session in pairs(AuthSessions) do
            if os.time() - session.connectTime > 60 and (not session.UserData or not session.UserData.connect) then
                AuthSessions[ids] = nil
            end
        end
    end
end)

Citizen.CreateThread(function()
    local function remove(data, pos, msg)
        if data and data.source then
            Queue:RemoveFromQueue(data.source, true)
            Queue:RemoveFromConnecting(data.source, true)
        elseif pos then
            table_remove(Queue:GetQueueList(), pos)
        end
    end

    while true do
        Citizen.Wait(1000)
        local i = 1
        while i <= Queue:ConnectingSize() do
            local data = Queue:GetConnectingList()[i]
            local endPoint = GetPlayerEndpoint(data.source)
            data.timeout = data.timeout + 1
            if ((data.timeout >= 300 and not endPoint) or data.timeout >= Config.ConnectTimeOut) and data.source ~= "debug" and os_time() - data.firstconnect > 5 then
                remove(data)
                Queue:DebugPrint(data.name .."[" .. data.ids[1] .. "] was removed from the connecting queue because they timed out")
            else
                i = i + 1
            end
        end

        for id, data in pairs(Queue:GetTempPriorityList()) do
            if os_time() >= data.endTime then
                Queue:GetTempPriorityList()[id] = nil
            end
        end
        Queue.MaxPlayers = GetConvarInt("sv_maxclients", 30)
        Queue.Debug = GetConvar("sv_debugqueue", "true") == "true" and true or false
        Queue.DisplayQueue = GetConvar("sv_displayqueue", "false") == "true" and true or false
        local qCount = Queue:GetSize()
        if Queue.DisplayQueue then
            if Queue.InitHostName then
                SetConvar("sv_hostname", (qCount > 0 and "[" .. tostring(qCount) .. "] " or "") .. Queue.InitHostName)
            else
                Queue.InitHostName = GetConvar("sv_hostname")
                Queue.InitHostName = Queue.InitHostName ~= "default FXServer" and Queue.InitHostName or false
            end
        end
    end
end)

RegisterServerEvent("Queue:playerActivated")
AddEventHandler("Queue:playerActivated", function()
    local src = source
    local ids = Queue:GetIds(src)

    if not Queue:GetPlayerList()[src] then
        _Queue.PlayerCount = Queue:GetPlayerCount() + 1
        Queue:GetPlayerList()[src] = true
        Queue:RemoveFromQueue(ids)
        Queue:RemoveFromConnecting(ids)
    end
end)

AddEventHandler("playerDropped", function()
    local src = source
    local ids = Queue:GetIds(src)
    if Queue:GetPlayerList()[src] then
        _Queue.PlayerCount = Queue:GetPlayerCount() - 1
        Queue:GetPlayerList()[src] = nil
        Queue:RemoveFromQueue(ids)
        Queue:RemoveFromConnecting(ids)
        if AuthSessions[ids[1]] and AuthSessions[ids[1]].UserData and AuthSessions[ids[1]].UserData.username then
            local username = AuthSessions[ids[1]].UserData.username
            -- Queue:DebugPrint("UserName:" .. username .. " | PlayerName:" .. GetPlayerName(src) .. " Disconnected Login^0")
            AuthSessions[ids[1]] = nil
        end
        if Config.EnableGrace then Queue:AddPriority(ids[1], Config.GracePower, Config.GraceTime) end
    end
end)

AddEventHandler("onResourceStop", function(resource)
    if Queue.DisplayQueue and Queue.InitHostName and resource == GetCurrentResourceName() then SetConvar("sv_hostname",
            Queue.InitHostName) end

    for k, data in ipairs(_Queue.JoinCbs) do
        if data.resource == resource then
            table_remove(_Queue.JoinCbs, k)
        end
    end
end)

if Config.DisableHardCap then
    local announce = false
    Queue:DebugPrint("^1 [connectqueue] Disabling hardcap ^7")

    AddEventHandler("onResourceStarting", function(resource)
        if resource == "hardcap" then
            CancelEvent()
            return
        end

        if Config.enableDiscordWhitelist then
            PerformHttpRequest("https://discord.com/api/v10/guilds/" .. Config.discordServerGuild,
                function(errorCode, resultData, resultHeaders)
                    if errorCode == 200 then
                        PerformHttpRequest("https://discord.com/api/v10/guilds/" .. Config.discordServerGuild ..
                        "/preview", function(errorCode, rdata, resultHeaders)
                            local res = json.decode(rdata)
                            if errorCode == 200 then
                                if not announce then
                                    announce = true
                                    print('^6Bot Connect To ' .. res.name .. ' Server')
                                end
                            elseif errorCode == 403 then
                                if not announce then
                                    announce = true
                                    print('^1Please Invite / ReInvite Bot')
                                end
                            elseif errorCode == 401 then
                                if not announce then
                                    announce = true
                                    print('^1xxxxxxxxxxxxxx Please Check Discord Token')
                                end
                            end
                        end, "GET", "",
                            { ["Content-type"] = "application/json", ["Authorization"] = "Bot " .. Config
                            .discordBotToken })
                    elseif errorCode == 403 then
                        if not announce then
                            announce = true
                            print('^1Please Invite/ReInvite Bot')
                        end
                    elseif errorCode == 401 then
                        if not announce then
                            announce = true
                            print('^1Please Check Discord Token')
                        end
                    else
                        if not announce then
                            announce = true
                            print('^1Please Check Discord Token and Guild ID')
                        end
                    end
                end, "GET", "",
                { ["Content-type"] = "application/json", ["Authorization"] = "Bot " .. Config.discordBotToken })
        end
    end)

    StopResource("hardcap")
end

local testAdds = 0
local commands = {}

commands.addq = function()
    Queue:DebugPrint("ADDED DEBUG QUEUE")
    Queue:AddToQueue({ "steam:110000103fd1bb1" .. testAdds }, os_time(), "TestAdd: " .. testAdds, math.random(1, 100),
        "debug", 100, "DeBUG 100")
    testAdds = testAdds + 1
end

commands.addqq = function()
    Queue:DebugPrint("ADDED DEBUG QUEUE")
    Queue:AddToQueue({ "steam:110000103fd1bb1" .. testAdds }, os_time(), "TestAdd: " .. testAdds, math.random(1, 100),
        "debug", 10, "DeBUG 10")
    testAdds = testAdds + 1
end

commands.removeq = function(args)
    args[1] = tonumber(args[1])
    local name = Queue:GetQueueList()[args[1]] and Queue:GetQueueList()[args[1]].name or nil
    Queue:RemoveFromQueue(nil, nil, args[1])
    Queue:DebugPrint("REMOVED " .. tostring(name) .. " FROM THE QUEUE")
end

commands.printq = function()
    Queue:DebugPrint("CURRENT QUEUE LIST")

    for pos, data in ipairs(Queue:GetQueueList()) do
        Queue:DebugPrint(pos ..
        ": [src: " ..
        data.source ..
        "] " ..
        data.name ..
        "[" ..
        data.ids[1] ..
        "] | Priority: " ..
        (tostring(data.priority and data.priority or false)) ..
        " | Last Msg: " ..
        (data.source ~= "debug" and GetPlayerLastMsg(data.source) or "debug") ..
        " | Timeout: " .. data.timeout .. " | Queue Time: " .. data.queuetime() .. " Seconds")
    end
end

commands.addc = function()
    Queue:AddToConnecting({ "debug" })
    Queue:DebugPrint("ADDED DEBUG CONNECTING QUEUE")
end

commands.removec = function(args)
    args[1] = tonumber(args[1])
    local name = Queue:GetConnectingList()[args[1]] and Queue:GetConnectingList()[args[1]].name or nil
    Queue:RemoveFromConnecting(nil, nil, args[1])
    Queue:DebugPrint("REMOVED " .. tostring(name) .. " FROM THE CONNECTING LIST")
end

commands.printc = function()
    Queue:DebugPrint("CURRENT CONNECTING LIST")

    for pos, data in ipairs(Queue:GetConnectingList()) do
        Queue:DebugPrint(pos ..
        ": [src: " ..
        data.source ..
        "] " ..
        data.name ..
        "[" ..
        data.ids[1] ..
        "] | Priority: " ..
        (tostring(data.priority and data.priority or false)) ..
        " | Last Msg: " ..
        (data.source ~= "debug" and GetPlayerLastMsg(data.source) or "debug") .. " | Timeout: " .. data.timeout)
    end
end

commands.printl = function()
    for k, joined in pairs(Queue:GetPlayerList()) do
        Queue:DebugPrint(k .. ": " .. tostring(joined))
    end
end

commands.printp = function()
    Queue:DebugPrint("CURRENT PRIORITY LIST")

    for id, power in pairs(Queue:GetPriorityList()) do
        Queue:DebugPrint(id .. ": " .. tostring(power))
    end
end

commands.printcount = function()
    Queue:DebugPrint("Player Count: " .. Queue:GetPlayerCount())
end

commands.printtp = function()
    Queue:DebugPrint("CURRENT TEMP PRIORITY LIST")

    for k, data in pairs(Queue:GetTempPriorityList()) do
        Queue:DebugPrint(k ..
        ": Power: " ..
        tostring(data.power) .. " | EndTime: " .. tostring(data.endTime) .. " | CurTime: " .. tostring(os_time()))
    end
end

commands.removetp = function(args)
    if not args[1] then return end

    Queue:GetTempPriorityList()[args[1]] = nil
    Queue:DebugPrint("REMOVED " .. args[1] .. " FROM THE TEMP PRIORITY LIST")
end

commands.setpos = function(args)
    if not args[1] or not args[2] then return end

    args[1], args[2] = tonumber(args[1]), tonumber(args[2])

    local data = Queue:GetQueueList()[args[1]]

    Queue:SetPos(data.ids, args[2])

    Queue:DebugPrint("SET " .. data.name .. "'s QUEUE POSITION TO: " .. args[2])
end

commands.setdata = function(args)
    if not args[1] or not args[2] or not args[3] then return end
    args[1] = tonumber(args[1])

    local num = tonumber(args[3])
    local data = Queue:GetQueueList()[args[1]]

    if args[2] == "queuetime" then
        local time = data.queuetime()
        local dif = time - num

        data.firstconnect = data.firstconnect + dif
        data.queuetime = function() return (os_time() - data.firstconnect) end
    else
        data[args[2]] = num and num or args[3]
    end

    Queue:DebugPrint("SET " .. data.name .. "'s " .. args[2] .. " DATA TO " .. args[3])
end

RegisterCommand("queue", function(src, args)
    if src ~= 0 then return end
    local sub = args[1]
    if sub and commands[sub] then
        table.remove(args, 1)
        commands[sub](args)
    else
        Queue:DebugPrint("AVAILABLE QUEUE COMMANDS:")
        for name in pairs(commands) do Queue:DebugPrint(" - queue " .. name) end
    end
end, true)
