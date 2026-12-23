ESX = exports['essentialmode']:getSharedObject()
local viewers = {}
local BusinessState = {}
local CachedGangData = {}
local CachedGangPoint = {}
local PoliceJobs = {}

for _, job in ipairs(Config.PoliceJobs) do
    PoliceJobs[job] = true
end

local function UpdateDatabaseData()
    MySQL.Async.fetchAll('SELECT name, label, logo, level, xp FROM gangs WHERE disband = 0 AND (expire = 0 OR expire > UNIX_TIMESTAMP()) ORDER BY level DESC, xp DESC LIMIT 10',{}, function(result)
        if result then
            CachedGangData = {}
            for i, row in ipairs(result) do
                CachedGangData[i] = {
                    name = row.name,
                    label = row.label or row.name,
                    level = row.level or 0,
                    logo = row.logo or "img/gangicon.png",
                    xp = row.xp or 0
                }
            end
            print("[s_scoreboard] Gang Data Updated")
        end
    end)
    MySQL.Async.fetchAll('SELECT name, label, logo, level, point FROM gangs WHERE disband = 0 AND (expire = 0 OR expire > UNIX_TIMESTAMP()) ORDER BY point DESC LIMIT 10',{}, function(result)
        if result then
            CachedGangPoint = {}
            for i, row in ipairs(result) do
                CachedGangPoint[i] = {
                    name = row.name,
                    label = row.label or row.name,
                    level = row.level or 0,
                    logo = row.logo or "img/gangicon.png",
                    point = row.point or 0
                }
            end
            print("[s_scoreboard] Gang Points Updated")
        end
    end)
end

local function GetScoreboardData(cb)
    local xPlayers = ESX.GetPlayers()
    local PoliceCount = 0
    local JobsCount = {}
    local OnlineGangMembers = {}

    for _, source in ipairs(xPlayers) do
        local xPlayer = ESX.GetPlayerFromId(source)
        if xPlayer and xPlayer.job then
            local jobName = xPlayer.job.name
            if PoliceJobs[jobName] then
                PoliceCount = PoliceCount + 1
            end
            JobsCount[jobName] = (JobsCount[jobName] or 0) + 1
            if xPlayer.gang then
                local gang = xPlayer.gang
                if gang and gang.name then
                    OnlineGangMembers[gang.name] = (OnlineGangMembers[gang.name] or 0) + 1
                end
            end
        end
    end

    for i = 1, #CachedGangData do
        local gangName = CachedGangData[i].name
        CachedGangData[i].members = OnlineGangMembers[gangName] or 0
    end

    local Jobs = {}
    for i, v in ipairs(Config.Jobs) do
        Jobs[i] = {
            name = v.name,
            label = v.label,
            icon = v.icon,
            color = v.color,
            count = JobsCount[v.name] or 0
        }
    end

    local Robs = {}
    for i, v in ipairs(Config.Robs) do
        Robs[i] = {
            id = v.id,
            label = v.label,
            description = v.description,
            requiredPolice = v.requiredPolice,
            active = PoliceCount >= v.requiredPolice,
            policeOnline = PoliceCount
        }
    end

    local Businesses = {}
    for k, v in pairs(Config.Businesses) do
        Businesses[#Businesses + 1] = {
            id = k,
            label = v.label,
            description = v.description,
            job = v.job,
            active = BusinessState[k] or false,
            x = v.coords.x,
            y = v.coords.y,
            z = v.coords.z
        }
    end

    cb({
        jobs = Jobs,
        robs = Robs,
        businesses = Businesses,
        gangs = CachedGangData,
        gangs2 = CachedGangPoint,
        totalPlayers = #xPlayers,
        maxPlayers = GetConvarInt('sv_maxclients', 64)
    })
end

RegisterCommand('jobbus', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and Config.Businesses[xPlayer.job.name] and xPlayer.job.grade >= 4 then
        if BusinessState[xPlayer.job.name] then
            BusinessState[xPlayer.job.name] = false
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Business ' .. xPlayer.job.label .. ' is Close' } })
        else
            BusinessState[xPlayer.job.name] = true
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Business ' .. xPlayer.job.label .. ' is Open' } })
        end
    end
end, false)

RegisterCommand('point', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= 17 then
        local gangName = args[1]
        local actionType = args[2]:lower()
        local amount = tonumber(args[3])
        if actionType ~= 'add' and actionType ~= 'remove' and not amount then
            return
        end
        MySQL.Async.fetchScalar('SELECT `point` FROM gangs WHERE name = @name AND disband = 0', {
            ['@name'] = gangName
        }, function(currentValue)
            if currentValue ~= nil then
                local value = 0
                if actionType == 'add' then
                    value = currentValue + amount
                elseif actionType == 'remove' then
                    value = currentValue - amount
                    if value < 0 then
                        value = 0
                    end
                end
                MySQL.Async.execute('UPDATE gangs SET `point` = @newVal WHERE name = @name', {
                    ['@newVal'] = value,
                    ['@name'] = gangName
                }, function(rowsChanged)
                    if rowsChanged > 0 then
                        TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "^0Gang " .. gangName .. " Updated Shod")
                    end
                end)
            else
                TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "^0Gang " .. gangName .. " Peyda Nashod")
            end
        end)
    end
end, false)

RegisterNetEvent('s_scoreboard:requestOpen')
AddEventHandler('s_scoreboard:requestOpen', function()
    local src = source
    viewers[src] = true
    GetScoreboardData(function(data)
        TriggerClientEvent('s_scoreboard:openScoreboard', src, data)
    end)
end)

RegisterNetEvent('s_scoreboard:close')
AddEventHandler('s_scoreboard:close', function()
    local src = source
    viewers[src] = nil
end)

CreateThread(function()
    while true do
        Wait(30000)
        if next(viewers) then
            GetScoreboardData(function(data)
                for k, v in pairs(viewers) do
                    if GetPlayerEndpoint(k) then
                        TriggerClientEvent('s_scoreboard:updateScoreboard', k, data)
                    else
                        viewers[k] = nil
                    end
                end
            end)
        end
    end
end)

CreateThread(function()
    while true do
        UpdateDatabaseData()
        Wait(900000)
    end
end)