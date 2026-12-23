local reports = {}
local isAdmin = false
local messageCache = {}
local ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Wait(0)
    end
    
end)

RegisterNetEvent("esx:playerLoaded")
AddEventHandler("esx:playerLoaded", function()
    Wait(5000)
    isAdmin = lib.callback.await("s_reports:isAdmin", 1000)
    local avatar = lib.callback.await("s_reports:getDiscordIcon", 1000)
    if avatar then
        UI.sendMessage("setDiscordIcon", avatar)
    end
end)

lib.callback("s_reports:getReports", false, function(data)
    reports = data
end)

RegisterNetEvent("s_reports:addReport", function(report)
    reports[report.index] = report
    if not isAdmin then return end
    if GetResourceKvpInt("duty") == 1 then
        -- ESX.ShowNotification('Report Jadid Create Shod')
        if Config.newReportSound then
            UI.sendMessage("playSound")
        end
        if UI.open then
            UI.sendMessage("updateReports", reports)
        end
    end
end)

RegisterNetEvent("s_reports:reportCommand", function()
    local myId = cache.serverId
    for _, report in ipairs(reports) do
        if report.source == myId and report.state ~= "solved" then
            UI.sendMessage("openReport", report)
            SetNuiFocus(true, true)
            return
        end
    end
    UI.sendMessage("openReportForm")
    SetNuiFocus(true, true)
end)

RegisterNetEvent("s_reports:reportsCommand", function()
    isAdmin = lib.callback.await("s_reports:isAdmin", false)
    if not isAdmin then return end
    UI.sendMessage("openReports", reports)
    SetNuiFocus(true, true)
end)

RegisterNUICallback("createReport", function(data, cb)
    SetNuiFocus(false, false)
    UI.sendMessage("setVisible", false)
    TriggerServerEvent("s_reports:createReport", data)
    cb({})
end)

local function handleAdminAction()
    SetNuiFocus(false, false)
    UI.sendMessage("setVisible", false)
end

RegisterNUICallback("spectPlayer", function(data, cb)
    -- handleAdminAction()
    local report = reports[data]
    if report and report.source then
        ESX.TriggerServerCallback('s_reports:SpectReport', function(isAcce)
            if isAcce then
                ExecuteCommand("spect " .. report.source)
            end
        end, data)
    end
end)

RegisterNUICallback("bringPlayer", function(data, cb)
    handleAdminAction()
    local report = reports[data]
    if report and report.source then
        ExecuteCommand("bring " .. report.source)
    end
end)

RegisterNUICallback("goToPlayer", function(data, cb)
    handleAdminAction()
    local report = reports[data]
    if report and report.source then
        ExecuteCommand("goto " .. report.source)
    end
end)

RegisterNUICallback("closeReport", function(reportId, cb)
    SetNuiFocus(false, false)
    UI.sendMessage("setVisible", false)
    TriggerServerEvent("s_reports:closeReport", reportId)
    cb({})
end)

local function markOwnMessages(messages)
    local myId = cache.serverId
    for _, msg in ipairs(messages) do
        msg.fromMe = (msg.source == myId)
    end
    return messages
end

RegisterNetEvent("s_reports:addMessage", function(reportId, message)
    if messageCache[reportId] then
        table.insert(messageCache[reportId], message)
        UI.sendMessage("updateMessages", {
            index = reportId,
            messages = markOwnMessages(messageCache[reportId])
        })
    end

    local report = reports[reportId]
    if report and report.source == cache.serverId then
        if not UI.open then
            ESX.ShowNotification('Yek Payam Jadid Dar Report Sabt Shod')
        end
    end
end)

RegisterNUICallback("getMessages", function(reportId, cb)
    local messages = messageCache[reportId]
    if not messages then
        messages = lib.callback.await("s_reports:getReportChat", false, reportId)
    end
    messageCache[reportId] = messages
    cb(markOwnMessages(messages))
end)

RegisterNUICallback("sendMessage", function(data, cb)
    TriggerServerEvent("s_reports:sendMessage", data.index, data.message)
    cb({})
end)

-- RegisterNetEvent("s_reports:addImage", function(reportId, image)
--     if reports[reportId] then
--         reports[reportId].image = image
--     end
-- end)

RegisterNetEvent("s_reports:updateReportState", function(reportId, state)
    if reports[reportId] then
        reports[reportId].state = state
    end
end)