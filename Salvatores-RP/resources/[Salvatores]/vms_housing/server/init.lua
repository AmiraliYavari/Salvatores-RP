-- Housing System Initialization (Server-Side)
-- Loads all properties, furniture, bills from database
-- Handles automatic billing, rent termination, and cadastral taxes

-- ============================================================================
-- Initialize Core Framework and Global Tables
-- ============================================================================

Core = Config.CoreExport()
Properties = {}
Furniture = {}
PendingDeliveries = {}

-- ============================================================================
-- Furniture Database Operations
-- ============================================================================
function SaveFurniture(operation, data)
    if operation == "insert" then
        if type(data) ~= "table" then return end
        
        -- Insert multiple furniture items
        for _, modelName in ipairs(data) do
            local furnitureItem = Furniture[modelName]
            if not furnitureItem then return end
            
            MySQL.Async.execute([[
                INSERT INTO `houses_furniture_list` (
                    `model`,
                    `label`,
                    `price`,
                    `deliverySize`,
                    `tag`,
                    `isOutdoor`,
                    `isIndoor`,
                    `interactableName`,
                    `metadata`)
                VALUES (@model, @label, @price, @deliverySize, @tag, @isOutdoor, @isIndoor, @interactableName, @metadata)
            ]], {
                ["@model"] = modelName,
                ["@label"] = furnitureItem.label,
                ["@price"] = furnitureItem.price,
                ["@deliverySize"] = furnitureItem.deliverySize,
                ["@tag"] = furnitureItem.tag,
                ["@isOutdoor"] = furnitureItem.isOutdoor,
                ["@isIndoor"] = furnitureItem.isIndoor,
                ["@interactableName"] = furnitureItem.interactableName,
                ["@metadata"] = furnitureItem.metadata and json.encode(furnitureItem.metadata) or nil
            })
        end
        
    elseif operation == "update" then
        local furnitureItem = Furniture[data]
        if not furnitureItem then return end
        
        MySQL.Async.execute([[
            UPDATE `houses_furniture_list` SET
                `label` = @label,
                `price` = @price,
                `deliverySize` = @deliverySize,
                `tag` = @tag,
                `isOutdoor` = @isOutdoor,
                `isIndoor` = @isIndoor,
                `interactableName` = @interactableName,
                `metadata` = @metadata
            WHERE `model` = @model
        ]], {
            ["@model"] = data,
            ["@label"] = furnitureItem.label,
            ["@price"] = furnitureItem.price,
            ["@deliverySize"] = furnitureItem.deliverySize,
            ["@tag"] = furnitureItem.tag,
            ["@isOutdoor"] = furnitureItem.isOutdoor,
            ["@isIndoor"] = furnitureItem.isIndoor,
            ["@interactableName"] = furnitureItem.interactableName,
            ["@metadata"] = furnitureItem.metadata and json.encode(furnitureItem.metadata) or nil
        })
        
    elseif operation == "delete" then
        MySQL.Async.execute([[
            DELETE FROM `houses_furniture_list` WHERE `model` = @model
        ]], {
            ["@model"] = data
        })
    end
end

-- ============================================================================
-- Helper Function: Get Week Period
-- ============================================================================
function GetWeekPeriod()
    local currentTime = os.time()
    
    -- Get day of week (ISO 8601: Monday = 1, Sunday = 7)
    local function getISOWeekday(timestamp)
        local dateTable = os.date("!*t", timestamp)
        local weekday = (dateTable.wday + 5) % 7 + 1
        return weekday
    end
    
    -- Get Thursday of current week
    local function getThursday(timestamp)
        local weekday = getISOWeekday(timestamp)
        local daysToThursday = (4 - weekday) * 86400
        return timestamp + daysToThursday
    end
    
    local thursday = getThursday(currentTime)
    local year = os.date("!*t", thursday).year
    local yearStart = os.time({year = year, month = 1, day = 1, hour = 0})
    local yearStartThursday = getThursday(yearStart)
    local weekNumber = math.floor((thursday - yearStartThursday) / 604800 + 1)
    
    return string.format("W%d:%d", weekNumber, year)
end

-- ============================================================================
-- Database Table Creation and Main Initialization
-- ============================================================================
MySQL.ready(function()
    -- Create database tables if configured
    if Config.AutoExecuteQuery then
        -- Properties table
        MySQL.Async.execute([[
            CREATE TABLE IF NOT EXISTS `houses` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `type` varchar(50) DEFAULT NULL,
                `object_id` int(11) DEFAULT NULL,
                `owner` varchar(120) DEFAULT NULL,
                `owner_name` varchar(80) DEFAULT NULL,
                `renter` varchar(120) DEFAULT NULL,
                `renter_name` varchar(80) DEFAULT NULL,
                `name` longtext DEFAULT '',
                `description` longtext DEFAULT NULL,
                `region` varchar(70) DEFAULT NULL,
                `address` varchar(50) DEFAULT NULL,
                `keys` longtext NOT NULL DEFAULT '[]',
                `permissions` longtext DEFAULT '[]',
                `metadata` longtext NOT NULL DEFAULT '[]',
                `sale` longtext DEFAULT '[]',
                `rental` longtext DEFAULT '[]',
                `last_enter` int(11) DEFAULT NULL,
                `creator` varchar(120) DEFAULT NULL,
                PRIMARY KEY (`id`)
            ) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]])
        
        -- Bills table
        MySQL.Async.execute([[
            CREATE TABLE IF NOT EXISTS `houses_bills` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `house_id` int(11) NOT NULL,
                `period` varchar(50) NOT NULL DEFAULT '',
                `type` varchar(50) DEFAULT NULL,
                `total` float DEFAULT 0,
                `paid` tinyint(1) DEFAULT 0,
                `details` longtext NOT NULL,
                PRIMARY KEY (`id`),
                UNIQUE KEY `unique_period_per_house_type` (`house_id`,`period`,`type`)
            ) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]])
        
        -- Placed furniture table
        MySQL.Async.execute([[
            CREATE TABLE IF NOT EXISTS `houses_furniture` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `house_id` int(11) NOT NULL,
                `position` longtext DEFAULT NULL,
                `model` varchar(70) DEFAULT NULL,
                `stored` int(11) DEFAULT 0,
                `metadata` longtext DEFAULT NULL,
                PRIMARY KEY (`id`)
            ) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]])
        
        -- Furniture catalog table
        MySQL.Async.execute([[
            CREATE TABLE IF NOT EXISTS `houses_furniture_list` (
                `model` varchar(80) NOT NULL,
                `label` varchar(80) DEFAULT NULL,
                `price` int(11) DEFAULT 0,
                `deliverySize` int(11) DEFAULT 1,
                `tag` varchar(50) DEFAULT NULL,
                `isOutdoor` int(11) DEFAULT 1,
                `isIndoor` int(11) DEFAULT 1,
                `interactableName` varchar(50) DEFAULT NULL,
                `metadata` longtext DEFAULT NULL,
                PRIMARY KEY (`model`)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]])
    end
    
    -- ========================================================================
    -- MAIN DATA LOADING THREAD
    -- ========================================================================
    Citizen.CreateThread(function()
        local startTime = GetGameTimer()
        local currentTime = os.time()
        local currentPeriod = os.date("%m:%Y", currentTime)  -- Month:Year format
        local weekPeriod = GetWeekPeriod()
        
        -- Optimize bills table by removing old paid bills
        if Config.OptimizeBillsTable then
            MySQL.prepare(
                string.format("DELETE FROM houses_bills WHERE `paid` = 1 AND `period` != '%s'", currentPeriod),
                {}
            )
        end
        
        -- Load all data from database
        local furnitureList = MySQL.query.await("SELECT * FROM `houses_furniture_list`", {})
        local properties = MySQL.query.await("SELECT * FROM `houses`", {})
        local bills = MySQL.query.await("SELECT * FROM `houses_bills` ORDER BY id DESC", {})
        local placedFurniture = MySQL.query.await("SELECT * FROM `houses_furniture`", {})
        
        -- Initialize counters
        local propertyCount = 0
        local billCount = 0
        local furnitureCount = 0
        
        -- ====================================================================
        -- LOAD FURNITURE CATALOG
        -- ====================================================================
        if furnitureList then
            for i = 1, #furnitureList do
                local item = furnitureList[i]
                
                -- Parse metadata if exists
                if item.metadata then
                    item.metadata = json.decode(item.metadata)
                end
                
                Furniture[item.model] = item
                furnitureCount = furnitureCount + 1
            end
        end
        
        -- ====================================================================
        -- LOAD PROPERTIES
        -- ====================================================================
        for i = 1, #properties do
            local property = properties[i]
            local propertyId = tostring(property.id)
            
            -- Parse JSON fields
            property.metadata = json.decode(property.metadata)
            property.sale = json.decode(property.sale)
            property.rental = json.decode(property.rental)
            
            -- Skip buildings and motels (they're containers, not actual properties)
            if property.type ~= "building" and property.type ~= "motel" then
                property.permissions = json.decode(property.permissions)
                property.bills = {}
                property.unpaidBills = 0
                property.unpaidRentBills = 0
                property.furniture = {}
                
                -- Initialize door locks if not saved
                if not Config.SaveDoorsState then
                    if property.type == "mlo" then
                        if property.metadata.doors then
                            for _, door in pairs(property.metadata.doors) do
                                door.locked = Config.DefaultDoorsLocked
                            end
                        end
                    else
                        property.metadata.locked = Config.DefaultDoorsLocked
                    end
                end
                
                -- Handle cadastral tax (property tax)
                if Config.CityHallTaxes and 
                   Config.CityHallTaxes.PropertyCadastralTax and 
                   Config.CityHallTaxes.PropertyCadastralTax.Enabled and 
                   property.owner then
                    
                    local needsTax = not property.metadata.lastCadastralPeriod or 
                                    property.metadata.lastCadastralPeriod ~= currentPeriod
                    
                    if needsTax then
                        local taxAdded = SV.AddTax(
                            property.owner,
                            property.owner_name,
                            property.name,
                            property.address,
                            "property_cadastral_tax",
                            property.sale.defaultPrice
                        )
                        
                        if taxAdded then
                            property.metadata.lastCadastralPeriod = currentPeriod
                            MySQL.prepare("UPDATE `houses` SET metadata = ? WHERE id = ?", {
                                json.encode(property.metadata),
                                tonumber(property.id)
                            })
                        end
                    end
                end
                
                -- Register storage inventory
                if property.metadata and 
                   property.metadata.storage and 
                   property.metadata.storage.x then
                    library.RegisterStorage({
                        id = "house_storage-" .. property.id,
                        slots = property.metadata.storage.slots,
                        weight = property.metadata.storage.weight
                    })
                end
            end
            
            Properties[propertyId] = property
            propertyCount = propertyCount + 1
            
            -- Yield every 100 properties to prevent blocking
            if i % 100 == 0 then
                Citizen.Wait(10)
            end
        end
        
        -- ====================================================================
        -- LOAD PLACED FURNITURE
        -- ====================================================================
        if placedFurniture then
            for i = 1, #placedFurniture do
                local furniture = placedFurniture[i]
                
                furniture.position = json.decode(furniture.position)
                furniture.metadata = json.decode(furniture.metadata)
                
                local property = Properties[tostring(furniture.house_id)]
                if property then
                    -- Track pending deliveries
                    if furniture.metadata and furniture.metadata.deliveryTime then
                        table.insert(PendingDeliveries, {
                            propertyId = tostring(furniture.house_id),
                            furnitureId = furniture.id,
                            deliveryTime = furniture.metadata.deliveryTime
                        })
                    end
                    
                    -- Register furniture storage if it has one
                    if furniture.position and 
                       furniture.metadata and 
                       next(furniture.metadata) and 
                       furniture.metadata.weight ~= nil then
                        library.RegisterStorage(furniture.metadata)
                    end
                    
                    table.insert(property.furniture, furniture)
                end
            end
        end
        
        -- ====================================================================
        -- LOAD BILLS & PROCESS BILLING LOGIC
        -- ====================================================================
        if bills then
            for i = 1, #bills do
                local bill = bills[i]
                local property = Properties[tostring(bill.house_id)]
                
                if property and 
                   property.type ~= "building" and 
                   property.type ~= "motel" then
                    
                    -- Count unpaid bills
                    if not bill.paid then
                        if bill.type == "rent" then
                            property.unpaidRentBills = property.unpaidRentBills + 1
                        else
                            if Config.UseServiceBills and bill.period ~= currentPeriod then
                                property.unpaidBills = property.unpaidBills + 1
                            end
                        end
                    end
                    
                    table.insert(property.bills, bill)
                    billCount = billCount + 1
                end
            end
            
            -- Generate missing bills and handle rent termination
            for propertyId, property in pairs(Properties) do
                if property.type ~= "building" and property.type ~= "motel" then
                    local hasServiceBill = false
                    local hasRentBill = false
                    
                    -- Determine rent period (weekly or monthly)
                    local rentPeriod = currentPeriod
                    if property.rental and 
                       property.rental.cycle == "weekly" and 
                       weekPeriod then
                        rentPeriod = weekPeriod
                    end
                    
                    -- Check existing bills
                    for _, bill in ipairs(property.bills or {}) do
                        if bill.period == currentPeriod and bill.type == "services" then
                            hasServiceBill = true
                        elseif bill.period == rentPeriod and 
                               bill.type == "rent" and 
                               property.renter then
                            hasRentBill = true
                        end
                        
                        if hasServiceBill and (not property.renter or hasRentBill) then
                            break
                        end
                    end
                    
                    -- Generate service bill if missing
                    if Config.UseServiceBills and not hasServiceBill then
                        local newBill = library.GenerateMonthlyBill(propertyId, currentPeriod)
                        if newBill then
                            table.insert(property.bills, 1, newBill)
                        end
                    end
                    
                    -- Handle utility shutoff for unpaid bills
                    if Config.UseServiceBills and 
                       property.unpaidBills and 
                       property.unpaidBills >= Config.AllowedUnpaidBills then
                        
                        if property.metadata.lightState then
                            library.HandleLightStateMonthOverlap(propertyId)
                            property.metadata.lightState = false
                            property.metadata.lightStartTime = nil
                            MySQL.prepare("UPDATE `houses` SET metadata = ? WHERE id = ?", {
                                json.encode(property.metadata),
                                tonumber(propertyId)
                            })
                        end
                    end
                    
                    -- Generate rent bill if missing
                    if property.renter and not hasRentBill then
                        local rentBill = library.GenerateRentBill(propertyId, rentPeriod)
                        if rentBill then
                            table.insert(property.bills, 1, rentBill)
                            property.unpaidRentBills = (property.unpaidRentBills or 0) + 1
                        end
                    end
                    
                    -- Handle rent termination
                    local shouldTerminate = false
                    if property.renter then
                        -- Terminate if too many unpaid rent bills
                        if (property.unpaidRentBills or 0) >= Config.AllowedUnpaidRentBills then
                            shouldTerminate = true
                        end
                        
                        -- Terminate if rental period ended
                        if property.rental.terminateAtPeriod == currentPeriod then
                            shouldTerminate = true
                        end
                    end
                    
                    if shouldTerminate then
                        local updateQuery = ""
                        
                        if property.owner then
                            -- Property has owner - just remove renter
                            updateQuery = [[
                                UPDATE `houses`
                                    SET
                                        `renter` = NULL,
                                        `renter_name` = NULL,
                                        `permissions` = @permissions,
                                        `keys` = @keys,
                                        `metadata` = @metadata,
                                        `rental` = @rental
                                WHERE id = @id
                            ]]
                            
                            if Config.RemoveKeysOnRentEnd then
                                property.keys = json.encode({})
                            end
                            
                            property.unpaidRentBills = nil
                            
                            -- Delete unpaid rent bills
                            MySQL.prepare(
                                "DELETE FROM houses_bills WHERE `house_id` = ? AND `type` = ? AND `paid` = 0",
                                {tonumber(propertyId), "rent"}
                            )
                            
                            -- Remove unpaid rent bills from cache
                            for i = #property.bills, 1, -1 do
                                if property.bills[i].type == "rent" and 
                                   (property.bills[i].paid == 0 or property.bills[i].paid == false) then
                                    table.remove(property.bills, i)
                                end
                            end
                            
                            -- Lock property and turn off utilities
                            property.metadata.locked = true
                            property.metadata.lightState = false
                            property.metadata.lightStartTime = nil
                            property.permissions[property.renter] = nil
                            
                        else
                            -- No owner - reset property completely
                            updateQuery = [[
                                UPDATE `houses`
                                    SET
                                        `renter` = NULL,
                                        `renter_name` = NULL,
                                        `keys` = @keys,
                                        `permissions` = @permissions,
                                        `metadata` = @metadata,
                                        `sale` = @sale,
                                        `rental` = @rental,
                                        `last_enter` = NULL
                                WHERE id = @id
                            ]]
                            
                            property.keys = json.encode({})
                            property.sale.active = property.sale.defaultActive
                            property.rental.active = property.rental.defaultActive
                            property.metadata.locked = true
                            property.metadata.contact_number = nil
                            property.metadata.lightState = false
                            property.metadata.lightStartTime = nil
                            
                            -- Remove furniture if configured
                            if Config.RemoveFurnitureOnRentEnd then
                                property.furniture = {}
                                MySQL.prepare("DELETE FROM houses_furniture WHERE house_id = ?", {
                                    tonumber(propertyId)
                                })
                            end
                            
                            -- Clear all bills
                            property.bills = {}
                            property.unpaidBills = 0
                            property.unpaidRentBills = nil
                            MySQL.prepare("DELETE FROM houses_bills WHERE house_id = ?", {
                                tonumber(propertyId)
                            })
                            
                            property.permissions = {}
                        end
                        
                        -- Clear renter data
                        property.renter = nil
                        property.renter_name = nil
                        property.rental.startTime = nil
                        property.rental.terminateAtPeriod = nil
                        
                        -- Update database
                        MySQL.Async.execute(updateQuery, {
                            ["@keys"] = property.keys,
                            ["@permissions"] = json.encode(property.permissions),
                            ["@metadata"] = json.encode(property.metadata),
                            ["@sale"] = json.encode(property.sale),
                            ["@rental"] = json.encode(property.rental),
                            ["@id"] = tonumber(propertyId)
                        })
                    end
                end
            end
        end
    end)
end)


-- ============================================================================
-- Pending Deliveries Processing Thread
-- ============================================================================
-- Moved to main.lua where ProcessPendingDeliveries function is defined