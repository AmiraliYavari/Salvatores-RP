-- Housing System Library (Server-Side)
-- Core utility functions for permissions, billing, keys, and notifications

local hasWarnedAboutInventory = false
library = {}

-- ============================================================================
-- DEBUG & UTILITY FUNCTIONS
-- ============================================================================

-- Debug logging with level support
function library.Debug(message, level)
    if not Config.Debug then return end

    if level then
        if level == "error" then
            error(message)
        elseif level == "warn" then
            warn(message)
        end
    else
        print(message)
    end
end

-- Pretty-print tables as JSON
function library.Dump(data)
    return json.encode(data, { indent = true })
end

-- Round number to specified decimal places
function library.Round(number, decimals)
    decimals = decimals or 0
    local multiplier = 10 ^ decimals
    return math.floor(number * multiplier + 0.5) / multiplier
end

-- Send notification to client (message, time, type)
function library.Notification(source, message, type, time)
    time = time or 5000
    TriggerClientEvent("vms_housing:notification", source, message, time, type)
end

-- ============================================================================
-- FRAMEWORK INTEGRATION
-- ============================================================================

-- Register server callback (ESX/QB-Core compatibility)
function library.RegisterCallback(name, callback, ...)
    if not Core then
        print("^1[s_housing] ERROR: Core is nil! Cannot register callback^7")
        return
    end

    if Config.Core == "ESX" then
        if Core.RegisterServerCallback then
            Core.RegisterServerCallback(name, callback, ...)
        else
            print("^1[s_housing] ERROR: Core.RegisterServerCallback not found^7")
        end
    elseif Config.Core == "QB-Core" then
        if Core.Functions and Core.Functions.CreateCallback then
            Core.Functions.CreateCallback(name, callback, ...)
        else
            print("^1[s_housing] ERROR: Core.Functions.CreateCallback not found^7")
        end
    else
        print("^1[s_housing] ERROR: Unknown framework: " .. tostring(Config.Core) .. "^7")
    end
end

-- Check if player has creator permissions
function library.HasCreatorPermissions(player)
    local playerJob = SV.GetPlayerJob(player, "name")
    local requiredJob = Config.HousingCreator and Config.HousingCreator.RequiredJob
    return playerJob == requiredJob
end

-- Random chance roller (returns true if chance succeeds)
function library.DrawChance(chance)
    if not chance or not tonumber(chance) then
        return false
    end

    local roll = math.random() * 100
    return chance > roll
end

-- ============================================================================
-- KEY MANAGEMENT
-- ============================================================================

-- Check if player has keys to a property
function library.HasKeys(source, identifier, propertyId, keySerialNumber)
    local property = Properties[propertyId]
    if not property then
        return false
    end

    if Config.UseKeysOnItem then
        local player = SV.GetPlayer(source)

        -- Check specific key serial number
        if keySerialNumber then
            local propertyIdFromKey, serialFromKey = string.match(keySerialNumber, "^(.-)%-(.+)$")

            if tostring(propertyId) ~= tostring(propertyIdFromKey) then
                return false
            end

            -- Verify serial is in keys list
            if string.find(property.keys, serialFromKey) then
                -- Check if player has the physical key item
                if SV.GetItem(source, player, "house_key", { keySerialNumber = keySerialNumber }, "key") then
                    return true
                end
            end
        else
            -- Check any key for this property
            local keysList = json.decode(property.keys)
            for i = 1, #keysList do
                if SV.GetItem(source, player, "house_key", { keySerialNumber = keysList[i] }, "key") then
                    return true
                end
            end
        end
    else
        -- Simple identifier-based check
        if property.owner == identifier then
            return true
        end

        if property.renter == identifier then
            return true
        end

        if property.keys and string.find(property.keys, identifier) then
            return true
        end

        return false
    end
end

-- Generate unique key serial number
function library.GenerateKeySerialNumber(propertyId)
    if not Config.UseKeysOnItem then return end

    -- Generate random letter
    local function randomLetter()
        local letters = {
            "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M",
            "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"
        }
        return letters[math.random(#letters)]
    end

    -- Format: PROPERTYID-####ABC###
    local serialNumber = propertyId .. "-" ..
        math.random(1000, 9999) ..
        randomLetter() ..
        randomLetter() ..
        randomLetter() ..
        math.random(100, 999)

    -- Ensure uniqueness
    if string.find(json.encode(Properties[propertyId].keys), serialNumber) then
        return library.GenerateKeySerialNumber(propertyId)
    end

    return serialNumber
end

-- ============================================================================
-- STORAGE REGISTRATION
-- ============================================================================

-- Register storage with inventory system
function library.RegisterStorage(storageData)
    if RegisterStorage then
        RegisterStorage(storageData)
    else
        if not hasWarnedAboutInventory then
            hasWarnedAboutInventory = true
            warn("Compatible Inventory is missing!")
            print("Adjust it on ^5vms_housing/integration/[inventory]^7")
        end
    end
end

-- ============================================================================
-- BILLING SYSTEM
-- ============================================================================

-- Handle electricity usage when month changes
function library.HandleLightStateMonthOverlap(propertyId)
    if not Config.UseServiceBills then return end

    local property = GetProperty(propertyId)
    if not property then return end

    local metadata = property.metadata or {}

    -- Verify light is on and has start time
    if not metadata.lightState or not metadata.lightStartTime then
        return
    end

    local currentTime = os.time()
    local lightStartTime = metadata.lightStartTime

    -- Get current and start month/year
    local currentMonth = tonumber(os.date("%m", currentTime))
    local currentYear = tonumber(os.date("%Y", currentTime))
    local startMonth = tonumber(os.date("%m", lightStartTime))
    local startYear = tonumber(os.date("%Y", lightStartTime))

    -- Check if still same month
    if currentMonth == startMonth and currentYear == startYear then
        return
    end

    -- Calculate start of current month
    local monthStart = os.time({
        day = 1,
        month = currentMonth,
        year = currentYear,
        hour = 0,
        min = 0,
        sec = 0
    })

    -- Light started before current month
    if lightStartTime >= monthStart then
        return
    end

    -- Calculate usage time in previous month
    local usageTime = monthStart - lightStartTime
    if usageTime <= 0 then return end

    -- Get previous month period
    local prevMonth = currentMonth - 1
    local prevYear = currentYear
    if prevMonth <= 0 then
        prevMonth = 12
        prevYear = prevYear - 1
    end

    local previousPeriod = string.format("%02d:%04d", prevMonth, prevYear)

    -- Find previous month's bill
    local bills = property.bills or {}
    local previousBill = nil

    for i = 1, #bills do
        if bills[i].period == previousPeriod and bills[i].type == "services" then
            previousBill = bills[i]
            break
        end
    end

    if previousBill then
        local billDetails = json.decode(previousBill.details or "{}")
        local regionConfig = Config.Regions[property.region] or Config.NoRegion

        -- Add electricity usage to previous month
        billDetails.electricityUsage = (billDetails.electricityUsage or 0) + usageTime
        billDetails.electricity = (billDetails.electricity or 0) + (usageTime * regionConfig.electricity.rate)

        -- Recalculate total
        previousBill.total = (billDetails.electricity or 0) +
            (billDetails.water or 0) +
            (billDetails.internet or 0)
        previousBill.details = json.encode(billDetails)

        -- Update database
        MySQL.update.await(
            "UPDATE houses_bills SET details = ?, total = ? WHERE id = ? AND type = ?",
            { json.encode(billDetails), previousBill.total, previousBill.id, "services" }
        )
    end

    -- Reset light start time to current month start
    metadata.lightStartTime = monthStart
end

-- Get property helper function
local function GetProperty(propertyId)
    if not propertyId then
        return nil
    end

    return Properties and Properties[tostring(propertyId)] or nil
end

-- Generate monthly service bill
function library.GenerateMonthlyBill(propertyId, period)
    if not Config.UseServiceBills then return end

    local property = GetProperty(propertyId)
    if not property then
        return nil
    end

    local metadata = property.metadata or {}
    local waterUsage = metadata.waterUsage or 0
    local regionConfig = Config.Regions[property.region] or Config.NoRegion

    -- Calculate costs
    local electricityCost = 0
    local waterCost = waterUsage * regionConfig.water.rate
    local internetCost = regionConfig.internet.flatRate
    local totalCost = electricityCost + waterCost + internetCost

    local billDetails = {
        electricityUsage = 0,
        electricity = electricityCost,
        waterUsage = waterUsage,
        water = waterCost,
        internet = internetCost,
        rateInfo = {
            electricity = library.Round(regionConfig.electricity.rate, 5),
            water = library.Round(regionConfig.water.rate, 5),
            internet = library.Round(regionConfig.internet.flatRate, 5)
        }
    }

    local detailsJson = json.encode(billDetails)

    -- Try to insert bill
    local success, insertId = pcall(function()
        return MySQL.insert.await([[
            INSERT INTO houses_bills (house_id, period, type, total, paid, details)
            VALUES (?, ?, ?, ?, ?, ?)
        ]], {
            tonumber(propertyId),
            period,
            "services",
            totalCost,
            0,
            detailsJson
        })
    end)

    if success and insertId then
        -- Reset water usage
        metadata.waterUsage = 0

        return {
            id = insertId,
            house_id = propertyId,
            period = period,
            type = "services",
            total = totalCost,
            paid = 0,
            paid_at = nil,
            details = detailsJson
        }
    else
        -- Bill already exists, fetch it
        return MySQL.single.await([[
            SELECT * FROM houses_bills WHERE house_id = ? AND period = ? AND type = ?
        ]], { tonumber(propertyId), period, "services" })
    end
end

-- Generate rent bill
function library.GenerateRentBill(propertyId, period, isPaid)
    local property = GetProperty(propertyId)
    if not property or not property.renter then
        return nil
    end

    local rentPrice = (property.rental and property.rental.price) or 0
    if rentPrice <= 0 then
        return nil
    end

    local billDetails = { rent = rentPrice }
    local detailsJson = json.encode(billDetails)

    -- Try to insert bill
    local success, insertId = pcall(function()
        return MySQL.insert.await([[
            INSERT INTO houses_bills (house_id, period, type, total, paid, details)
            VALUES (?, ?, ?, ?, ?, ?)
        ]], {
            tonumber(propertyId),
            period,
            "rent",
            rentPrice,
            (isPaid ~= nil and isPaid) and 1 or 0,
            detailsJson
        })
    end)

    if success and insertId then
        return {
            id = insertId,
            house_id = propertyId,
            period = period,
            type = "rent",
            total = rentPrice,
            paid = (isPaid ~= nil and isPaid) and 1 or 0,
            paid_at = (isPaid ~= nil and os.time()) or nil,
            details = detailsJson
        }
    else
        -- Bill already exists, fetch it
        return MySQL.single.await([[
            SELECT * FROM houses_bills WHERE house_id = ? AND period = ? AND type = ?
        ]], { tonumber(propertyId), period, "rent" })
    end
end

-- Get or create bills for current period
function library.GetOrCreateBills(propertyId, isPaidRent)
    local property = GetProperty(propertyId)
    if not property then
        return {}
    end

    library.HandleLightStateMonthOverlap(propertyId)

    local currentPeriod = os.date("%m:%Y")
    local weekPeriod = GetWeekPeriod()

    -- Determine rent period
    local rentPeriod = currentPeriod
    if property.rental and property.rental.cycle == "weekly" and weekPeriod then
        rentPeriod = weekPeriod
    end

    local hasServiceBill = false
    local hasRentBill = false

    -- Check existing bills
    for _, bill in ipairs(property.bills or {}) do
        if bill.period == currentPeriod and bill.type == "services" then
            hasServiceBill = true
        end

        if bill.period == rentPeriod and bill.type == "rent" and property.renter then
            hasRentBill = true
        end
    end

    -- Generate service bill if missing
    if not hasServiceBill then
        local serviceBill = library.GenerateMonthlyBill(propertyId, currentPeriod)
        if serviceBill then
            table.insert(property.bills, 1, serviceBill)
            if serviceBill.period ~= currentPeriod then
                property.unpaidBills = (property.unpaidBills or 0) + 1
            end
        end
    end

    -- Generate rent bill if missing
    if not hasRentBill then
        local rentBill = library.GenerateRentBill(propertyId, rentPeriod, isPaidRent)
        if rentBill then
            table.insert(property.bills, 1, rentBill)
            if not isPaidRent then
                property.unpaidRentBills = (property.unpaidRentBills or 0) + 1
            end
        end
    end

    return property.bills
end

-- Apply current electricity usage to bill
function library.ApplyCurrentLightUsage(propertyId, newStartTime, shouldSaveMetadata)
    if not Config.UseServiceBills then return end

    local property = GetProperty(propertyId)
    if not property then
        return false
    end

    -- Verify light is on and has start time
    if not property.metadata.lightState or not property.metadata.lightStartTime then
        return false
    end

    local currentTime = os.time()
    local lightStartTime = property.metadata.lightStartTime
    local usageTime = currentTime - lightStartTime

    if usageTime <= 0 then
        return false
    end

    local currentPeriod = os.date("%m:%Y", currentTime)
    local regionConfig = Config.Regions[property.region] or Config.NoRegion
    local electricityRate = regionConfig.electricity.rate

    -- Find current month's bill
    local currentBill = nil
    for _, bill in ipairs(property.bills or {}) do
        if bill.period == currentPeriod and bill.type == "services" then
            currentBill = bill
            break
        end
    end

    -- Create bill if it doesn't exist
    if not currentBill then
        currentBill = library.GenerateMonthlyBill(propertyId, currentPeriod)
        table.insert(property.bills, 1, currentBill)
    end

    -- Update bill details
    local billDetails = json.decode(currentBill.details or "{}")
    billDetails.electricityUsage = (billDetails.electricityUsage or 0) + usageTime
    billDetails.electricity = library.Round(
        (billDetails.electricity or 0) + (usageTime * electricityRate),
        6
    )

    -- Recalculate total
    currentBill.total = library.Round((billDetails.electricity or 0), 3) +
        library.Round((billDetails.water or 0), 3) +
        library.Round((billDetails.internet or 0), 3)
    currentBill.details = json.encode(billDetails)

    -- Update database
    MySQL.update.await(
        "UPDATE houses_bills SET details = ?, total = ? WHERE id = ? AND type = ?",
        { currentBill.details, currentBill.total, currentBill.id, "services" }
    )

    -- Update light start time
    property.metadata.lightStartTime = newStartTime

    if shouldSaveMetadata then
        MySQL.update.await("UPDATE houses SET metadata = ? WHERE id = ?", {
            json.encode(property.metadata),
            tonumber(propertyId)
        })
    end

    return true
end

-- Apply water usage to current bill
function library.ApplyWaterUsage(propertyId, waterAmount)
    if not Config.UseServiceBills then return end

    local property = GetProperty(propertyId)
    if not property then
        return false
    end

    if not waterAmount or waterAmount <= 0 then
        return false
    end

    local currentTime = os.time()
    local currentPeriod = os.date("%m:%Y", currentTime)
    local regionConfig = Config.Regions[property.region] or Config.NoRegion
    local waterRate = regionConfig.water.rate

    -- Find current bill
    local currentBill = nil
    for _, bill in ipairs(property.bills or {}) do
        if bill.period == currentPeriod then
            currentBill = bill
            break
        end
    end

    -- Create bill if missing
    if not currentBill then
        currentBill = library.GenerateMonthlyBill(propertyId, currentPeriod)
        table.insert(property.bills, 1, currentBill)
    end

    -- Update bill details
    local billDetails = json.decode(currentBill.details or "{}")
    local waterInLiters = waterAmount / 1000

    billDetails.waterUsage = (billDetails.waterUsage or 0) + waterInLiters
    billDetails.water = library.Round(
        (billDetails.water or 0) + (waterInLiters * waterRate),
        6
    )

    -- Recalculate total
    currentBill.total = library.Round((billDetails.electricity or 0), 3) +
        library.Round((billDetails.water or 0), 3) +
        library.Round((billDetails.internet or 0), 3)
    currentBill.details = json.encode(billDetails)

    -- Update database
    MySQL.update.await(
        "UPDATE houses_bills SET details = ?, total = ? WHERE id = ? AND type = ?",
        { currentBill.details, currentBill.total, currentBill.id, "services" }
    )

    return true
end

-- ============================================================================
-- PERMISSION CHECKS
-- ============================================================================

-- Check if player has specific permission
function library.HasPermissions(propertyId, identifier, permission)
    local property = GetProperty(propertyId)

    -- Owner has all permissions
    if property and property.owner == identifier then
        return true
    end

    -- Check permission table
    local playerPerms = property and property.permissions and property.permissions[identifier]
    if playerPerms and playerPerms[permission] then
        return true
    end

    return false
end

-- Check if player has any permission
function library.HasAnyPermission(propertyId, identifier)
    local property = GetProperty(propertyId)

    -- Owner always has permissions
    if property and property.owner == identifier then
        return true
    end

    -- Check if in permissions table
    if property and property.permissions and property.permissions[identifier] then
        return true
    end

    return false
end

-- ============================================================================
-- REGION DETECTION
-- ============================================================================

-- Get region name from coordinates
function library.GetCurrentRegion(coords)
    for regionName, regionData in pairs(Config.Regions) do
        if regionData.zone then
            if isPointInPolygon(coords, regionData.zone) then
                return regionName
            end
        end
    end

    return nil
end

-- ============================================================================
-- EXPORTS
-- ============================================================================

exports("HasKeys", library.HasKeys)
exports("GenerateKeySerialNumber", library.GenerateKeySerialNumber)
exports("HasPermissions", library.HasPermissions)
exports("HasAnyPermission", library.HasAnyPermission)


return library
