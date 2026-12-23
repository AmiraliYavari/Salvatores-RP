local flashlightEnabled = false
local drawFlashlight = DrawFlashlight

local function setFlashlight(state)
    local previous = flashlightEnabled
    flashlightEnabled = state == true
    if flashlightEnabled == previous then return end

    TriggerServerEvent("phone:toggleFlashlight", flashlightEnabled)
    if not flashlightEnabled then return end

    Citizen.CreateThreadNow(function()
        local ped = PlayerPedId()
        while flashlightEnabled do
            if phoneOpen then
                drawFlashlight(ped)
            else
                Wait(500)
            end
            Wait(0)
        end
    end)
end

RegisterNUICallback("toggleFlashlight", function(data, cb)
    setFlashlight(data.toggled)
    SetTimeout(100, function()
        cb(flashlightEnabled)
    end)
end)

exports("ToggleFlashlight", function(state)
    if not phoneOpen then return end
    setFlashlight(state)
    SendReactMessage("toggleFlashlight", flashlightEnabled)
end)

exports("GetFlashlight", function()
    return flashlightEnabled == true
end)

if not Config.SyncFlash then return end

local activeFlashlights = {}

local interval = Interval.new(Interval, function()
    for _, ped in pairs(activeFlashlights) do
        drawFlashlight(ped)
    end
end, 0, false)

interval.onStart = function()
    debugprint("Started drawing flashlights")
end

interval.onStop = function()
    debugprint("Stopped drawing flashlights")
end

AddStateBagChangeHandler("flashlight", nil, function(bagName, _, value, _, _)
    local serverId, ped = GetPlayerDataFromStateBag(bagName)
    if serverId then
        local myServerId = GetPlayerServerId(PlayerId())
        if serverId == myServerId then return end
    end

    if value then
        activeFlashlights[serverId] = ped
    else
        activeFlashlights[serverId] = nil
    end

    interval:toggle(next(activeFlashlights) ~= nil)
end)

RegisterNetEvent("onPlayerDropped", function(serverId)
    activeFlashlights[serverId] = nil
    interval:toggle(next(activeFlashlights) ~= nil)
end)
