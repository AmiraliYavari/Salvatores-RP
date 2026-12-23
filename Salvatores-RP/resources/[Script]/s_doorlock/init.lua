Custom = {}
Framework = {}
Config = {}

local possibleResources = {
    framework = { "qb-core", "essentialmode" },
    lockpickSystem = { "qb-lockpick", "lockpick" }
}

local function isResourceLoaded(resName)
    return GetResourceState(resName) == "started"
end

local function findLoadedResource(list)
    for _, res in ipairs(list) do
        if isResourceLoaded(res) then
            return res
        end
    end
    return nil
end

local detected = {}
for key, list in pairs(possibleResources) do
    detected[key] = findLoadedResource(list)
end

if detected.framework == "essentialmode" then
    detected.framework = "esx"
end

detected.framework = detected.framework or "^1No framework resource found"
detected.lockpickSystem = detected.lockpickSystem or "^3No lockpick resource found^0"

Config.Framework = detected.framework
Config.LockpickSystem = detected.lockpickSystem

local playerLoadedEvents = {
    ["qb-core"] = "QBCore:Client:OnPlayerLoaded",
    ["esx"] = "esx:playerLoaded"
}

local function getCoreObject()
    if Config.Framework == "esx" then
        return exports["essentialmode"]:getSharedObject()
    elseif Config.Framework == "qb-core" then
        return exports["qb-core"]:GetCoreObject()
    elseif Config.Framework == "custom" then
        return Custom.GetCoreObject()
    end
    return nil
end

if IsDuplicityVersion() then
    Framework = getCoreObject()
    CreateThread(function()
        print("^3========================================================^0")
        print("* Framework: ^3" .. detected.framework .. "^0")
        print("* Lockpick: ^3" .. detected.lockpickSystem .. "^0")
        print("* Language: ^3" .. (Config.Language or "unknown") .. "^0")
        print("* Debug: " .. (Config.Debug and "^2Enabled" or "^1Disabled") .. "^0")
        print("^3========================================================^0")
    end)

    Framework = getCoreObject()

    local function onPlayerLoaded(...)
        TriggerEvent("s_doorlock:client:onPlayerLoad")
    end

    local eventName = playerLoadedEvents[Config.Framework]
    if eventName then
        RegisterNetEvent(eventName, onPlayerLoaded)
    end
else
    Framework = getCoreObject()

    local function onPlayerLoaded(...)
        TriggerEvent("s_doorlock:client:onPlayerLoad")
    end

    local eventName = playerLoadedEvents[Config.Framework]
    if eventName then
        RegisterNetEvent(eventName, onPlayerLoaded)
    end
end

function debugger(...)
    if Config.Debug then
        print("[^6DEBUG DOORLOCK^0]", ...)
    end
end
