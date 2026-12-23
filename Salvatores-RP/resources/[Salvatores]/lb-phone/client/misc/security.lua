local cachedPin = nil
local cachedFaceData = nil
local cachedIdentifier = nil

function ResetSecurity()
    debugprint("ResetSecurity triggered")
    cachedPin = nil
    cachedFaceData = nil
    cachedIdentifier = nil
    SendReactMessage("resetSecurity")
end

function GetIdentifier()
    if not cachedIdentifier then
        cachedIdentifier = AwaitCallback("security:getIdentifier")
        debugprint("getIdentifier:", cachedIdentifier)
    end
    return cachedIdentifier or "unknown"
end

function ValidatePin(pin)
    if pin and type(pin) == "string" then
        if #pin ~= 4 then
            debugprint("invalid data.pin: invalid length", pin)
            return false
        end
        local numericPin = tonumber(pin)
        if not numericPin then
            debugprint("invalid data.pin: failed to convert to number", pin)
            return false
        end
        return true
    end
    return false
end

RegisterNUICallback("Security", function(data, callback)
    local action = data.action
    debugprint("Security:", action or "")
    if action == "setPin" then
        local newPin = data.pin
        if newPin == cachedPin then
            debugprint("Failed to set pin: new pin is the same as the old pin")
            callback(false)
            return
        end
        if not ValidatePin(newPin) then
            debugprint("Failed to set pin: invalid pin")
            callback(false)
            return
        end
        local success = AwaitCallback("security:setPin", newPin, cachedPin)
        if success then
            debugprint("Successfully set pin to", newPin)
            cachedPin = newPin
        else
            debugprint("Failed to set pin")
        end
        callback(success)
    elseif action == "removePin" then
        local success = AwaitCallback("security:removePin", cachedPin)
        if success then
            ResetSecurity()
        end
        callback(success)
    elseif action == "verifyPin" then
        if cachedPin then
            debugprint("Has cached pin", cachedPin, data.pin)
            callback(cachedPin == data.pin)
            return
        end
        if not ValidatePin(data.pin) then
            debugprint("Failed to verify pin: invalid pin")
            callback(false)
            return
        end
        local success = AwaitCallback("security:verifyPin", data.pin)
        debugprint("security:verifyPin returned:", success)
        if success then
            debugprint("Correct pin, caching it", data.pin)
            cachedPin = data.pin
        end
        callback(success)
    elseif action == "setFaceId" then
        if not cachedPin or cachedPin ~= data.pin then
            debugprint("Failed to enable Face Unlock: incorrect pin")
            debugprint(cachedPin, data.pin)
            callback(false)
            return
        end
        debugprint("Correct pin, triggering enableFaceUnlock")
        TriggerCallback("security:enableFaceUnlock", callback, data.pin)
    elseif action == "removeFaceId" then
        if not cachedPin or cachedPin ~= data.pin then
            debugprint("Failed to disable Face Unlock: incorrect pin")
            callback(false)
            return
        end
        debugprint("Correct pin, triggering disableFaceUnlock")
        TriggerCallback("security:disableFaceUnlock", callback, data.pin)
    elseif action == "verifyFace" then
        if IsFaceObstructed() then
            debugprint("Face is obstructed")
            callback(false)
            return
        end

        if not cachedIdentifier then
            GetIdentifier()
        end

        if cachedFaceData then
            debugprint("Has cached face, returning:", cachedFaceData == cachedIdentifier)
            callback(cachedFaceData == cachedIdentifier)
            return
        end

        local success = AwaitCallback("security:verifyFace")
        debugprint("security:verifyFace returned:", success)
        if success then
            cachedFaceData = cachedIdentifier
        end
        callback(success)
    elseif action == "factoryReset" then
        TriggerServerEvent("phone:factoryReset")
    end
end)

RegisterNetEvent("phone:factoryReset", function()
    OnDeath()
    ResetSecurity()
    FetchPhone()
end)

RegisterNetEvent("phone:security:reset", function(phoneId)
    if phoneId == currentPhone then
        ResetSecurity()
        Wait(500)
        FetchPhone()
    end
end)