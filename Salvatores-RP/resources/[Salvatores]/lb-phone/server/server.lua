local phoneToSource = {}
local sourceToPhone = {}
local cachedSettings = {}
local changedSettings = {}

function GenerateString(length)
    length = length or 15
    local str = ""
    for i = 1, length do
        if math.random(1, 2) == 1 then
            local char = string.char(math.random(97, 122))
            if math.random(1, 2) == 1 then
                char = char:upper()
            end
            str = str .. char
        else
            str = str .. math.random(0, 9)
        end
    end
    return str
end

function GenerateId(tableName, columnName)
    local uniqueId = nil
    local attempts = 0
    local maxAttempts = 100
    repeat
        uniqueId = GenerateString(5)
        local query = string.format("SELECT `%s` FROM `%s` WHERE `%s` = @id", columnName, tableName, columnName)
        local result = MySQL.Sync.fetchScalar(query, { ["@id"] = uniqueId })
        if result == nil then
            Wait(50)
        end
        attempts = attempts + 1
    until result == nil or attempts >= maxAttempts
    return uniqueId
end

function GeneratePhoneNumber()
    local prefixes = Config.PhoneNumber.Prefixes
    local phoneNumber = nil
    while not phoneNumber do
        local number = ""
        local length = Config.PhoneNumber.Length

        for i = 1, length do
            number = number .. math.random(0, 9)
        end

        if #prefixes > 0 then
            local randomPrefix = prefixes[math.random(1, #prefixes)]
            number = randomPrefix .. number
        end

        local query = "SELECT phone_number FROM phone_phones WHERE phone_number = @number"
        local result = MySQL.Sync.fetchScalar(query, { ["@number"] = number })
        if result == nil then
            phoneNumber = number
        else
            Wait(0)
        end
    end
    return phoneNumber
end

function GetSettings(phoneNumber)
    return cachedSettings[phoneNumber]
end

exports("GetSettings", GetSettings)

function SetSettings(phoneNumber, settings)
    if not settings then
        local oldSettings = cachedSettings[phoneNumber]
        if oldSettings then
            cachedSettings[phoneNumber] = nil
            if Config.CacheSettings ~= false then
                debugprint("Updating settings in database for", phoneNumber)
                local query = "UPDATE phone_phones SET settings = ? WHERE phone_number = ?"
                MySQL.update(query, { json.encode(cachedSettings[phoneNumber]), phoneNumber })
            end
        end
    end
    cachedSettings[phoneNumber] = settings
end

function SaveAllSettings()
    if Config.CacheSettings == false then
        return
    end
    infoprint("info", "Saving all settings")
    for phoneNumber, settings in pairs(cachedSettings) do
        if changedSettings[phoneNumber] then
            local query = "UPDATE phone_phones SET settings = ? WHERE phone_number = ?"
            MySQL.update(query, { json.encode(settings), phoneNumber })
        else
            debugprint("Not saving settings for", phoneNumber, "because no changes were made")
        end
    end
end

RegisterLegacyCallback("playerLoaded", function(source, callback)
    local playerId = GetIdentifier(source)
    if not playerId then
        debugprint("playerLoaded: no identifier for source", source)
        return callback()
    end
    debugprint(GetPlayerName(source), source, playerId, "triggered phone:playerLoaded")
    if not Config.Item.Unique then
        local existingPhone = MySQL.scalar.await(
            "SELECT phone_number FROM phone_phones WHERE id = ?",
            { playerId }
        )
        if existingPhone then
            local hasPhone = HasPhoneItem(source, existingPhone)
            if hasPhone then
                phoneToSource[existingPhone] = source
                sourceToPhone[source] = existingPhone
                TriggerEvent("lb-phone:numberChanged", source, existingPhone)
                MySQL.update(
                    "UPDATE phone_phones SET last_seen = CURRENT_TIMESTAMP WHERE phone_number = ?",
                    { existingPhone }
                )
            end
        end
        return callback(existingPhone)
    end
    local lastPhone = MySQL.scalar.await(
        "SELECT phone_number FROM phone_last_phone WHERE id = ?",
        { playerId }
    )
    debugprint("result from phone_last_phone:", lastPhone)
    if lastPhone then
        debugprint("checking if", source, "has phone with metadata for last phone number equipped")
        local hasPhone = HasPhoneItem(source, lastPhone)
        if hasPhone then
            debugprint(source, "has phone with metadata")
            phoneToSource[lastPhone] = source
            sourceToPhone[source] = lastPhone
            TriggerEvent("lb-phone:numberChanged", source, lastPhone)
            MySQL.update(
                "UPDATE phone_phones SET last_seen = CURRENT_TIMESTAMP WHERE phone_number = ?",
                { lastPhone }
            )
            return callback(lastPhone)
        end
        debugprint(source, "doesn't have phone with metadata for last phone number equipped")
    end
    debugprint("checking if", source, "has an empty phone")
    local hasEmptyPhone = HasPhoneItem(source)
    if not hasEmptyPhone then
        debugprint(source, "does not have an empty phone")
        return callback()
    end
    debugprint(source, "does have an empty phone, checking if they have an existing phone from pre-unique phone")
    local existingPhone = MySQL.scalar.await(
        "SELECT phone_number FROM phone_phones WHERE id = ? AND assigned = FALSE",
        { playerId }
    )

    if existingPhone then
        local success = SetPhoneNumber(source, existingPhone)
        if success then
            debugprint(source, "does have an existing phone from pre-unique phone")
            MySQL.update(
                "UPDATE phone_phones SET assigned = TRUE, last_seen = CURRENT_TIMESTAMP WHERE phone_number = ?",
                { existingPhone }
            )
            MySQL.update(
                "INSERT INTO phone_last_phone (id, phone_number) VALUES (?, ?)",
                { playerId, existingPhone }
            )
            phoneToSource[existingPhone] = source
            sourceToPhone[source] = existingPhone
            TriggerEvent("lb-phone:numberChanged", source, existingPhone)
            return callback(existingPhone)
        end
    end
    debugprint(source, "does not have an existing phone from pre-unique phone, or failed to set number to item metadata")
    return callback()
end)

RegisterLegacyCallback("setLastPhone", function(source, callback, newNumber)
    local playerId = GetIdentifier(source)
    local currentNumber = GetEquippedPhoneNumber(source)
    debugprint(
        DebugPlayerName(source),
        playerId,
        "triggered phone:setLastPhone. old number:",
        currentNumber,
        "new number:",
        newNumber
    )
    SaveBattery(source)
    if not newNumber then
        if playerId then
            MySQL.update("DELETE FROM phone_last_phone WHERE id = ?", { playerId })
        end

        if currentNumber then
            phoneToSource[currentNumber] = nil
            sourceToPhone[source] = nil
            TriggerEvent("lb-phone:numberChanged", source)
            local player = Player(source)
            player.state.phoneOpen = false
            player.state.phoneName = nil
            player.state.phoneNumber = nil

            local settings = GetSettings(currentNumber)
            if settings then
                SetSettings(currentNumber, nil)
            end
        end
        return callback()
    end

    if not playerId then
        debugprint("setLastPhone: no identifier for source", source)
        return callback()
    end

    if phoneToSource[newNumber] and phoneToSource[newNumber] ~= source then
        return callback()
    end

    local phoneExists = MySQL.scalar.await(
        "SELECT 1 FROM phone_phones WHERE phone_number = ?",
        { newNumber }
    )

    if not phoneExists then
        infoprint("warning",
            GetPlayerName(source) .. " | " .. source ..
            " tried to use a phone with a number that doesn't exist. " ..
            "This usually happens when you delete the phone from phone_phones, " ..
            "without deleting the phone item from the player's inventory. Phone number: " .. newNumber
        )
        return callback()
    end

    MySQL.update.await(
        "INSERT INTO phone_last_phone (id, phone_number) VALUES (?, ?) ON DUPLICATE KEY UPDATE phone_number = ?",
        { playerId, newNumber, newNumber }
    )

    if currentNumber then
        phoneToSource[currentNumber] = nil
        sourceToPhone[source] = nil

        local oldSettings = GetSettings(currentNumber)
        if oldSettings then
            SetSettings(currentNumber, nil)
        end
    end

    phoneToSource[newNumber] = source
    sourceToPhone[source] = newNumber
    TriggerEvent("lb-phone:numberChanged", source, newNumber)
    callback()
end)

RegisterLegacyCallback("generatePhoneNumber", function(source, callback)
    local playerId = GetIdentifier(source)

    debugprint(
        GetPlayerName(source),
        source,
        playerId,
        "wants to generate a phone number"
    )

    if Config.Item.Unique then
        debugprint("unique phones enabled, checking if",
            GetPlayerName(source),
            "has a phone item without a number assigned"
        )

        local hasPhone = HasPhoneItem(source)
        if not hasPhone then
            debugprint(GetPlayerName(source),
                "does not have a phone item without a number assigned"
            )
            return callback()
        end

        local phoneId = GenerateId("phone_phones", "id")
        playerId = phoneId
    else
        local existingPhone = MySQL.scalar.await(
            "SELECT phone_number FROM phone_phones WHERE id = ?",
            { playerId }
        )

        if existingPhone then
            infoprint("warning",
                GetPlayerName(source),
                "wants to generate a phone number, but they already have one. " ..
                "Please set Config.Debug to true, and send the full log in customer-support " ..
                "if this happens again."
            )

            phoneToSource[existingPhone] = source
            sourceToPhone[source] = existingPhone
            TriggerEvent("lb-phone:numberChanged", source, existingPhone)
            return callback(existingPhone)
        end
    end

    local newNumber = GeneratePhoneNumber()

    MySQL.update.await(
        "INSERT INTO phone_phones (id, owner_id, phone_number) VALUES (?, ?, ?)",
        { playerId, playerId, newNumber }
    )

    TriggerEvent("lb-phone:phoneNumberGenerated", source, newNumber)

    if Config.Item.Unique then
        SetPhoneNumber(source, newNumber)

        MySQL.update.await(
            "UPDATE phone_phones SET assigned = TRUE WHERE phone_number = ?",
            { newNumber }
        )

        MySQL.update.await(
            "INSERT INTO phone_last_phone (id, phone_number) VALUES (?, ?) ON DUPLICATE KEY UPDATE phone_number = ?",
            { GetIdentifier(source), newNumber, newNumber }
        )
    end

    phoneToSource[newNumber] = source
    sourceToPhone[source] = newNumber
    TriggerEvent("lb-phone:numberChanged", source, newNumber)
    callback(newNumber)
end)

RegisterLegacyCallback("getPhone", function(source, callback, phoneNumber)
    debugprint(GetPlayerName(source), "triggered phone:getPhone. checking if they have an item")

    local hasItem = HasPhoneItem(source, phoneNumber)
    if not hasItem then
        debugprint(GetPlayerName(source), "does not have an item")
        return callback()
    end

    debugprint(GetPlayerName(source), "has an item, getting phone data")

    local phoneData = MySQL.single.await(
        "SELECT owner_id, is_setup, settings, `name`, battery FROM phone_phones WHERE phone_number = ?",
        { phoneNumber }
    )

    if not phoneData then
        debugprint(GetPlayerName(source), "does not have any phone data")
        return callback()
    end

    if phoneData.settings then
        local cached = GetSettings(phoneNumber)
        local settings = cached or phoneNumber

        if not cached then
            settings = json.decode(phoneData.settings)
        end

        phoneData.settings = settings

        if not cached then
            SetSettings(phoneNumber, phoneData.settings)
        end
    end

    local player = Player(source)
    player.state.phoneName = phoneData.name

    debugprint(GetPlayerName(source), "has phone data")

    if not phoneData.owner_id then
        debugprint(GetPlayerName(source), "'s phone does not have an owner, setting owner to", playerId)

        local ownerId = GetIdentifier(source)
        MySQL.update(
            "UPDATE phone_phones SET owner_id = ? WHERE phone_number = ?",
            { ownerId, phoneNumber }
        )
    end

    callback(phoneData)
end)

function GetEquippedPhoneNumber(source)
    return sourceToPhone[source]
end

function GetSourceFromNumber(phoneNumber)
    if not phoneNumber then
        return false
    end
    return phoneToSource[phoneNumber] or false
end

exports("GetSourceFromNumber", GetSourceFromNumber)

RegisterLegacyCallback("isAdmin", function(source, callback)
    local isAdmin, _ = IsAdmin(source)
    callback(isAdmin, _)
end)

RegisterLegacyCallback("getCharacterName", function(source, callback)
    local firstname, lastname = GetCharacterName(source)
    callback({
        firstname = firstname,
        lastname = lastname
    })
end)

local latestVersion = nil
PerformHttpRequest("https://loaf-scripts.com/versions/phone/version.json",
    function(responseCode, responseBody, responseHeaders, responseError)
        if responseCode ~= 200 then
            debugprint("Failed to get latest script version")
            debugprint("Status:", responseCode)
            debugprint("Body:", responseBody)
            debugprint("Headers:", responseHeaders)
            debugprint("Error:", responseError)
            return
        end
        local data = json.decode(responseBody)
        latestVersion = data.latest
    end, "GET")

RegisterCallback("getLatestVersion", function()
    return latestVersion
end)

RegisterNetEvent("phone:finishedSetup", function(settings)
    local source = source
    local phoneNumber = GetEquippedPhoneNumber(source)
    if not phoneNumber then
        return
    end

    SetSettings(phoneNumber, settings)

    MySQL.update(
        "UPDATE phone_phones SET is_setup = true, settings = ? WHERE phone_number = ?",
        { json.encode(settings), phoneNumber }
    )

    if Config.AutoCreateEmail then
        GenerateEmailAccount(source, phoneNumber)
    end
end)

RegisterNetEvent("phone:setName", function(newName)
    local source = source
    local phoneNumber = GetEquippedPhoneNumber(source)
    if not phoneNumber then
        debugprint("phone:setName: no phone number for source", source)
        return
    end

    if Config.NameFilter then
        local validName = newName:match(Config.NameFilter)
        if not validName then
            infoprint("warning",
                "Player " .. GetPlayerName(source) ..
                " tried to set an invalid phone name: " .. newName
            )

            local firstname, lastname = GetCharacterName(source)
            newName = L("BACKEND.MISC.X_PHONE", { name = firstname, lastname = lastname })
        end
    end

    MySQL.Async.execute(
        "UPDATE phone_phones SET `name`=@name WHERE phone_number=@phoneNumber",
        { ["@phoneNumber"] = phoneNumber, ["@name"] = newName }
    )

    if Config.Item.Unique and SetItemName then
        SetItemName(source, phoneNumber, newName)
    end

    local settings = GetSettings(phoneNumber)
    if settings then
        settings.name = newName
    end

    local player = Player(source)
    player.state.phoneName = newName
end)

BaseCallback("setSettings", function(source, phoneNumber, settings)
    debugprint(source, "saving settings for phone number", phoneNumber)

    changedSettings[phoneNumber] = true

    SetSettings(phoneNumber, settings)

    if Config.CacheSettings == false then
        MySQL.update("UPDATE phone_phones SET settings = ? WHERE phone_number = ?",
            { json.encode(settings), phoneNumber })
    end
end)

RegisterNetEvent("phone:togglePhone", function(isOpen)
    local source = source

    local player = Player(source)
    player.state.phoneOpen = isOpen

    local phoneNumber = GetEquippedPhoneNumber(source)
    if not phoneNumber then
        debugprint("phone:togglePhone: no phone number for source", source)
        return
    end

    player.state.phoneNumber = phoneNumber
end)

RegisterNetEvent("phone:toggleFlashlight", function(isOn)
    local source = source
    local player = Player(source)
    player.state.flashlight = isOn
end)

AddEventHandler("playerDropped", function()
    local source = source
    local phoneNumber = GetEquippedPhoneNumber(source)
    if phoneNumber then
        Wait(1000)
        SetSettings(phoneNumber, cachedSettings[phoneNumber])
        phoneToSource[phoneNumber] = nil
        sourceToPhone[source] = nil
        TriggerEvent("lb-phone:numberChanged", source)
    end
end)

AddEventHandler("onResourceStop", function(resourceName)
    local currentResource = GetCurrentResourceName()
    if resourceName ~= currentResource then
        return
    end
    SaveAllSettings()
end)

AddEventHandler("txAdmin:events:serverShuttingDown", function()
    SaveAllSettings()
end)

function FactoryReset(phoneNumber)
    MySQL.update.await("DELETE FROM phone_logged_in_accounts WHERE phone_number = ?", { phoneNumber })

    local affected = MySQL.update.await("UPDATE phone_phones SET is_setup = false, settings = NULL, pin = NULL, face_id = NULL WHERE phone_number = ?",
        { phoneNumber }
    )
    local source = phoneToSource[phoneNumber]
    if affected > 0 and source then
        TriggerEvent("lb-phone:factoryReset", source, phoneNumber)
        TriggerClientEvent("phone:factoryReset", source)
        SetSettings(phoneNumber, nil)
        phoneToSource[phoneNumber] = nil
        sourceToPhone[source] = nil
        TriggerEvent("lb-phone:numberChanged", source)
    end
end

RegisterNetEvent("phone:factoryReset", function()
    local source = source
    local phoneNumber = GetEquippedPhoneNumber(source)
    if not phoneNumber then
        return
    end
    FactoryReset(phoneNumber)
end)

exports("FactoryReset", FactoryReset)