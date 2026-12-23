local dispatchRegistry = {}
local idToJobMap = {}

local function getJobDispatches(jobName)
    if not dispatchRegistry[jobName] then
        dispatchRegistry[jobName] = {}
    end
    return dispatchRegistry[jobName]
end

local function generateUniqueDispatchId()
    local id = math.random(999999999)
    while idToJobMap[id] do
        id = math.random(999999999)
        Wait(0)
    end
    return id
end

local function validateDispatchOptions(options)
    if not options.time or options.time <= 0 then
        options.time = 300
    end
    if not options.job then
        options.job = "police"
    end

    assert(type(options) == "table", "AddDispatch: options must be a table")
    assert(options.priority == "high" or options.priority == "medium" or options.priority == "low", "AddDispatch: options.priority must be 'high', 'medium' or 'low'")
    assert(type(options.code) == "string", "AddDispatch: options.code must be a string")
    assert(type(options.title) == "string", "AddDispatch: options.title must be a string")
    assert(type(options.description) == "string", "AddDispatch: options.description must be a string")
    assert(options.location ~= nil, "AddDispatch: options.location must be a table")
    assert(type(options.location.label) == "string", "AddDispatch: options.location.label must be a string")
    local hasCoords = options.location.coords
    if hasCoords then
        assert(hasCoords.x ~= nil or hasCoords.y ~= nil, "AddDispatch: options.location.coords must be a vector2 or have x and y keys")
    end
    assert(type(options.time) == "number", "AddDispatch: options.time must be a number and greater than 0")
    return options
end

function AddDispatch(options)
    if not Config.DispatchEnabled then
        debugprint("AddDispatch: Config.DispatchEnabled is set to false")
        return false
    end

    options = validateDispatchOptions(options)

    if options.time > 3600 then
        if Config.LongDispatchWarning then
            local formattedMessage = FormatString(
                "A dispatch with the name {name} was added with a time of {time} seconds. This is over an hour. Note that dispatch time is in seconds, not milliseconds. To disable this warning, set Config.LongDispatchWarning to false.",
                { name = options.title, time = options.time }
            )
            infoprint("warning", formattedMessage)
        end
    end

    local dispatchId = generateUniqueDispatchId()
    local endTime = os.time() + options.time
    local timestamp = os.time() * 1000

    local newDispatch = {
        id = dispatchId,
        job = options.job,
        priority = options.priority,
        code = options.code,
        title = options.title,
        description = options.description,
        image = options.image,
        timestamp = timestamp,
        fields = options.fields,
        sound = options.sound,
        location = options.location,
        blip = options.blip,
        endTime = endTime,
        responders = {} 
    }

    local jobDispatches = getJobDispatches(options.job)
    jobDispatches[dispatchId] = newDispatch
    idToJobMap[dispatchId] = options.job

    TriggerClientEvent("tablet:addDispatch", -1, newDispatch)
    QueueDispatchForRemoval(dispatchId, options.time, endTime)

    local logMessage = Log(nil, "Dispatch", "info", L("BACKEND.LOGS.NEW_DISPATCH", { title = options.title }))
    Log(nil, "Dispatch", "info", logMessage, options, options.image)
    return dispatchId
end

function QueueDispatchForRemoval(dispatchId, durationSeconds, originalEndTime)
    debugprint("Queued dispatch", dispatchId, "for removal in", durationSeconds, "seconds")

    SetTimeout(durationSeconds * 1000, function()
        local jobName = idToJobMap[dispatchId]
        
        if not jobName then
            debugprint("QueueDispatchForRemoval: dispatch", dispatchId, "does not exit (not in dispatchIds)")
            return
        end

        local jobDispatches = dispatchRegistry[jobName]
        local currentDispatch = jobDispatches and jobDispatches[dispatchId]

        if not currentDispatch then
            debugprint("QueueDispatchForRemoval: dispatch", dispatchId, "does not exist (not in dispatches)")
            return
        end

        if currentDispatch.endTime == originalEndTime then
            RemoveDispatch(dispatchId)
        else
            debugprint("QueueDispatchForRemoval: dispatch", dispatchId, "has been updated, not removing. Current end time:", currentDispatch.endTime, "Original end time:", originalEndTime)
        end
    end)
end

function RemoveDispatch(dispatchId)
    local jobName = idToJobMap[dispatchId]

    if not jobName then
        debugprint("RemoveDispatch: no dispatchJob for ID", dispatchId)
        return false
    end

    local jobDispatches = dispatchRegistry[jobName]
    local dispatch = jobDispatches and jobDispatches[dispatchId]

    if not dispatch then
        debugprint("RemoveDispatch: no currentDispatch for ID", dispatchId)
        return false
    end

    debugprint("Removed dispatch", dispatchId, "for job", jobName)

    jobDispatches[dispatchId] = nil
    idToJobMap[dispatchId] = nil
    TriggerClientEvent("tablet:removeDispatch", -1, dispatchId)
    return true
end

function RemoveAllDispatches(jobName)
    if not jobName then
        debugprint("RemoveAllDispatches: job is nil")
        return false
    end

    local jobDispatches = dispatchRegistry[jobName]

    if not jobDispatches then
        debugprint("RemoveAllDispatches: no dispatches for job", jobName)
        return true
    end

    debugprint("Removing all dispatches for job", jobName)

    for dispatchId, _ in pairs(jobDispatches) do
        jobDispatches[dispatchId] = nil
        idToJobMap[dispatchId] = nil
    end

    TriggerClientEvent("tablet:removeAllDispatches", -1, jobName)
    return true
end

function UpdateDispatch(dispatchId, updates)
    local jobName = idToJobMap[dispatchId]
    local dispatch = jobName and dispatchRegistry[jobName][dispatchId]

    if not dispatch then
        return false
    end

    updates = validateDispatchOptions(updates)
    updates.job = jobName

    local newEndTime = os.time() + updates.time
    
    for key, value in pairs(updates) do
        dispatch[key] = value
    end
    dispatch.endTime = newEndTime

    TriggerClientEvent("tablet:updateDispatch", -1, dispatch)
    QueueDispatchForRemoval(dispatchId, updates.time, newEndTime)
    return true
end

function GetDispatch(dispatchId)
    local jobName = idToJobMap[dispatchId]
    if not jobName then
        return nil
    end
    return dispatchRegistry[jobName][dispatchId]
end

RegisterNetEvent("tablet:dispatch:respond", function(dispatchId)
    local sourceId = source
    local jobName = idToJobMap[dispatchId]
    local dispatch = jobName and dispatchRegistry[jobName][dispatchId]

    if not dispatch then
        return
    end

    local responderName = GetPlayerUnit(sourceId)
    if not responderName then
        local name, job = GetCharacterName(sourceId)
        responderName = name .. " " .. job
    end

    if jobName == "police" then
        if not HasPermission(sourceId, "Police", "dispatch", "view") then
            debugprint("Player does not have permission to view dispatches (police)", sourceId)
            return
        end
    elseif jobName == "ambulance" then
        if not HasPermission(sourceId, "Ambulance", "dispatch", "view") then
            debugprint("Player does not have permission to view dispatches (ambulance)", sourceId)
            return
        end
    end

    if table.contains(dispatch.responders, responderName) then
        debugprint("Player/unit has already responded to this dispatch", sourceId)
        return
    end

    table.insert(dispatch.responders, responderName)
    dispatchRegistry[jobName][dispatchId] = dispatch
    TriggerClientEvent("tablet:updateDispatch", -1, dispatch)
end)

BaseCallback("deleteDispatch", function(sourceId, _, dispatchId)
    local jobName = idToJobMap[dispatchId]
    if not jobName then
        debugprint("deleteDispatch: no dispatchJob (invalid dispatch?)", dispatchId)
        return false
    end

    local permissionJob = string.gsub(jobName, "^%l", string.upper)
    if not HasPermission(sourceId, permissionJob, "dispatch", "delete") then
        debugprint(sourceId, "does not have permission to delete dispatches")
        return false
    end

    return RemoveDispatch(dispatchId)
end)

BaseCallback("clearDispatches", function(sourceId, _, _)
    local jobName = nil
    if HasPermission(sourceId, "Police", "dispatch", "delete") then
        jobName = "police"
    elseif HasPermission(sourceId, "Ambulance", "dispatch", "delete") then
        jobName = "ambulance"
    else
        debugprint(sourceId, "does not have permission to clear dispatches")
        return false
    end
    return RemoveAllDispatches(jobName)
end)

RegisterNetEvent("lb-tablet:addDispatch", function(options)
    local sourceId = source
    if not Config.AllowClientDispatch then
        local playerName = GetPlayerName(sourceId)
        infoprint("error", playerName .. " | " .. sourceId .. " tried to add a dispatch from the client, but Config.AllowClientDispatch is set to false")
        return
    end
    AddDispatch(options)
end)

exports("AddDispatch", AddDispatch)
exports("UpdateDispatch", UpdateDispatch)
exports("GetDispatch", GetDispatch)
exports("RemoveDispatch", RemoveDispatch)