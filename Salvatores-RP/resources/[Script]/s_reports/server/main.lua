local ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local reports = {}
local reportChats = {}
local reportFetchCache = {}
local messageCooldowns = {}

local function isAdmin(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    return xPlayer and xPlayer.permission_level >= 1
end

lib.callback.register("s_reports:getReports", function(source)
    if reportFetchCache[source] then return end
    reportFetchCache[source] = true

    return reports
end)

lib.callback.register("s_reports:getReportChat", function(_, reportId)
    return reportChats[reportId]
end)

lib.callback.register("s_reports:isAdmin", function(source)
    return isAdmin(source)
end)

local function updateReportState(source, reportId, newState)
    local report = reports[reportId]
    if not report then return end
    if report.state == "solved" or report.state == newState then
        return
    end
    report.state = newState
    TriggerClientEvent("s_reports:updateReportState", -1, reportId, newState)
end

local function getCategoryIcon(label)
    for _, category in ipairs(Config.categories) do
        if category.label == label then
            return category.icon
        end
    end
end

local lastReportTime = {}
RegisterNetEvent("s_reports:createReport", function(data)
    local src = source
    local currentTime = os.time()
    local cooldownTime = 600
    
    if lastReportTime[src] then
        if currentTime - lastReportTime[src] < cooldownTime then
            TriggerClientEvent('esx:showNotification', src, 'Shoma Har 10 Daghaighe Yek Bar Mitavanid Report Jadid Dahid')
            return
        end
    end

    for _, report in ipairs(reports) do
        if report.source == src and report.state ~= "solved" then
            return
        end
    end

    local icon = getCategoryIcon(data.type)
    if not icon then return end

    local reportId = #reports + 1
    reportChats[reportId] = {}
    reports[reportId] = {
        index = reportId,
        category = data.type,
        icon = icon,
        source = src,
        playerName = GetPlayerName(src),
        title = data.title..' #'..reportId,
        content = data.content,
        state = "unclaimed",
        timestamp = os.time()
    }

    lastReportTime[src] = currentTime

    -- CreateThread(function()
    --     local image = GetScreenshot(src)
    --     reports[reportId].image = image
    --     TriggerClientEvent("s_reports:addImage", -1, reportId, image)
    -- end)

    TriggerClientEvent("s_reports:addReport", -1, reports[reportId])
    
    CustomLog({
        action = "create_ticket",
        ticket = {
            index = reportId,
            author = src,
            type = data.type,
            title = data.title,
            content = data.content
        },
        source = src
    })
end)

RegisterNetEvent("s_reports:sendMessage", function(reportId, message)
    local src = source
    local report = reports[reportId]
    local xPlayer = ESX.GetPlayerFromId(src)

    if Config.messageCooldown and Config.messageCooldown ~= 0 then
        if messageCooldowns[src] then return end

        messageCooldowns[src] = true
        SetTimeout(Config.messageCooldown or 500, function()
            messageCooldowns[src] = nil
        end)
    end

    if not xPlayer or not report or not message or message:match("^%s*$") then
        return
    end

    if report.state == "solved" then return end

    local isOwner = report.source == src
    local isAdmin = xPlayer.permission_level >= 1

    if not isOwner and not isAdmin then return end

    local msgData = {
        source = src,
        author = GetPlayerName(src),
        content = message,
        timestamp = os.time()
    }

    table.insert(reportChats[reportId], msgData)

    TriggerClientEvent("s_reports:addMessage", -1, reportId, msgData)

    if not isOwner then
        updateReportState(src, reportId, "in_progress")
    end

    CustomLog({
        action = "send_message",
        ticket = {
            index = reportId,
            author = report.source,
            type = report.category,
            title = report.title,
            content = report.content
        },
        source = src,
        message = message
    })
end)

RegisterNetEvent("s_reports:closeReport", function(reportId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local report = reports[reportId]

    if not xPlayer or not report then return end

    local isOwner = report.source == src
    local isAdmin = xPlayer.permission_level >= 1

    if not isOwner and not isAdmin then return end

    updateReportState(src, reportId, "solved")

    if report.source ~= src then
        TriggerClientEvent('esx:showNotification', report.source, 'Report Shoma Close Shod')
    end

    TriggerClientEvent('esx:showNotification', src, 'Report Morod Nazar Close Shod')

    CustomLog({
        action = "close_ticket",
        ticket = {
            index = reportId,
            author = report.source,
            type = report.category,
            title = report.title,
            content = report.content
        },
        source = src
    })
end)

ESX.RegisterServerCallback('s_reports:SpectReport', function(source, cb, reportId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local report = reports[reportId]
    if not xPlayer or not report then
        cb(false)
        return
    end
    if report.state ~= "in_progress" then
        local isAdmin = xPlayer.permission_level >= 1
        if not isAdmin then
            cb(false)
            return
        end

        updateReportState(src, reportId, "in_progress")

        if report.source ~= src then
            TriggerClientEvent('chat:addMessage', report.source, { args = { '^1[REPORT]', 'Report Shoma Tavasot '..GetPlayerName(src)..' ^2Accept^0 Shod ^3/report ^0Braye Sohbat Ba Admin' } })
        end
        TriggerClientEvent('chat:addMessage', src, { args = { '^1[REPORT]', 'Shoma Report ^5#'..reportId..'^0 Player ^2'..report.playerName..'('..report.source..') ^0Ra Accept Kardid' } })
        
        local xPlayers = ESX.GetExtendedPlayers('admin', 1, true)
        ESX.TriggerClientEvent('chat:addMessage', xPlayers, { args = { '^1[REPORT]', 'Report ^5#'..reportId..' ^0Tavasot Admin ^1'..GetPlayerName(src)..'^0 Accept Shod' } })
        
        CustomLog({
            action = "accept_ticket",
            ticket = {
                index = reportId,
                author = report.source,
                type = report.category,
                title = report.title,
                content = report.content
            },
            source = src
        })
        cb(true)
    else
        cb(false)
        TriggerClientEvent('esx:showNotification', src, 'Report Morod Nazar Az Ghabel Accept Shode Ast')
    end
end)

AddEventHandler("playerDropped", function()
    local src = source
    for id, report in ipairs(reports) do
        if report.source == src and report.state ~= "solved" then
            report.state = "solved"
            TriggerClientEvent("s_reports:updateReportState", -1, id, "solved")
            return
        end
    end
end)
