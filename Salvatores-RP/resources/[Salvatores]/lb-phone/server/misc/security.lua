local function validatePin(pin)
    if type(pin) ~= "string" then
        return false
    end
    if #pin ~= 4 then
        return false
    end
    return true
end

RegisterLegacyCallback("security:getIdentifier", function(playerId, callback)
    local identifier = GetIdentifier(playerId)
    callback(identifier)
end)

BaseCallback("security:setPin", function(playerId, phoneNumber, newPin, currentPin)
    if not validatePin(newPin) then
        debugprint("Failed to set pin: invalid type or length")
        return false
    end
    currentPin = currentPin or ""
    local affectedRows = MySQL.update.await(
        "UPDATE phone_phones SET pin = ? WHERE phone_number = ? AND (pin = ? OR pin IS NULL)",
        { newPin, phoneNumber, currentPin }
    )
    local success = affectedRows > 0
    debugprint(
        "phone:security:setPin",
        GetPlayerName(playerId),
        success,
        phoneNumber,
        newPin,
        currentPin
    )

    return success
end, false)

BaseCallback("security:removePin", function(playerId, phoneNumber, currentPin)
    if not validatePin(currentPin) then
        debugprint("Failed to remove pin: invalid type or length")
        return false
    end

    local affectedRows = MySQL.update.await(
        "UPDATE phone_phones SET pin = NULL, face_id = NULL WHERE phone_number = ? AND (pin = ? OR pin IS NULL)",
        { phoneNumber, currentPin }
    )

    return affectedRows > 0
end, false)

BaseCallback("security:verifyPin", function(playerId, phoneNumber, pinToVerify)
    if not validatePin(pinToVerify) then
        debugprint("Failed to verify pin: invalid type or length")
        return false
    end

    local storedPin = MySQL.scalar.await(
        "SELECT pin FROM phone_phones WHERE phone_number = ?",
        { phoneNumber }
    )
    local isValidPin = (storedPin == nil) or (storedPin == pinToVerify)
    debugprint(
        "phone:security:verifyPin",
        GetPlayerName(playerId),
        isValidPin,
        storedPin,
        pinToVerify
    )

    return isValidPin
end, false)

BaseCallback("security:enableFaceUnlock", function(playerId, phoneNumber, pin)
    if not validatePin(pin) then
        debugprint("Failed to enable face unlock: invalid type or length")
        return false
    end
    local identifier = GetIdentifier(playerId)
    local affectedRows = MySQL.update.await(
        "UPDATE phone_phones SET face_id = ? WHERE phone_number = ? AND pin = ?",
        { identifier, phoneNumber, pin }
    )

    return affectedRows > 0
end, false)

BaseCallback("security:disableFaceUnlock", function(playerId, phoneNumber, pin)
    if not validatePin(pin) then
        debugprint("Failed to disable face unlock: invalid type or length")
        return false
    end
    return MySQL.update.await(
        "UPDATE phone_phones SET face_id = NULL WHERE phone_number = ? AND (pin = ? OR pin IS NULL)",
        { phoneNumber, pin }
    )
end, false)

BaseCallback("security:verifyFace", function(playerId, phoneNumber)
    local identifier = GetIdentifier(playerId)
    local storedFaceId = MySQL.scalar.await(
        "SELECT face_id FROM phone_phones WHERE phone_number = ?",
        { phoneNumber }
    )

    debugprint(
        "phone:security:verifyFace",
        GetPlayerName(playerId),
        storedFaceId,
        identifier
    )
    return storedFaceId == identifier
end, false)

function ResetSecurity(phoneNumber)
    assert(type(phoneNumber) == "string", "Invalid argument #1 to ResetSecurity, expected string, got " .. type(phoneNumber))
    MySQL.update.await(
        "UPDATE phone_phones SET pin = NULL, face_id = NULL WHERE phone_number = ?",
        { phoneNumber }
    )
    local playerId = GetSourceFromNumber(phoneNumber)
    if playerId then
        TriggerClientEvent("phone:security:reset", playerId, phoneNumber)
    end
end

function GetPin(phoneNumber)
    assert(type(phoneNumber) == "string", "Invalid argument #1 to GetPin, expected string, got " .. type(phoneNumber))
    return MySQL.scalar.await("SELECT pin FROM phone_phones WHERE phone_number = ?", { phoneNumber })
end

exports("GetPin", GetPin)
exports("ResetSecurity", ResetSecurity)