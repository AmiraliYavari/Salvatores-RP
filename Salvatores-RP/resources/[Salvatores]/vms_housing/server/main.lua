local ShellInstances = {}
local PlayerBuckets = {}
local NextBucketId = 10000

local function GetUniqueShellBucket()
    local bucket = NextBucketId
    NextBucketId = NextBucketId + 1
    return bucket
end

local function AssignPlayerToShellInstance(playerId, propertyId, isShell)
    if isShell then
        local bucket = GetUniqueShellBucket()
        PlayerBuckets[playerId] = {
            bucket = bucket,
            propertyId = propertyId,
            isShell = true
        }
        SetPlayerRoutingBucket(playerId, bucket)
        return bucket
    else
        local bucket = tonumber(propertyId) + 1
        PlayerBuckets[playerId] = {
            bucket = bucket,
            propertyId = propertyId,
            isShell = false
        }
        SetPlayerRoutingBucket(playerId, bucket)
        return bucket
    end
end

local function RemovePlayerFromShellInstance(playerId)
    if PlayerBuckets[playerId] then
        PlayerBuckets[playerId] = nil
    end
    SetPlayerRoutingBucket(playerId, 0)
end

Citizen.CreateThread(function()
    Citizen.Wait(100) 

    RegisterNetEvent("vms_housing:sv:enterHouse")
    AddEventHandler("vms_housing:sv:enterHouse", function(propertyId)
        local playerId = source

        local playerPed = GetPlayerPed(playerId)
        local player = SV.GetPlayer(playerId)

        if not player then
            return
        end

        local property = GetProperty(propertyId)
        if not property then
            return
        end

        local identifier = SV.GetIdentifier(player)

        local canEnter = false

        if property.owner == identifier then
            canEnter = true
        elseif property.renter == identifier then
            canEnter = true
        elseif property.metadata and not property.metadata.locked then
            canEnter = true
        elseif library.HasKeys(playerId, identifier, propertyId, nil) then
            canEnter = true
        elseif library.HasAnyPermission(propertyId, identifier) then
            canEnter = true
        end

        if not canEnter then
            library.Notification(playerId, TRANSLATE("notify.property:locked"), "error", 5000)
            return
        end

        if not property.playersInside then
            property.playersInside = {}
        end

        table.insert(property.playersInside, playerId)

        local isShell = property.type == "shell" or (property.metadata and property.metadata.shell)
        local bucketId = AssignPlayerToShellInstance(playerId, propertyId, isShell)

        local Player = Player(playerId)
        if Player then
            Player.state.currentProperty = tostring(propertyId)
        end

        if isShell then
            TriggerClientEvent("vms_housing:cl:setShellInstance", playerId, bucketId)
        end
    end)

    RegisterNetEvent("vms_housing:sv:toggleLight")
    AddEventHandler("vms_housing:sv:toggleLight", function(propertyId)
        local playerId = source

        local property = GetProperty(propertyId)

        if not property then
            return
        end

        if not IsPlayerInProperty(playerId, propertyId) then
            return
        end


        if property.metadata.lightState == nil then
            property.metadata.lightState = false
        end

        property.metadata.lightState = not property.metadata.lightState

        if property.metadata.lightState then
            property.metadata.lightStartTime = os.time()
        else
            if library.HandleLightStateMonthOverlap then
                library.HandleLightStateMonthOverlap(propertyId)
            end
            if library.ApplyCurrentLightUsage then
                library.ApplyCurrentLightUsage(propertyId, nil, false)
            end
        end

        MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
            json.encode(property.metadata),
            tonumber(propertyId)
        })

        TriggerClientEvent("vms_housing:cl:updateProperty", -1, "toggleLight", propertyId, {
            lightState = property.metadata.lightState
        }, playerId)
    end)


    RegisterNetEvent("vms_housing:sv:upgrade")
    AddEventHandler("vms_housing:sv:upgrade", function(propertyId, upgradeName)
        local playerId = source
        local xPlayer = SV.GetPlayer(playerId)

        if not xPlayer then
            return
        end

        local property = GetProperty(propertyId)
        if not property then
            library.Notification(playerId, "Property not found", "error", 5000)
            return
        end

        local identifier = SV.GetIdentifier(xPlayer)
        local hasPermission = library.HasAnyPermission(propertyId, identifier)

        if not hasPermission then
            library.Notification(playerId, "You don't have permission to purchase upgrades", "error", 5000)
            return
        end

        local upgradeConfig = Config.HousingUpgrades[upgradeName]
        if not upgradeConfig then
            library.Notification(playerId, "Upgrade not found", "error", 5000)
            return
        end

        if not upgradeConfig.levels then
            if property.metadata.upgrades and property.metadata.upgrades[upgradeConfig.metadata] then
                library.Notification(playerId, "You already own this upgrade", "error", 5000)
                return
            end
        end


        local price = upgradeConfig.price or 0

        if upgradeConfig.levels then
            local currentLevel = property.metadata.upgrades and property.metadata.upgrades[upgradeConfig.metadata] or 0
            local nextLevel = currentLevel + 1

            if not upgradeConfig.levels[tostring(nextLevel)] then
                library.Notification(playerId, "Maximum level reached", "error", 5000)
                return
            end

            price = upgradeConfig.levels[tostring(nextLevel)].price or 0
        end

        local playerMoney = SV.GetMoney(xPlayer, "bank")
        if playerMoney < price then
            library.Notification(playerId, "Not enough money in bank", "error", 5000)
            return
        end

        SV.RemoveMoney(xPlayer, "bank", price)

        if not property.metadata.upgrades then
            property.metadata.upgrades = {}
        end

        if upgradeConfig.levels then
            local currentLevel = property.metadata.upgrades[upgradeConfig.metadata] or 0
            property.metadata.upgrades[upgradeConfig.metadata] = currentLevel + 1
        else
            property.metadata.upgrades[upgradeConfig.metadata] = true
        end

        MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
            json.encode(property.metadata),
            tonumber(propertyId)
        })

        TriggerClientEvent("vms_housing:cl:syncProperty", -1, propertyId, property)

        local notifyKey = price > 0 and "notify.property:purchased_upgrade" or "notify.property:purchased_upgrade_free"
        local message = TRANSLATE(notifyKey)

        if message and message ~= "" then
            message = string.format(message, upgradeConfig.label or upgradeName, price)
        else
            message = "Upgrade " .. (upgradeConfig.label or upgradeName) .. " purchased successfully for $" .. price
        end

        library.Notification(playerId, message, "success", 5000)

        local newFurnitureLimit = GetFurnitureLimit(property.metadata.upgrades)

        TriggerClientEvent("vms_housing:cl:upgradeCompleted", playerId, upgradeName, property.metadata.upgrades,
            newFurnitureLimit)
    end)
end)

Properties = Properties or {}
Furniture = Furniture or {}
PendingDeliveries = PendingDeliveries or {}
local Webhooks = {}
local InteractableCooldowns = {}
local AdminFlags = {}



if library and library.RegisterCallback then
    library.RegisterCallback("vms_housing:useStaticInteractable",
        function(source, cb, propertyId, interactableName, cooldownMs, extraData1, extraData2)
            local playerId = source
            local property = GetProperty(propertyId)

            if not property then
                return cb(false)
            end

            local currentTime = GetGameTimer()
            local cooldown = cooldownMs or 10000

            if not InteractableCooldowns[propertyId] then
                InteractableCooldowns[propertyId] = {}
            end

            local lastUse = InteractableCooldowns[propertyId][interactableName] or 0
            if currentTime < lastUse then
                return cb(false)
            end

            InteractableCooldowns[propertyId][interactableName] = currentTime + cooldown

            if extraData2 and extraData2 == "water" then
                library.ApplyWaterUsage(propertyId, extraData1)
            end

            cb(true)
        end)
else
    print("^1[s_housing] ERROR: library.RegisterCallback not available at top of main.lua!^7")
end

-- ============================================
-- FUNCTION: Process Pending Deliveries (Must be defined before use)
-- ============================================
local function ProcessPendingDeliveries(limit)
    -- Only process if delivery type is 2 or 3
    if Config.DeliveryType ~= 2 and Config.DeliveryType ~= 3 then
        return
    end

    local currentTime = os.time()
    local deliveredFurniture = {}
    local processedCount = 0


    for i = #PendingDeliveries, 1, -1 do
        if processedCount >= limit then
            break
        end

        local delivery = PendingDeliveries[i]

        if delivery.deliveryTime <= currentTime then
            local propertyId = tostring(delivery.propertyId)
            local property = Properties
                [propertyId] -- Use Properties directly since GetProperty might not be defined yet

            if not property then
                table.remove(PendingDeliveries, i)
                processedCount = processedCount + 1
            elseif property and property.furniture then
                local furnitureIndex = nil
                for idx, furn in pairs(property.furniture) do
                    if furn.id == delivery.furnitureId then
                        furnitureIndex = idx
                        break
                    end
                end

                if furnitureIndex then
                    local furniture = property.furniture[furnitureIndex]
                    furniture.metadata.deliveryTime = nil

                    -- Mark as delivered if delivery type is 3
                    if Config.DeliveryType == 3 then
                        furniture.metadata.delivered = true
                    end

                    -- Update database
                    MySQL.update("UPDATE `houses_furniture` SET `metadata` = ? WHERE `id` = ? AND `house_id` = ?", {
                        json.encode(furniture.metadata),
                        delivery.furnitureId,
                        tonumber(delivery.propertyId)
                    })

                    -- Track delivered furniture
                    if not deliveredFurniture[propertyId] then
                        deliveredFurniture[propertyId] = {}
                    end
                    table.insert(deliveredFurniture[propertyId], delivery.furnitureId)

                    -- Remove from pending deliveries
                    table.remove(PendingDeliveries, i)
                    processedCount = processedCount + 1
                else
                    table.remove(PendingDeliveries, i)
                    processedCount = processedCount + 1
                end
            end
        end
    end

    -- Notify clients of delivered furniture
    if next(deliveredFurniture) then
        TriggerClientEvent("vms_housing:cl:updateProperty", -1, "deliveredFurniture", "multiple", deliveredFurniture)
    end
end

-- Start delivery processing thread
Citizen.CreateThread(function()
    Citizen.Wait(1000) -- Wait 1 second for everything to initialize

    while true do
        -- Only run if delivery type requires processing
        if Config.DeliveryType ~= 2 and Config.DeliveryType ~= 3 then
            break
        end

        if next(PendingDeliveries) then
            ProcessPendingDeliveries(200)
        end

        Citizen.Wait(5000) -- Check every 5 seconds for testing
    end
end)

-- ============================================
-- HELPER FUNCTIONS (Need to be defined before use)
-- ============================================
function IsPlayerInProperty(playerId, propertyId)
    local property = Properties[propertyId]
    if not property or not property.playersInside then
        return false
    end

    for i = 1, #property.playersInside do
        if property.playersInside[i] == playerId then
            return true
        end
    end

    return false
end

-- ============================================
-- REGISTER CALLBACKS IMMEDIATELY (Moved to top where code executes)
-- ============================================
Citizen.CreateThread(function()
    Citizen.Wait(1000) -- Wait for library to be fully loaded

    if not library or not library.RegisterCallback then
        print("^1[s_housing] ERROR: library.RegisterCallback not available!^7")
        return
    end


    -- Register openManageMenu callback
    library.RegisterCallback("vms_housing:openManageMenu", function(source, cb, propertyId)
        local playerId = source
        local property = GetProperty(propertyId)

        if not property then
            cb({
                bills = {},
                unpaidRentBills = 0,
                unpaidBills = 0
            })
            return
        end

        -- Handle light state for monthly billing
        if library.HandleLightStateMonthOverlap then
            library.HandleLightStateMonthOverlap(propertyId)
        end
        if library.ApplyCurrentLightUsage then
            library.ApplyCurrentLightUsage(propertyId, os.time(), true)
        end

        -- Get or create bills
        local bills = library.GetOrCreateBills and library.GetOrCreateBills(propertyId) or {}

        cb({
            bills = bills,
            unpaidRentBills = property.unpaidRentBills or 0,
            unpaidBills = property.unpaidBills or 0
        })
    end)

    -- Register other essential callbacks
    library.RegisterCallback("vms_housing:canEnterHouse", function(source, cb)
        local playerId = source
        local player = SV.GetPlayer(playerId)
        if not player then
            cb(false)
            return
        end
        local canEnter = SV.CanEnterHouse and SV.CanEnterHouse(playerId, player) or true
        cb(canEnter)
    end)

    library.RegisterCallback("vms_housing:canExitHouse", function(source, cb)
        local playerId = source
        local player = SV.GetPlayer(playerId)
        if not player then
            cb(false)
            return
        end
        local canExit = SV.CanExitHouse and SV.CanExitHouse(playerId, player) or true
        cb(canExit)
    end)
end)

-- ============================================
-- HELPER FUNCTION: Get Property
-- ============================================
function GetProperty(propertyId)
    if not propertyId then
        return nil
    end

    propertyId = tostring(propertyId)
    local property = Properties[propertyId]

    if not property then
        return nil
    end

    return property
end

-- ============================================
-- EVENT: Fetch Data
-- ============================================
RegisterNetEvent("vms_housing:sv:fetchData")
AddEventHandler("vms_housing:sv:fetchData", function()
    local source = source

    local player = SV.GetPlayer(source)

    -- Wait for player to load if not found
    if not player then
        Citizen.Wait(2500)
        player = SV.GetPlayer(source)
    end

    -- Send properties data to client
    TriggerClientEvent("vms_housing:cl:loadProperties", source, json.encode(Properties))

    -- Send furniture data to client
    TriggerClientEvent("vms_housing:cl:loadFurniture", source, json.encode(Furniture))

    -- Send webhook data to client
    TriggerClientEvent("vms_housing:cl:fetchedData", source,
        Webhooks.OBJECTS_PHOTOS_TOOL,
        Webhooks.MARKETPLACE_PHOTOS
    )
end)

-- ============================================
-- EVENT: Take Furniture To Storage
-- ============================================
RegisterNetEvent("vms_housing:sv:takeFurnitureToStorage")
AddEventHandler("vms_housing:sv:takeFurnitureToStorage", function(propertyId, furnitureId)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "furniture") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Find and store furniture
    for index, furniture in pairs(property.furniture) do
        if furniture.id == furnitureId then
            property.furniture[index].stored = 1
            property.furniture[index].position = nil
            break
        end
    end

    -- Update database
    MySQL.query("UPDATE `houses_furniture` SET `stored` = 1, `position` = NULL WHERE `id` = ? AND `house_id` = ?", {
        furnitureId,
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "storeFurniture", propertyId, {
        furnitureId = furnitureId
    })
end)

-- ============================================
-- FUNCTION: Get Furniture Limit (Server-side)
-- ============================================
function GetFurnitureLimit(upgrades)
    local upgradeConfig = Config.HousingUpgrades.furniture_limit

    if not upgradeConfig then
        return Config.FurnitureLimit
    end

    if not upgrades then
        return Config.FurnitureLimit
    end

    -- Get the furniture limit upgrade level
    local furnitureLimitLevel = upgrades[upgradeConfig.metadata] or upgrades.furnitureLimit

    if furnitureLimitLevel and upgradeConfig.levels and upgradeConfig.levels[tostring(furnitureLimitLevel)] then
        return upgradeConfig.levels[tostring(furnitureLimitLevel)].limit
    end

    return Config.FurnitureLimit
end

-- ============================================
-- EVENT: Checkout Furniture (Order from Storage)
-- ============================================
RegisterNetEvent("vms_housing:sv:checkoutFurniture")
AddEventHandler("vms_housing:sv:checkoutFurniture", function(propertyId, paymentMethod, furnitureModel)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "furniture") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Check furniture limit
    if property.furniture then
        if #property.furniture >= GetFurnitureLimit(property.metadata.upgrades) then
            return library.Notification(playerId, TRANSLATE("notify.property:reached_furniture_limit"), "error", 6000)
        end
    end

    -- Get furniture config
    local furnitureConfig = Furniture[furnitureModel]
    if not furnitureConfig then
        return library.Debug(string.format("Furniture '%s' does not exist!", furnitureModel), "warn")
    end

    -- Calculate delivery charge
    local deliveryCharge = furnitureConfig.deliveryCharge
    if not deliveryCharge then
        deliveryCharge = Config.Deliveries[tostring(furnitureConfig.deliverySize)].defaultDeliveryCharge
    end

    -- Calculate total cost
    local furniturePrice = furnitureConfig.price or 0
    local deliveryCost = deliveryCharge or 0
    local totalCost = furniturePrice + deliveryCost

    -- Check and process payment
    if furnitureConfig.price or deliveryCharge then
        local playerMoney = SV.GetMoney(player, paymentMethod)
        if not playerMoney or not tonumber(playerMoney) then
            return
        end

        if tonumber(playerMoney) < tonumber(totalCost) then
            return library.Notification(playerId, TRANSLATE("notify.not_enough_money"), "error", 5000)
        end

        SV.RemoveMoney(player, paymentMethod, tonumber(totalCost))
    end

    -- Get delivery time
    local deliveryTime = furnitureConfig.deliveryTime
    if not deliveryTime then
        deliveryTime = Config.Deliveries[tostring(furnitureConfig.deliverySize)].defaultDeliveryTime
    end

    -- Create furniture entry
    local newFurniture = {
        model = furnitureModel,
        stored = 1,
        metadata = {}
    }

    -- Insert into database
    local insertId = MySQL.insert.await(
        "INSERT INTO `houses_furniture` (`house_id`, `model`, `stored`, `metadata`) VALUES (?, ?, ?, ?)",
        {
            propertyId,
            newFurniture.model,
            newFurniture.stored,
            json.encode(newFurniture.metadata)
        }
    )

    newFurniture.id = insertId

    -- Set up furniture metadata
    if furnitureConfig.metadata then
        newFurniture.metadata = furnitureConfig.metadata
    end

    if furnitureConfig.interactableName then
        newFurniture.metadata.interactableName = furnitureConfig.interactableName

        if newFurniture.metadata.interactableName == "storage" then
            newFurniture.metadata.id = "house_storage-" .. propertyId .. "-" .. insertId
        elseif newFurniture.metadata.interactableName == "safe" then
            newFurniture.metadata.id = "house_safe-" .. propertyId .. "-" .. insertId
            newFurniture.metadata.pin = ""
        end
    end

    -- Handle delivery time tracking
    if Config.DeliveryType == 2 or Config.DeliveryType == 3 then
        newFurniture.metadata.deliveryTime = math.floor(os.time() + (deliveryTime / 1000))

        table.insert(PendingDeliveries, {
            propertyId = propertyId,
            furnitureId = insertId,
            deliveryTime = newFurniture.metadata.deliveryTime
        })
    end

    -- Send webhook
    SV.Webhook("OrderedFurniture",
        WebhookText["TITLE.OrderedFurniture"],
        string.format(WebhookText["DESCRIPTION.OrderedFurniture"],
            SV.GetCharacterName(player),
            playerId,
            propertyId,
            furnitureConfig.label,
            furnitureModel,
            furnitureConfig.price or 0,
            deliveryCharge or 0,
            totalCost,
            newFurniture.metadata.deliveryTime,
            furnitureConfig.interactableName or "-",
            library.Dump(newFurniture.metadata)
        ),
        0,
        identifier
    )

    -- Notify player
    library.Notification(playerId,
        TRANSLATE("notify.property:ordered_furniture", furnitureConfig.label, totalCost),
        5000, "success")

    -- Update metadata in database if needed
    if next(newFurniture.metadata) then
        MySQL.query("UPDATE `houses_furniture` SET `metadata` = ? WHERE `id` = ? AND `house_id` = ?", {
            json.encode(newFurniture.metadata),
            insertId,
            tonumber(propertyId)
        })

        -- Register storage if applicable
        if newFurniture.metadata.interactableName == "storage" or newFurniture.metadata.interactableName == "safe" then
            library.RegisterStorage(newFurniture.metadata)
        end
    end

    -- Add to property furniture list
    if not Properties[propertyId].furniture then
        Properties[propertyId].furniture = {}
    end

    table.insert(Properties[propertyId].furniture, newFurniture)

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "orderedFurniture", propertyId, {
        furniture = newFurniture
    }, playerId)
end)

-- ============================================
-- EVENT: Place Furniture
-- ============================================
RegisterNetEvent("vms_housing:sv:placeFurniture")
AddEventHandler("vms_housing:sv:placeFurniture", function(propertyId, furnitureData)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "furniture") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Create position data
    local position = {
        environment = furnitureData.isInside and "inside" or "outside",
        x = furnitureData.coords.x,
        y = furnitureData.coords.y,
        z = furnitureData.coords.z,
        pitch = furnitureData.rotation.x,
        roll = furnitureData.rotation.y,
        yaw = furnitureData.rotation.z
    }

    local hasDeliveryTime = false
    local furnitureIndex = nil

    -- Find furniture and check delivery time
    for index, furniture in pairs(property.furniture) do
        if furniture.id == furnitureData.id then
            furnitureIndex = index

            if furniture.metadata and furniture.metadata.deliveryTime then
                hasDeliveryTime = true
                return
            end

            -- Register storage if needed
            if not hasDeliveryTime then
                if furniture.metadata then
                    if furniture.metadata.interactableName == "storage" or furniture.metadata.interactableName == "safe" then
                        library.RegisterStorage(furniture.metadata)
                    end
                end
            end

            -- Update furniture
            property.furniture[index].stored = 0
            property.furniture[index].position = position
            break
        end
    end

    if hasDeliveryTime then
        return
    end

    -- Update database
    MySQL.query("UPDATE `houses_furniture` SET `position` = ?, `stored` = 0 WHERE `id` = ? AND `house_id` = ?", {
        json.encode(position),
        furnitureData.id,
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "placedFurniture", propertyId, {
        furnitureId = furnitureData.id,
        position = position
    }, playerId)
end)

-- ============================================
-- EVENT: Sell Furniture
-- ============================================
RegisterNetEvent("vms_housing:sv:sellFurniture")
AddEventHandler("vms_housing:sv:sellFurniture", function(propertyId, furnitureId, furnitureModel)
    local playerId = source

    if not furnitureModel or not Furniture[furnitureModel] then
        return
    end

    local player = SV.GetPlayer(playerId)
    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "furniture") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    local furnitureConfig = Furniture[furnitureModel]

    -- Calculate sell price
    if furnitureConfig then
        if furnitureConfig.price and furnitureConfig.price >= 1 then
            if Config.FurnitureSellPercentage >= 1 then
                local sellPrice = math.floor(furnitureConfig.price * (Config.FurnitureSellPercentage / 100))

                if sellPrice < 1 then
                    return library.Notification(playerId, TRANSLATE("notify.furniture:cannot_sold"), "error", 5500)
                end

                -- Give money to player
                SV.AddMoney(player, "bank", sellPrice)

                -- Notify player
                library.Notification(playerId, TRANSLATE("notify.furniture:sold", furnitureId, sellPrice), "success",
                    5500)

                -- Send webhook
                SV.Webhook("SoldFurniture",
                    WebhookText["TITLE.SoldFurniture"],
                    string.format(WebhookText["DESCRIPTION.SoldFurniture"],
                        SV.GetCharacterName(player),
                        playerId,
                        furnitureConfig.label,
                        furnitureModel,
                        furnitureId,
                        propertyId,
                        sellPrice
                    ),
                    0,
                    identifier
                )
            end
        end
    else
        return library.Notification(playerId, TRANSLATE("notify.furniture:cannot_sold"), "error", 5500)
    end

    -- Remove from property furniture list
    for index, furniture in pairs(property.furniture) do
        if furniture.id == furnitureId then
            table.remove(property.furniture, index)
            break
        end
    end

    -- Delete from database
    MySQL.prepare("DELETE FROM houses_furniture WHERE `house_id` = ? AND `id` = ?", {
        tonumber(propertyId),
        tonumber(furnitureId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "soldFurniture", propertyId, {
        furnitureId = furnitureId
    }, playerId)
end)

-- ============================================
-- EVENT: Remove Furniture
-- ============================================
RegisterNetEvent("vms_housing:sv:removeFurniture")
AddEventHandler("vms_housing:sv:removeFurniture", function(propertyId, furnitureId, furnitureModel)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "furniture") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Notify player
    library.Notification(playerId, TRANSLATE("notify.furniture:removed", furnitureId), "error", 5500)

    -- Remove from property furniture list
    for index, furniture in pairs(property.furniture) do
        if furniture.id == furnitureId then
            table.remove(property.furniture, index)
            break
        end
    end

    local furnitureConfig = Furniture[furnitureModel]

    -- Send webhook
    SV.Webhook("RemovedFurniture",
        WebhookText["TITLE.RemovedFurniture"],
        string.format(WebhookText["DESCRIPTION.RemovedFurniture"],
            SV.GetCharacterName(player),
            playerId,
            furnitureConfig.label,
            furnitureModel,
            furnitureId,
            propertyId
        ),
        0,
        identifier
    )

    -- Delete from database
    MySQL.prepare("DELETE FROM houses_furniture WHERE `house_id` = ? AND `id` = ?", {
        tonumber(propertyId),
        tonumber(furnitureId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "removedFurniture", propertyId, {
        furnitureId = furnitureId
    }, playerId)
end)

-- ============================================
-- EVENT: Change Safe PIN
-- ============================================
RegisterNetEvent("vms_housing:sv:changeSafePin")
AddEventHandler("vms_housing:sv:changeSafePin", function(propertyId, furnitureId, newPin, oldPin)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Find furniture
    local furnitureIndex = nil
    for index, furniture in pairs(property.furniture) do
        if furniture.id == furnitureId then
            furnitureIndex = index
            break
        end
    end

    if not furnitureIndex then
        return
    end

    local furniture = property.furniture[furnitureIndex]

    -- Validate furniture
    if not furniture.position then
        return
    end

    if not furniture.metadata then
        return
    end

    if not furniture.metadata.interactableName or furniture.metadata.interactableName ~= "safe" then
        return
    end

    -- Validate PINs
    if newPin == oldPin then
        return library.Notification(playerId, TRANSLATE("notify.safe:cannot_set_same_pin"), "error", 5500)
    end

    if oldPin ~= furniture.metadata.pin then
        return library.Notification(playerId, TRANSLATE("notify.safe:wrong_old_pin_was_entered"), "error", 5500)
    end

    -- Notify success
    library.Notification(playerId, TRANSLATE("notify.safe:changed_pin", oldPin, newPin), "success", 5500)

    -- Send webhook
    SV.Webhook("ChangedSafePin",
        WebhookText["TITLE.ChangedSafePin"],
        string.format(WebhookText["DESCRIPTION.ChangedSafePin"],
            SV.GetCharacterName(player),
            playerId,
            furnitureIndex,
            oldPin,
            newPin,
            propertyId
        ),
        0,
        identifier
    )

    -- Update PIN
    property.furniture[furnitureIndex].metadata.pin = newPin

    -- Update database
    MySQL.query("UPDATE `houses_furniture` SET `metadata` = ? WHERE `id` = ? AND `house_id` = ?", {
        json.encode(property.furniture[furnitureIndex].metadata),
        furnitureId,
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "changedSafePin", propertyId, {
        furnitureId = furnitureId,
        newPin = property.furniture[furnitureIndex].metadata.pin
    }, playerId)
end)

-- ============================================
-- EVENT: Unpack Delivery
-- ============================================
RegisterNetEvent("vms_housing:sv:unpackDelivery")
AddEventHandler("vms_housing:sv:unpackDelivery", function(propertyId)
    if Config.DeliveryType ~= 3 then
        return
    end

    local playerId = source
    propertyId = tostring(propertyId)
    local property = GetProperty(propertyId)

    if not property or not property.furniture then
        return
    end

    -- Clear delivered status from all furniture in this property
    local furnitureUpdated = false
    for _, furniture in pairs(property.furniture) do
        if furniture.metadata and furniture.metadata.delivered then
            furniture.metadata.delivered = nil
            furnitureUpdated = true

            -- Update database for each furniture
            MySQL.update("UPDATE `houses_furniture` SET `metadata` = ? WHERE `id` = ? AND `house_id` = ?", {
                json.encode(furniture.metadata),
                furniture.id,
                tonumber(propertyId)
            })
        end
    end

    if furnitureUpdated then
        -- Notify all clients to update
        TriggerClientEvent("vms_housing:cl:updateProperty", -1, "unpackedDelivery", propertyId, {})

        -- Notify player
        library.Notification(playerId, "Delivery unpacked successfully!", "success", 5000)
    end
end)

-- ============================================
-- EVENT: Change Wardrobe Position
-- ============================================
RegisterNetEvent("vms_housing:sv:changeWardrobePosition")
AddEventHandler("vms_housing:sv:changeWardrobePosition", function(propertyId, newCoords)
    local playerId = source
    propertyId = tostring(propertyId)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Get player object and identifier
    local xPlayer = SV.GetPlayer(playerId)
    if not xPlayer then
        return
    end

    local identifier = SV.GetIdentifier(xPlayer)

    -- Check permissions (owner, renter, or has keys)
    if not library.HasAnyPermission(propertyId, identifier) then
        library.Notification(playerId, "You don't have permission to change wardrobe position", "error", 5000)
        return
    end

    -- Update global Properties table directly
    if not Properties[propertyId] then
        return
    end

    if not Properties[propertyId].metadata then
        Properties[propertyId].metadata = {}
    end

    Properties[propertyId].metadata.wardrobe = newCoords

    -- Update database
    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
        json.encode(Properties[propertyId].metadata),
        tonumber(propertyId)
    })

    -- Sync to all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "wardrobePosition", propertyId, newCoords)
end)

-- ============================================
-- EVENT: Change Storage Position
-- ============================================
RegisterNetEvent("vms_housing:sv:changeStoragePosition")
AddEventHandler("vms_housing:sv:changeStoragePosition", function(propertyId, newCoords)
    local playerId = source
    propertyId = tostring(propertyId)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Get player object and identifier
    local xPlayer = SV.GetPlayer(playerId)
    if not xPlayer then
        return
    end

    local identifier = SV.GetIdentifier(xPlayer)

    -- Check permissions (owner, renter, or has keys)
    if not library.HasAnyPermission(propertyId, identifier) then
        library.Notification(playerId, "You don't have permission to change storage position", "error", 5000)
        return
    end

    -- Update global Properties table directly
    if not Properties[propertyId] then
        return
    end

    if not Properties[propertyId].metadata then
        Properties[propertyId].metadata = {}
    end

    Properties[propertyId].metadata.storage = newCoords

    -- Update database
    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
        json.encode(Properties[propertyId].metadata),
        tonumber(propertyId)
    })

    -- Sync to all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "storagePosition", propertyId, newCoords)
end)
-- RegisterNetEvent("vms_housing:sv:toggleLight")
-- AddEventHandler("vms_housing:sv:toggleLight", function(propertyId)
-- Moved to top of file
-- end)

-- ============================================
-- EVENT: Ring Doorbell
-- ============================================
RegisterNetEvent("vms_housing:sv:ringDoorbell")
AddEventHandler("vms_housing:sv:ringDoorbell", function(propertyId)
    local playerId = source
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Initialize doorbell cooldown
    if property.lastDoorBell == nil then
        property.lastDoorBell = false
    end

    -- Check cooldown (10 seconds)
    if property.lastDoorBell then
        if property.lastDoorBell + 10000 >= GetGameTimer() then
            return library.Notification(playerId, TRANSLATE("notify.wait"), "info", 5000)
        end
    end

    -- Set cooldown
    property.lastDoorBell = GetGameTimer()

    -- Notify the player who rang doorbell
    TriggerClientEvent("vms_housing:cl:updateProperty", playerId, "ringDoorbell", propertyId, nil, playerId)

    -- Notify players inside property
    if property.playersInside and #property.playersInside >= 1 then
        for i = 1, #property.playersInside do
            TriggerClientEvent("vms_housing:cl:updateProperty", property.playersInside[i], "ringDoorbell", propertyId,
                nil)
        end
    end
end)

-- ============================================
-- EVENT: Remove Police Seal
-- ============================================
RegisterNetEvent("vms_housing:sv:removePoliceSeal")
AddEventHandler("vms_housing:sv:removePoliceSeal", function(propertyId)
    if not Config.PropertyLockdown.Enable then
        return
    end

    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check job requirements
    if Config.PropertyLockdown.Jobs then
        local playerJob = SV.GetPlayerJob(player, "name")
        local hasJob = false

        if type(Config.PropertyLockdown.Jobs) == "table" then
            for _, job in ipairs(Config.PropertyLockdown.Jobs) do
                if job == playerJob then
                    hasJob = true
                    break
                end
            end
        else
            if Config.PropertyLockdown.Jobs == playerJob then
                hasJob = true
            end
        end

        if not hasJob then
            return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
        end
    end

    -- Remove lockdown
    property.metadata.lockdown = false

    -- Update database
    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
        json.encode(property.metadata),
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "lockdown", propertyId, {
        lockdown = property.metadata.lockdown
    }, playerId)

    -- Send webhook
    SV.Webhook("RemovedPoliceSealProperty",
        WebhookText["TITLE.RemovedPoliceSealProperty"],
        string.format(WebhookText["DESCRIPTION.RemovedPoliceSealProperty"], SV.GetCharacterName(player), playerId,
            propertyId),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Raid Property
-- ============================================
RegisterNetEvent("vms_housing:sv:raidProperty")
AddEventHandler("vms_housing:sv:raidProperty", function(propertyId)
    if not Config.PropertyRaids.Enable then
        return
    end

    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check raid permissions
    local allowed, reason = IsAllowedToRaid(playerId, player, property)
    if not allowed then
        if reason then
            library.Notification(playerId, TRANSLATE("notify.raid:" .. reason), "error", 5500)
        end
        return
    end

    local raidConfig = Config.PropertyRaids

    -- Check anti-burglary doors
    if property.metadata and property.metadata.upgrades and property.metadata.upgrades.antiBurglaryDoors then
        if not library.DrawChance(raidConfig.AntiBurglaryDoors.RaidChance) then
            return library.Notification(playerId, TRANSLATE("notify.raid:failed_due_to_anti_burglary"), "error", 5500)
        end
    end

    -- Remove raid item if configured
    if raidConfig.Item and raidConfig.Item.Required and raidConfig.Item.Name and raidConfig.Item.RemoveOnUse then
        SV.RemoveItem(playerId, player, raidConfig.Item.Name, raidConfig.Item.Count or 1)
    end

    -- Unlock property and set raid status
    property.metadata.locked = false
    property.isUnderRaid = true

    -- Break anti-burglary doors if configured
    if raidConfig.AntiBurglaryDoors.BreakOnRam then
        if property.metadata and property.metadata.upgrades and property.metadata.upgrades.antiBurglaryDoors then
            property.metadata.upgrades.antiBurglaryDoors = nil
        end
    end

    -- Update database
    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
        json.encode(property.metadata),
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "raided", propertyId, {
        antiBurglaryDoors = property.metadata and property.metadata.upgrades and
            property.metadata.upgrades.antiBurglaryDoors
    }, playerId)

    -- Send webhook
    SV.Webhook("RaidProperty",
        WebhookText["TITLE.RaidProperty"],
        string.format(WebhookText["DESCRIPTION.RaidProperty"], SV.GetCharacterName(player), playerId, propertyId),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Buy Key
-- ============================================
RegisterNetEvent("vms_housing:sv:buyKey")
AddEventHandler("vms_housing:sv:buyKey", function(propertyId, targetPlayerId)
    if not Config.UseKeysOnItem then
        return
    end

    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "keysManage") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Check key price
    if Config.KeyPrice > 0 then
        local playerMoney = SV.GetMoney(player, "bank")
        if not playerMoney or not tonumber(playerMoney) then
            return
        end

        if tonumber(playerMoney) < tonumber(Config.KeyPrice) then
            return library.Notification(playerId, TRANSLATE("notify.not_enough_money"), 5000, "error")
        end

        SV.RemoveMoney(player, "bank", tonumber(Config.KeyPrice))
    end

    -- Generate key serial number
    local keySerial = library.GenerateKeySerialNumber(propertyId)
    property.keys = json.decode(property.keys)

    -- Check keys limit
    if property.metadata.keysLimit then
        if #property.keys >= tonumber(property.metadata.keysLimit) then
            property.keys = json.encode(property.keys)
            return library.Notification(playerId, TRANSLATE("notify.property:reached_keys_limit"), "error", 5000)
        end
    else
        if #property.keys >= Config.KeysLimit then
            property.keys = json.encode(property.keys)
            return library.Notification(playerId, TRANSLATE("notify.property:reached_keys_limit"), "error", 5000)
        end
    end

    -- Add key
    table.insert(property.keys, keySerial)
    property.keys = json.encode(property.keys)

    -- Give key item to target player or buyer
    if targetPlayerId then
        local targetPlayer = SV.GetPlayer(tonumber(targetPlayerId))
        if targetPlayer then
            SV.AddItem(tonumber(targetPlayerId), targetPlayer, "house_key", 1, {
                propertyId = propertyId,
                keySerialNumber = keySerial
            })
        else
            SV.AddItem(playerId, player, "house_key", 1, {
                propertyId = propertyId,
                keySerialNumber = keySerial
            })
        end
    else
        SV.AddItem(playerId, player, "house_key", 1, {
            propertyId = propertyId,
            keySerialNumber = keySerial
        })
    end

    -- Update database
    MySQL.query("UPDATE `houses` SET `keys` = ? WHERE `id` = ?", {
        property.keys,
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "keys", propertyId, {
        keys = property.keys
    })

    -- Send webhook
    SV.Webhook("BoughtKeys",
        WebhookText["TITLE.BoughtKeys"],
        string.format(WebhookText["DESCRIPTION.BoughtKeys"], SV.GetCharacterName(player), playerId, keySerial, propertyId),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Give Key (Non-Item System)
-- ============================================
RegisterNetEvent("vms_housing:sv:giveKey")
AddEventHandler("vms_housing:sv:giveKey", function(propertyId, targetPlayerId)
    if Config.UseKeysOnItem then
        return
    end

    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    targetPlayerId = tonumber(targetPlayerId)

    local targetPlayer = SV.GetPlayer(targetPlayerId)
    if not targetPlayer then
        return
    end

    local targetName = SV.GetCharacterName(targetPlayer)
    local targetIdentifier = SV.GetIdentifier(targetPlayer)

    local property = GetProperty(propertyId)
    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "keysManage") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    property.keys = json.decode(property.keys)

    -- Check if player already has keys
    if property.keys[targetIdentifier] then
        property.keys = json.encode(property.keys)
        return library.Notification(playerId, TRANSLATE("notify.property:already_have_keys"), "error", 5500)
    end

    -- Count current keys
    local keyCount = 0
    for _ in pairs(property.keys) do
        keyCount = keyCount + 1
    end

    -- Check keys limit
    if property.metadata.keysLimit then
        if keyCount >= tonumber(property.metadata.keysLimit) then
            property.keys = json.encode(property.keys)
            return library.Notification(playerId, TRANSLATE("notify.property:reached_keys_limit"), "error", 5000)
        end
    else
        if keyCount >= Config.KeysLimit then
            property.keys = json.encode(property.keys)
            return library.Notification(playerId, TRANSLATE("notify.property:reached_keys_limit"), "error", 5000)
        end
    end

    -- Give keys
    library.Notification(playerId, TRANSLATE("notify.property:added_keys", targetName), 5500, "success")
    property.keys[targetIdentifier] = targetName
    property.keys = json.encode(property.keys)

    -- Update database
    MySQL.query("UPDATE `houses` SET `keys` = ? WHERE `id` = ?", {
        property.keys,
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "keys", propertyId, {
        keys = property.keys
    }, playerId)

    -- Send webhook
    SV.Webhook("GaveKeys",
        WebhookText["TITLE.GaveKeys"],
        string.format(WebhookText["DESCRIPTION.GaveKeys"], SV.GetCharacterName(player), playerId, targetName,
            targetPlayerId, targetIdentifier, propertyId),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Remove Key (Non-Item System)
-- ============================================
RegisterNetEvent("vms_housing:sv:removeKey")
AddEventHandler("vms_housing:sv:removeKey", function(propertyId, targetIdentifier)
    if Config.UseKeysOnItem then
        return
    end

    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    targetIdentifier = tostring(targetIdentifier)

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "keysManage") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    property.keys = json.decode(property.keys)

    -- Check if target has keys
    if not property.keys[targetIdentifier] then
        property.keys = json.encode(property.keys)
        return library.Notification(playerId, TRANSLATE("notify.property:player_dont_have_keys"), "error", 5500)
    end

    -- Notify and send webhook before removing
    library.Notification(playerId, TRANSLATE("notify.property:removed_keys", property.keys[targetIdentifier]), 5500,
        "success")

    SV.Webhook("RemovedKeys",
        WebhookText["TITLE.RemovedKeys"],
        string.format(WebhookText["DESCRIPTION.RemovedKeys"], SV.GetCharacterName(player), playerId,
            property.keys[targetIdentifier], targetIdentifier, propertyId),
        0,
        identifier
    )

    -- Remove keys
    property.keys[targetIdentifier] = nil
    property.keys = json.encode(property.keys)

    -- Update database
    MySQL.query("UPDATE `houses` SET `keys` = ? WHERE `id` = ?", {
        property.keys,
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "keys", propertyId, {
        keys = property.keys
    }, playerId)
end)

-- ============================================
-- EVENT: Lock Replacement
-- ============================================
RegisterNetEvent("vms_housing:sv:lockReplacement")
AddEventHandler("vms_housing:sv:lockReplacement", function(propertyId)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "keysManage") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Check lock replacement price
    if Config.LockReplacementPrice > 0 then
        local playerMoney = SV.GetMoney(player, "bank")
        if not playerMoney or not tonumber(playerMoney) then
            return
        end

        if tonumber(playerMoney) < tonumber(Config.LockReplacementPrice) then
            return library.Notification(playerId, TRANSLATE("notify.not_enough_money"), 5000, "error")
        end

        SV.RemoveMoney(player, "bank", tonumber(Config.LockReplacementPrice))
    end

    -- Replace lock (clear all keys)
    property.keys = json.encode({})

    -- Update database
    MySQL.query("UPDATE `houses` SET `keys` = ? WHERE `id` = ?", {
        property.keys,
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "keys", propertyId, {
        keys = property.keys
    })

    -- Send webhook
    SV.Webhook("LockReplacement",
        WebhookText["TITLE.LockReplacement"],
        string.format(WebhookText["DESCRIPTION.LockReplacement"], SV.GetCharacterName(player), playerId, propertyId),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Toggle Lock
-- ============================================
RegisterNetEvent("vms_housing:sv:toggleLock")
AddEventHandler("vms_housing:sv:toggleLock", function(propertyId, keySerial, lockAfterRaid)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Handle locking after raid
    if lockAfterRaid then
        property.isUnderRaid = false
        property.metadata.locked = true

        MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
            json.encode(property.metadata),
            tonumber(propertyId)
        })

        TriggerClientEvent("vms_housing:cl:updateProperty", -1, "toggleLock", propertyId, {
            locked = property.metadata.locked,
            isUnderRaid = property.isUnderRaid
        }, playerId)
        return
    end

    -- Check if player has keys
    if not library.HasKeys(playerId, identifier, propertyId, keySerial) and not lockAfterRaid then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Initialize lock state if not set
    if property.metadata.locked == nil then
        property.metadata.locked = true
    end

    -- Toggle lock state
    property.metadata.locked = not property.metadata.locked

    -- Update database
    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
        json.encode(property.metadata),
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "toggleLock", propertyId, {
        locked = property.metadata.locked,
        isUnderRaid = property.isUnderRaid
    }, playerId)
end)

-- ============================================
-- EVENT: Toggle Door Lock
-- ============================================
RegisterNetEvent("vms_housing:sv:toggleDoorlock")
AddEventHandler("vms_housing:sv:toggleDoorlock", function(propertyId, doorId, keySerial, isLockpick, isRaid, success)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Handle lockpick attempt
    if isLockpick then
        if not success then
            -- Lockpick failed - trigger alarm
            if DispatchAlertServer and Config.Alarm.AlertPoliceOnLockpickFail then
                if Config.Alarm.AlertPoliceOnlyWithUpgrade then
                    if not (Config.Alarm.AlertPoliceOnlyWithUpgrade and property.metadata and property.metadata.upgrades and property.metadata.upgrades.alarm) then
                        return
                    end
                end
                DispatchAlertServer(playerId, player, property, "failed")
            end
            return
        end

        -- Check lockpick item
        if Config.Lockpick and Config.Lockpick.Item and Config.Lockpick.Item.Required and Config.Lockpick.Item.Name then
            local itemCount = SV.GetItemCount(player, Config.Lockpick.Item.Name)
            local requiredCount = Config.Lockpick.Item.Count or 1

            if itemCount < requiredCount then
                return library.Notification(playerId, TRANSLATE("notify.lockpick:missing_item"), "error", 5000)
            end

            -- Remove lockpick item if configured
            if Config.Lockpick.Item.RemoveOnUse then
                SV.RemoveItem(playerId, player, Config.Lockpick.Item.Name, requiredCount)
            end
        end

        -- Trigger alarm on success
        if DispatchAlertServer and Config.Alarm.AlertPoliceOnLockpickSuccess then
            if Config.Alarm.AlertPoliceOnlyWithUpgrade then
                if Config.Alarm.AlertPoliceOnlyWithUpgrade and property.metadata and property.metadata.upgrades and property.metadata.upgrades.alarm then
                    DispatchAlertServer(playerId, player, property, "success")
                end
            end
        end

        -- Send webhook
        SV.Webhook("LockpickedPropertyDoors",
            WebhookText["TITLE.LockpickedPropertyDoors"],
            string.format(WebhookText["DESCRIPTION.LockpickedPropertyDoors"], SV.GetCharacterName(player), playerId,
                propertyId),
            0,
            identifier
        )

        -- Unlock door
        if property.metadata.doors[doorId] then
            property.metadata.doors[doorId].locked = false
        end

        -- Handle raid attempt
    elseif isRaid then
        if property.isUnderRaid then
            -- Lock door after raid
            if property.metadata.doors[doorId] then
                property.metadata.doors[doorId].locked = true
            end
            property.isUnderRaid = false
        else
            -- Check raid permissions
            local allowed, reason = IsAllowedToRaid(playerId, player, property)
            if not allowed then
                return library.Notification(playerId, TRANSLATE("notify.raid:" .. reason), "error", 5500)
            end

            local raidConfig = Config.PropertyRaids

            -- Check anti-burglary doors
            if property.metadata and property.metadata.upgrades and property.metadata.upgrades.antiBurglaryDoors then
                if not library.DrawChance(raidConfig.AntiBurglaryDoors.RaidChance) then
                    return library.Notification(playerId, TRANSLATE("notify.raid:failed_due_to_anti_burglary"), 5500,
                        "error")
                end
            end

            -- Remove raid item if configured
            if raidConfig.Item and raidConfig.Item.Required and raidConfig.Item.Name and raidConfig.Item.RemoveOnUse then
                SV.RemoveItem(playerId, player, raidConfig.Item.Name, raidConfig.Item.Count or 1)
            end

            -- Unlock door
            if property.metadata.doors[doorId] then
                property.metadata.doors[doorId].locked = false
            end

            property.isUnderRaid = true

            -- Break anti-burglary doors if configured
            if raidConfig.AntiBurglaryDoors.BreakOnRam then
                if property.metadata and property.metadata.upgrades and property.metadata.upgrades.antiBurglaryDoors then
                    property.metadata.upgrades.antiBurglaryDoors = nil

                    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
                        json.encode(property.metadata),
                        tonumber(propertyId)
                    })
                end
            end
        end

        -- Normal lock/unlock
    else
        -- Check if player has keys
        if not library.HasKeys(playerId, identifier, propertyId, keySerial) then
            return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
        end

        -- Toggle door lock
        if property.metadata.doors[doorId] then
            if property.metadata.doors[doorId].locked == nil then
                property.metadata.doors[doorId].locked = true
            else
                property.metadata.doors[doorId].locked = not property.metadata.doors[doorId].locked
            end
        end

        -- Update database
        MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
            json.encode(property.metadata),
            tonumber(propertyId)
        })
    end

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "toggleDoorlock", propertyId, {
        doorId = doorId,
        locked = property.metadata.doors[doorId].locked,
        antiBurglaryDoors = property.metadata and property.metadata.upgrades and
            property.metadata.upgrades.antiBurglaryDoors,
        isUnderRaid = property.isUnderRaid
    }, playerId)
end)

-- ============================================
-- EVENT: Started Lockpick Doors
-- ============================================
RegisterNetEvent("vms_housing:sv:startedLockpickDoors")
AddEventHandler("vms_housing:sv:startedLockpickDoors", function(propertyId)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local property = GetProperty(propertyId)
    if not property then
        return
    end

    -- Alert police on lockpick start
    if DispatchAlertServer and Config.Alarm.AlertPoliceOnLockpickStart then
        if Config.Alarm.AlertPoliceOnlyWithUpgrade then
            if not (Config.Alarm.AlertPoliceOnlyWithUpgrade and property.metadata and property.metadata.upgrades and property.metadata.upgrades.alarm) then
                return
            end
        end
        DispatchAlertServer(playerId, player, property, "start")
    end
end)

-- ============================================
-- EVENT: Lockpick Doors
-- ============================================
RegisterNetEvent("vms_housing:sv:lockpickDoors")
AddEventHandler("vms_housing:sv:lockpickDoors", function(propertyId, success)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    if not success then
        -- Lockpick failed - trigger alarm
        if DispatchAlertServer and Config.Alarm.AlertPoliceOnLockpickFail then
            if Config.Alarm.AlertPoliceOnlyWithUpgrade then
                if not (Config.Alarm.AlertPoliceOnlyWithUpgrade and property.metadata and property.metadata.upgrades and property.metadata.upgrades.alarm) then
                    return
                end
            end
            DispatchAlertServer(playerId, player, property, "failed")
        end
        return
    end

    -- Check lockpick item
    if Config.Lockpick and Config.Lockpick.Item and Config.Lockpick.Item.Required and Config.Lockpick.Item.Name then
        local itemCount = SV.GetItemCount(player, Config.Lockpick.Item.Name)
        local requiredCount = Config.Lockpick.Item.Count or 1

        if itemCount < requiredCount then
            return library.Notification(playerId, TRANSLATE("notify.lockpick:missing_item"), "error", 5000)
        end

        -- Remove lockpick item if configured
        if Config.Lockpick.Item.RemoveOnUse then
            SV.RemoveItem(playerId, player, Config.Lockpick.Item.Name, requiredCount)
        end
    end

    -- Trigger alarm on success
    if DispatchAlertServer and Config.Alarm.AlertPoliceOnLockpickSuccess then
        if Config.Alarm.AlertPoliceOnlyWithUpgrade then
            if Config.Alarm.AlertPoliceOnlyWithUpgrade and property.metadata and property.metadata.upgrades and property.metadata.upgrades.alarm then
                DispatchAlertServer(playerId, player, property, "success")
            end
        end
    end

    -- Unlock property
    property.metadata.locked = false

    -- Update database
    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
        json.encode(property.metadata),
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "toggleLock", propertyId, {
        locked = property.metadata.locked,
        isUnderRaid = property.isUnderRaid
    }, playerId)

    -- Send webhook
    SV.Webhook("LockpickedPropertyDoors",
        WebhookText["TITLE.LockpickedPropertyDoors"],
        string.format(WebhookText["DESCRIPTION.LockpickedPropertyDoors"], SV.GetCharacterName(player), playerId,
            propertyId),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Lockdown Property
-- ============================================
RegisterNetEvent("vms_housing:sv:lockdown")
AddEventHandler("vms_housing:sv:lockdown", function(propertyId)
    local playerId = source

    if not Config.PropertyLockdown.Enable then
        return
    end

    local player = SV.GetPlayer(playerId)
    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check job requirements
    if Config.PropertyLockdown.Jobs then
        local playerJob = SV.GetPlayerJob(player, "name")
        local hasJob = false

        if type(Config.PropertyLockdown.Jobs) == "table" then
            for _, job in ipairs(Config.PropertyLockdown.Jobs) do
                if job == playerJob then
                    hasJob = true
                    break
                end
            end
        else
            if Config.PropertyLockdown.Jobs == playerJob then
                hasJob = true
            end
        end

        if not hasJob then
            return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
        end
    end

    -- Set lockdown
    property.metadata.lockdown = true

    -- Update database
    MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
        json.encode(property.metadata),
        tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "lockdown", propertyId, {
        lockdown = property.metadata.lockdown
    }, playerId)

    -- Send webhook
    SV.Webhook("LockdownProperty",
        WebhookText["TITLE.LockdownProperty"],
        string.format(WebhookText["DESCRIPTION.LockdownProperty"], SV.GetCharacterName(player), playerId, propertyId),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Player Logout Handler
-- ============================================
AddEventHandler(Config.PlayerLogoutServer, function(playerId)
    local player = Player(playerId)
    local currentProperty = nil

    -- Get current property from player state
    if player then
        currentProperty = player.state.currentProperty
    end

    -- Get framework player object
    local svPlayer = SV.GetPlayer(playerId)
    if not svPlayer then
        return
    end

    local identifier = SV.GetIdentifier(svPlayer)

    -- Save last property to database
    -- if currentProperty then
    --     MySQL.update("UPDATE `users` SET `last_property` = ? WHERE `identifier` = ?",
    --         {
    --             json.encode({ id = currentProperty }),
    --             identifier
    --         }
    --     )
    -- end

    if currentProperty then
        TriggerClientEvent("vms_housing:cl:playerDropped", playerId)
        RemovePlayerFromShellInstance(playerId)
    end

    local property = Properties[currentProperty]
    if property and property.playersInside then
        for i = #property.playersInside, 1, -1 do
            if property.playersInside[i] == playerId then
                table.remove(property.playersInside, i)
                break
            end
        end
    end
end)

-- ============================================
-- COMMAND: Tebex Property Purchase
-- ============================================
RegisterCommand("TebexProperty", function(source, args, rawCommand)
    -- Only allow console to run this command
    if source ~= 0 then
        return
    end

    -- Validate arguments
    if not args[1] or not args[2] then
        print("^1[TEBEX] ^7Missing arguments.")
        return
    end

    local playerId = tonumber(args[1])
    local propertyId = tostring(args[2])

    -- Get player
    local player = SV.GetPlayer(playerId)
    if not player then
        library.Debug("^1[TEBEX] ^7The player making the purchase is offline.")
        return
    end

    -- Get player identifier
    local identifier = SV.GetIdentifier(player)

    -- Get property
    local property = GetProperty(propertyId)
    if not property then
        library.Debug(string.format("^1[TEBEX] ^7Property %s not found for SID %s", propertyId, playerId))
        return
    end

    -- Check if property already has an owner
    if property.owner then
        library.Debug(string.format("^1[TEBEX] ^7Property %s has owner (SID %s)", propertyId, playerId))
        return
    end

    library.Debug(string.format("^2[TEBEX] ^7Successfully added Property %s to Owner %s", propertyId, playerId))

    -- Update cadastral tax period if enabled
    local updateMetadata = false
    if Config.CityHallTaxes and Config.CityHallTaxes.PropertyCadastralTax and Config.CityHallTaxes.PropertyCadastralTax.Enabled then
        property.metadata.lastCadastralPeriod = os.date("%m:%Y", os.time())
        updateMetadata = true
    end

    -- Set property owner
    property.owner = identifier
    property.owner_name = SV.GetCharacterName(player)
    property.sale.active = false
    property.rental.active = false
    property.bills = library.GetOrCreateBills(propertyId)
    property.unpaidBills = 0

    -- Build SQL query
    local sqlQuery = "UPDATE houses SET owner = @owner, owner_name = @owner_name, sale = @sale, rental = @rental"
    if updateMetadata then
        sqlQuery = sqlQuery .. ", metadata = @metadata"
    end
    sqlQuery = sqlQuery .. " WHERE id = @id"

    -- Update database
    MySQL.update.await(sqlQuery, {
        ["@owner"] = property.owner,
        ["@owner_name"] = property.owner_name,
        ["@metadata"] = json.encode(property.metadata),
        ["@sale"] = json.encode(property.sale),
        ["@rental"] = json.encode(property.rental),
        ["@id"] = tonumber(propertyId)
    })

    -- Notify all clients of the new owner
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "newOwner", propertyId, {
        owner = property.owner,
        owner_name = property.owner_name,
        sale = property.sale,
        rental = property.rental,
        bills = property.bills
    })
end, false)

-- Delivery processing thread moved to top of file after initialization

-- ============================================
-- TEST COMMAND: Force Process Deliveries
-- ============================================
RegisterCommand("testdelivery", function(source, args, rawCommand)
    if #PendingDeliveries > 0 then
        -- Show details of each pending delivery
        for i, delivery in ipairs(PendingDeliveries) do
            local timeLeft = delivery.deliveryTime - os.time()
        end
    end

    if source == 0 then
        -- Force all pending deliveries to be ready
        for i, delivery in ipairs(PendingDeliveries) do
            delivery.deliveryTime = os.time() - 1
        end

        ProcessPendingDeliveries(200)
    else
        local playerId = source
        -- Check if player is admin or has permission
        -- Force process deliveries
        for i, delivery in ipairs(PendingDeliveries) do
            delivery.deliveryTime = os.time() - 1
        end

        ProcessPendingDeliveries(200)
    end
end, false)

-- ============================================
-- COMMAND: Clear Pending Deliveries
-- ============================================
RegisterCommand("cleardeliveries", function(source, args, rawCommand)
    if source == 0 or source then -- Allow from console or admin
        local count = #PendingDeliveries
        PendingDeliveries = {}
    end
end, false)

-- ============================================
-- FUNCTION: Process Pending Deliveries
-- ============================================
function ProcessPendingDeliveries(maxDeliveries)
    -- Only process if delivery type is 2 or 3
    if Config.DeliveryType ~= 2 and Config.DeliveryType ~= 3 then
        return
    end

    local currentTime = os.time()
    local deliveredFurniture = {}
    local processedCount = 0

    -- Process pending deliveries in reverse order
    for i = #PendingDeliveries, 1, -1 do
        if processedCount >= maxDeliveries then
            break
        end

        local delivery = PendingDeliveries[i]

        -- Check if delivery time has passed
        if currentTime >= delivery.deliveryTime then
            local propertyId = tostring(delivery.propertyId)
            local property = Properties[propertyId]

            if property and property.furniture then
                -- Find the furniture item
                local furnitureIndex = nil
                for index, furniture in pairs(property.furniture) do
                    if furniture.id == delivery.furnitureId then
                        furnitureIndex = index
                        break
                    end
                end

                if furnitureIndex then
                    local furniture = property.furniture[furnitureIndex]
                    furniture.metadata.deliveryTime = nil

                    -- Mark as delivered if delivery type is 3
                    if Config.DeliveryType == 3 then
                        if property.metadata and property.metadata.deliveryType and property.metadata.delivery then
                            furniture.metadata.delivered = true
                        end
                    end

                    -- Update database
                    MySQL.update("UPDATE `houses_furniture` SET `metadata` = ? WHERE `id` = ? AND `house_id` = ?", {
                        json.encode(furniture.metadata),
                        delivery.furnitureId,
                        tonumber(delivery.propertyId)
                    })

                    -- Track delivered furniture
                    if not deliveredFurniture[propertyId] then
                        deliveredFurniture[propertyId] = {}
                    end
                    table.insert(deliveredFurniture[propertyId], delivery.furnitureId)

                    -- Remove from pending deliveries
                    table.remove(PendingDeliveries, i)
                    processedCount = processedCount + 1
                end
            end
        end
    end

    -- Notify clients of delivered furniture
    if next(deliveredFurniture) then
        -- For deliveredFurniture, we pass the data as propertyId since it contains multiple properties
        TriggerClientEvent("vms_housing:cl:updateProperty", -1, "deliveredFurniture", "multiple", deliveredFurniture)
    end
end

-- GetProperty function moved to top of file

-- ============================================
-- FUNCTION: Get Player Properties
-- ============================================
function GetPlayerProperties(playerIdOrIdentifier)
    local playerProperties = {}
    local identifier = nil

    -- Get identifier from player ID or use provided identifier
    if tonumber(playerIdOrIdentifier) then
        local player = SV.GetPlayer(playerIdOrIdentifier)
        if not player then
            return nil
        end

        identifier = SV.GetIdentifier(player)
        if not identifier then
            return nil
        end
    else
        identifier = playerIdOrIdentifier
    end

    -- Find all properties owned or rented by player
    if identifier then
        for propertyId, property in pairs(Properties) do
            if property.owner == identifier or property.renter == identifier then
                table.insert(playerProperties, property)
            end
        end
    end

    return playerProperties
end

-- ============================================
-- FUNCTION: Get Player Current Property
-- ============================================
function GetPlayerCurrentProperty(playerId)
    local player = Player(playerId)
    if not player then
        return nil
    end

    local currentProperty = Properties[tostring(player.state.currentProperty)]
    if not currentProperty then
        return nil
    end

    return currentProperty
end

-- ============================================
-- FUNCTION: Check if Allowed to Raid
-- ============================================
function IsAllowedToRaid(playerId, player, property)
    local raidConfig = Config.PropertyRaids

    -- Check if raids are enabled
    if not raidConfig or not raidConfig.Enable then
        return false, nil
    end

    -- Check anti-burglary doors
    if raidConfig.AntiBurglaryDoors and not raidConfig.AntiBurglaryDoors.AllowRaid then
        if property.metadata and property.metadata.upgrades and property.metadata.upgrades.antiBurglaryDoors then
            return false, "anti_burglary_doors"
        end
    end

    -- Check job requirements
    if raidConfig.Jobs then
        local hasJob = false
        local playerJob = SV.GetPlayerJob(player, "name")

        if type(raidConfig.Jobs) == "table" then
            for _, job in ipairs(raidConfig.Jobs) do
                if job == playerJob then
                    hasJob = true
                    break
                end
            end
        else
            if raidConfig.Jobs == playerJob then
                hasJob = true
            end
        end

        if not hasJob then
            return false, "missing_job"
        end
    end

    -- Check item requirements
    if raidConfig.Item and raidConfig.Item.Required and raidConfig.Item.Name then
        local itemCount = SV.GetItemCount(player, raidConfig.Item.Name)
        local requiredCount = raidConfig.Item.Count or 1

        if itemCount < requiredCount then
            return false, "missing_item"
        end
    end

    return true
end

-- ============================================
-- FUNCTION: Point in Polygon Check
-- ============================================
function isPointInPolygon(point, polygon)
    local crossings = 0
    local polygonSize = #polygon
    local x = point.x
    local y = point.y

    for i = 1, polygonSize do
        local j = (i % polygonSize) + 1
        local vertex1 = polygon[i]
        local vertex2 = polygon[j]

        if (y < vertex1.y) ~= (y < vertex2.y) then
            local intersectionX = (vertex2.x - vertex1.x) * (y - vertex1.y) / (vertex2.y - vertex1.y) + vertex1.x
            if x < intersectionX then
                crossings = crossings + 1
            end
        end
    end

    return crossings % 2 == 1
end

-- GetWeekPeriod function moved to server/init.lua to fix load order issue

-- ============================================
-- FUNCTION: Add Starter Apartment
-- ============================================
function AddStarterApartment(apartmentData)
    local insertId = apartmentData

    -- Create property entry
    local propertyId = tostring(insertId)
    Properties[propertyId] = {
        id = insertId,
        object_id = apartmentData.object_id,
        owner = apartmentData.owner,
        owner_name = apartmentData.owner_name,
        type = apartmentData.type,
        name = string.format(Config.StarterApartments.Name, insertId),
        region = apartmentData.region,
        address = apartmentData.address,
        furniture = {},
        bills = library.GetOrCreateBills(insertId) or {},
        unpaidBills = 0,
        keys = json.encode({}),
        permissions = {},
        metadata = apartmentData.metadata,
        sale = apartmentData.sale,
        rental = apartmentData.rental,
        description = apartmentData.description,
        last_enter = 0,
        creator = apartmentData.creator
    }

    -- Update property name in database
    MySQL.query("UPDATE `houses` SET `name` = ? WHERE `id` = ?", {
        Properties[propertyId].name,
        tonumber(insertId)
    })

    -- Notify all clients of the new property
    TriggerClientEvent("vms_housing:cl:createdHouse", -1, propertyId, Properties[propertyId])
end

-- ============================================
-- FUNCTION: Delete Property
-- ============================================
function DeleteProperty(propertyId)
    MySQL.query("DELETE FROM `houses` WHERE id = ?", { propertyId }, function(result)
        Properties[tostring(propertyId)] = nil
        TriggerClientEvent("vms_housing:cl:removedHouse", -1, tostring(propertyId))
    end)
end

-- ============================================
-- FUNCTION: Enter Property
-- ============================================
function EnterProperty(playerId, propertyData)
    AdminFlags[playerId] = true
    TriggerClientEvent("vms_housing:cl:enterHouse", playerId, propertyData)
end

-- ============================================
-- REGISTER CALLBACKS (Moved here where code executes properly)
-- ============================================
Citizen.CreateThread(function()
    Citizen.Wait(500) -- Wait for everything to load

    if not library or not library.RegisterCallback then
        return
    end

    -- Register openManageMenu callback
    library.RegisterCallback("vms_housing:openManageMenu", function(source, cb, propertyId)
        local playerId = source
        local property = GetProperty(propertyId)

        if not property then
            cb({
                bills = {},
                unpaidRentBills = 0,
                unpaidBills = 0
            })
            return
        end

        -- Handle light state for monthly billing
        if library.HandleLightStateMonthOverlap then
            library.HandleLightStateMonthOverlap(propertyId)
        end
        if library.ApplyCurrentLightUsage then
            library.ApplyCurrentLightUsage(propertyId, os.time(), true)
        end

        -- Get or create bills
        local bills = library.GetOrCreateBills and library.GetOrCreateBills(propertyId) or {}

        cb({
            bills = bills,
            unpaidRentBills = property.unpaidRentBills or 0,
            unpaidBills = property.unpaidBills or 0
        })
    end)

    -- Register canEnterHouse callback
    library.RegisterCallback("vms_housing:canEnterHouse", function(source, cb)
        local playerId = source
        local player = SV.GetPlayer(playerId)
        if not player then
            cb(false)
            return
        end
        local canEnter = SV.CanEnterHouse and SV.CanEnterHouse(playerId, player) or true
        cb(canEnter)
    end)

    -- Register canExitHouse callback
    library.RegisterCallback("vms_housing:canExitHouse", function(source, cb)
        local playerId = source
        local player = SV.GetPlayer(playerId)
        if not player then
            cb(false)
            return
        end
        local canExit = SV.CanExitHouse and SV.CanExitHouse(playerId, player) or true
        cb(canExit)
    end)

    library.RegisterCallback("vms_housing:checkApartmentActions", function(source, cb, propertyId)
        local playerId = source
        local property = GetProperty(propertyId)

        if not property then
            return cb(false)
        end

        local player = SV.GetPlayer(playerId)
        local playerJob = SV.GetPlayerJob(player, "name")

        local allowedLockdown = false
        local allowedRemovePoliceSeal = false
        local allowedRaid = false
        local allowedLockAfterRaid = false
        local allowedLockpick = false

        -- Check Property Lockdown permissions
        if Config.PropertyLockdown and Config.PropertyLockdown.Enable then
            local hasJob = false

            -- Check job requirements
            if Config.PropertyLockdown.Jobs then
                if next(Config.PropertyLockdown.Jobs) then
                    if type(Config.PropertyLockdown.Jobs) == "table" then
                        for _, job in ipairs(Config.PropertyLockdown.Jobs) do
                            if job == playerJob then
                                hasJob = true
                                break
                            end
                        end
                    else
                        if Config.PropertyLockdown.Jobs == playerJob then
                            hasJob = true
                        end
                    end
                end
            else
                hasJob = true
            end

            -- Check item requirements
            local hasItem = false
            if Config.PropertyLockdown.Item and Config.PropertyLockdown.Item.Required then
                local itemCount = SV.GetItemCount(player, Config.PropertyLockdown.Item.Name)
                local requiredCount = Config.PropertyLockdown.Item.Count or 1
                if itemCount >= requiredCount then
                    hasItem = true
                end
            else
                hasItem = true
            end
            allowedLockdown = hasJob and hasItem
            allowedRemovePoliceSeal = hasJob
        end

        -- Check Property Raid permissions
        if Config.PropertyRaids and Config.PropertyRaids.Enable then
            local hasJob = false

            -- Check job requirements
            if Config.PropertyRaids.Jobs then
                if next(Config.PropertyRaids.Jobs) then
                    if type(Config.PropertyRaids.Jobs) == "table" then
                        for _, job in ipairs(Config.PropertyRaids.Jobs) do
                            if job == playerJob then
                                hasJob = true
                                break
                            end
                        end
                    else
                        if Config.PropertyRaids.Jobs == playerJob then
                            hasJob = true
                        end
                    end
                end
            else
                hasJob = true
            end

            -- Check item requirements
            local hasItem = false
            if Config.PropertyRaids.Item and Config.PropertyRaids.Item.Required then
                local itemCount = SV.GetItemCount(player, Config.PropertyRaids.Item.Name)
                local requiredCount = Config.PropertyRaids.Item.Count or 1
                if itemCount >= requiredCount then
                    hasItem = true
                end
            else
                hasItem = true
            end

            allowedRaid = hasJob and hasItem
            allowedLockAfterRaid = hasJob
        end

        -- Check Lockpick permissions
        if Config.Lockpick and Config.Lockpick.Enable then
            local hasItem = false

            if Config.Lockpick.Item and Config.Lockpick.Item.Required then
                local itemCount = SV.GetItemCount(player, Config.Lockpick.Item.Name)
                local requiredCount = Config.Lockpick.Item.Count or 1
                if itemCount >= requiredCount then
                    hasItem = true
                end
            else
                hasItem = true
            end

            allowedLockpick = hasItem
        end

        cb({
            allowedLockdown = allowedLockdown,
            allowedRemovePoliceSeal = allowedRemovePoliceSeal,
            allowedRaid = allowedRaid,
            allowedLockAfterRaid = allowedLockAfterRaid,
            allowedLockpick = allowedLockpick
        })
    end)

    -- Register isAllowedToUseAdmin callback
    library.RegisterCallback("vms_housing:isAllowedToUseAdmin", function(source, cb)
        cb(AdminFlags[source])
        AdminFlags[source] = nil
    end)

    -- Register isAllowedToRaid callback
    library.RegisterCallback("vms_housing:isAllowedToRaid", function(source, cb, propertyId)
        local playerId = source
        local player = SV.GetPlayer(playerId)

        if not player then
            return cb(false)
        end

        local property = GetProperty(propertyId)
        if not property then
            return cb(false)
        end

        local allowed, reason = IsAllowedToRaid(playerId, player, property)

        if not allowed and reason then
            library.Notification(playerId, TRANSLATE("notify.raid:" .. reason), "error", 5500)
        end

        cb(allowed)
    end)

    -- Register purchaseUpgrade callback
    library.RegisterCallback("vms_housing:purchaseUpgrade", function(source, cb, propertyId, upgradeName)
        local playerId = source
        local xPlayer = SV.GetPlayer(playerId)

        if not xPlayer then
            return cb(false)
        end

        local property = GetProperty(propertyId)
        if not property then
            library.Notification(playerId, "Property not found", "error", 5000)
            return cb(false)
        end

        -- Check if player has permission
        local identifier = SV.GetIdentifier(xPlayer)
        if not library.HasAnyPermission(propertyId, identifier) then
            library.Notification(playerId, "You don't have permission to purchase upgrades", "error", 5000)
            return cb(false)
        end

        -- Get upgrade config
        local upgradeConfig = Config.Upgrades[upgradeName]
        if not upgradeConfig then
            library.Notification(playerId, "Upgrade not found", "error", 5000)
            return cb(false)
        end

        -- Check if already owned (for non-level upgrades)
        if not upgradeConfig.levels then
            if property.metadata.upgrades and property.metadata.upgrades[upgradeConfig.metadata] then
                library.Notification(playerId, "You already own this upgrade", "error", 5000)
                return cb(false)
            end
        end

        -- Calculate price
        local price = upgradeConfig.price or 0

        -- For level-based upgrades, get next level price
        if upgradeConfig.levels then
            local currentLevel = property.metadata.upgrades and property.metadata.upgrades[upgradeConfig.metadata] or 0
            local nextLevel = currentLevel + 1

            if not upgradeConfig.levels[nextLevel] then
                library.Notification(playerId, "Maximum level reached", "error", 5000)
                return cb(false)
            end

            price = upgradeConfig.levels[nextLevel].price or 0
        end

        -- Check if player has enough money
        local playerMoney = SV.GetMoney(xPlayer, "bank")
        if playerMoney < price then
            library.Notification(playerId, "Not enough money in bank", "error", 5000)
            return cb(false)
        end

        -- Remove money
        SV.RemoveMoney(xPlayer, "bank", price)

        -- Initialize upgrades table if not exists
        if not property.metadata.upgrades then
            property.metadata.upgrades = {}
        end

        -- Add upgrade
        if upgradeConfig.levels then
            -- Level-based upgrade
            local currentLevel = property.metadata.upgrades[upgradeConfig.metadata] or 0
            property.metadata.upgrades[upgradeConfig.metadata] = currentLevel + 1
        else
            -- Boolean upgrade
            property.metadata.upgrades[upgradeConfig.metadata] = true
        end

        -- Save to database
        MySQL.query("UPDATE `houses` SET `metadata` = ? WHERE `id` = ?", {
            json.encode(property.metadata),
            tonumber(propertyId)
        })

        -- Sync to all clients
        TriggerClientEvent("vms_housing:cl:syncProperty", -1, propertyId, property)

        -- Notify player
        library.Notification(playerId, "Upgrade purchased successfully!", "success", 5000)

        cb(true)
    end)
end)

-- ============================================
-- EXPORTS
-- ============================================
exports("GetProperty", GetProperty)
exports("GetPlayerProperties", GetPlayerProperties)
exports("GetPlayerCurrentProperty", GetPlayerCurrentProperty)
exports("IsPlayerInProperty", IsPlayerInProperty)
exports("AddStarterApartment", AddStarterApartment)
exports("DeleteProperty", DeleteProperty)
exports("EnterProperty", EnterProperty)

-- ============================================
-- THREAD: Register Usable Items
-- ============================================
Citizen.CreateThread(function()
    if Config.UseKeysOnItem then
        SV.RegisterUsableItem("house_key", function(source, item, itemData)
            local propertyId = itemData.metadata.propertyId
            if not propertyId then
                return
            end

            local playerId = source
            local player = SV.GetPlayer(playerId)
            local identifier = SV.GetIdentifier(player)
            local keySerial = itemData.metadata.keySerialNumber

            if library.HasKeys(playerId, identifier, propertyId, keySerial) then
                TriggerClientEvent("vms_housing:cl:usedKeyItem", playerId, propertyId, keySerial)
            end
        end)
    end
end)

-- The duplicate RegisterAllCallbacks code has been removed
-- Callbacks are already registered in the CreateThread above (line 1992)

-- Keep the rest of the code for now (we'll clean it up later)
if false then -- This disables the old callback code
    library.RegisterCallback("vms_housing:useStaticInteractable",
        function(source, cb, propertyId, interactableName, cooldownMs, extraData1, extraData2)
            local playerId = source
            local property = GetProperty(propertyId)

            if not property then
                return cb(false)
            end

            local currentTime = GetGameTimer()
            local cooldown = cooldownMs or 10000

            -- Initialize cooldown tracking for property
            if not InteractableCooldowns[propertyId] then
                InteractableCooldowns[propertyId] = {}
            end

            -- Check and set cooldown
            local lastUse = InteractableCooldowns[propertyId][interactableName] or 0
            if currentTime < lastUse then
                return cb(false)
            end

            InteractableCooldowns[propertyId][interactableName] = currentTime + cooldown

            -- Apply water usage if interactable is water-related
            if extraData2 and extraData2 == "water" then
                library.ApplyWaterUsage(propertyId, extraData1)
            end

            cb(true)
        end)
end

-- ============================================
-- CALLBACK: Check Apartment Actions
-- ============================================
if library and library.RegisterCallback then
    library.RegisterCallback("vms_housing:checkApartmentActions", function(source, cb, propertyId)
        local playerId = source
        local property = GetProperty(propertyId)

        if not property then
            return cb(false)
        end

        local player = SV.GetPlayer(playerId)
        local playerJob = SV.GetPlayerJob(player, "name")

        local allowedLockdown = false
        local allowedRemovePoliceSeal = false
        local allowedRaid = false
        local allowedLockAfterRaid = false
        local allowedLockpick = false

        -- Check Property Lockdown permissions
        if Config.PropertyLockdown and Config.PropertyLockdown.Enable then
            local hasJob = false

            -- Check job requirements
            if Config.PropertyLockdown.Jobs then
                if next(Config.PropertyLockdown.Jobs) then
                    if type(Config.PropertyLockdown.Jobs) == "table" then
                        for _, job in ipairs(Config.PropertyLockdown.Jobs) do
                            if job == playerJob then
                                hasJob = true
                                break
                            end
                        end
                    else
                        if Config.PropertyLockdown.Jobs == playerJob then
                            hasJob = true
                        end
                    end
                end
            else
                hasJob = true
            end

            -- Check item requirements
            local hasItem = false
            if Config.PropertyLockdown.Item and Config.PropertyLockdown.Item.Required then
                local itemCount = SV.GetItemCount(player, Config.PropertyLockdown.Item.Name)
                local requiredCount = Config.PropertyLockdown.Item.Count or 1
                if itemCount >= requiredCount then
                    hasItem = true
                end
            else
                hasItem = true
            end
            allowedLockdown = hasJob and hasItem
            allowedRemovePoliceSeal = hasJob
        end

        -- Check Property Raid permissions
        if Config.PropertyRaids and Config.PropertyRaids.Enable then
            local hasJob = false

            -- Check job requirements
            if Config.PropertyRaids.Jobs then
                if next(Config.PropertyRaids.Jobs) then
                    if type(Config.PropertyRaids.Jobs) == "table" then
                        for _, job in ipairs(Config.PropertyRaids.Jobs) do
                            if job == playerJob then
                                hasJob = true
                                break
                            end
                        end
                    else
                        if Config.PropertyRaids.Jobs == playerJob then
                            hasJob = true
                        end
                    end
                end
            else
                hasJob = true
            end

            -- Check item requirements
            local hasItem = false
            if Config.PropertyRaids.Item and Config.PropertyRaids.Item.Required then
                local itemCount = SV.GetItemCount(player, Config.PropertyRaids.Item.Name)
                local requiredCount = Config.PropertyRaids.Item.Count or 1
                if itemCount >= requiredCount then
                    hasItem = true
                end
            else
                hasItem = true
            end

            allowedRaid = hasJob and hasItem
            allowedLockAfterRaid = hasJob
        end

        -- Check Lockpick permissions
        if Config.Lockpick and Config.Lockpick.Enable then
            local hasItem = false

            if Config.Lockpick.Item and Config.Lockpick.Item.Required then
                local itemCount = SV.GetItemCount(player, Config.Lockpick.Item.Name)
                local requiredCount = Config.Lockpick.Item.Count or 1
                if itemCount >= requiredCount then
                    hasItem = true
                end
            else
                hasItem = true
            end

            allowedLockpick = hasItem
        end

        cb({
            allowedLockdown = allowedLockdown,
            allowedRemovePoliceSeal = allowedRemovePoliceSeal,
            allowedRaid = allowedRaid,
            allowedLockAfterRaid = allowedLockAfterRaid,
            allowedLockpick = allowedLockpick
        })
    end)
end

-- ============================================
-- CALLBACK: Check Last Property
-- ============================================
if library and library.RegisterCallback then
    library.RegisterCallback("vms_housing:checkLastProperty", function(source, cb)
        -- local playerId = source
        -- local player = SV.GetPlayer(playerId)

        -- if not player then
        --     return cb(false)
        -- end

        -- local tableName = Config.Core == "ESX" and "users" or "players"
        -- local identifierColumn = Config.Core == "ESX" and "identifier" or "citizenid"
        -- local query = string.format("SELECT `last_property` FROM `%s` WHERE `%s` = ?", tableName, identifierColumn)

        -- local result = MySQL.single.await(query, { SV.GetIdentifier(player) })

        -- if result and result.last_property then
        --     local lastPropertyData = json.decode(result.last_property)
        --     local property = GetProperty(tostring(lastPropertyData.id))

        --     if property then
        --         local propertyObject = nil
        --         if property.object_id then
        --             propertyObject = GetProperty(tostring(property.object_id))
        --         end

        --         local isShell = property.type == "shell" or (property.metadata and property.metadata.shell)
        --         AssignPlayerToShellInstance(playerId, lastPropertyData.id, isShell)

        --         return cb(true, property, propertyObject)
        --     end
        -- end

        cb(false)
    end)
end

-- ============================================
-- CALLBACK: Check if Allowed to Use Admin
-- ============================================
if library and library.RegisterCallback then
    library.RegisterCallback("vms_housing:isAllowedToUseAdmin", function(source, cb)
        cb(AdminFlags[source])
        AdminFlags = nil
    end)
end

-- ============================================
-- EVENT: Automatic Sale
-- ============================================
RegisterNetEvent("vms_housing:sv:automaticSale")
AddEventHandler("vms_housing:sv:automaticSale", function(propertyId)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Handle apartment selection
    if extraData and extraData.apartmentId then
        if tostring(propertyId) ~= tostring(extraData.apartmentId) then
            local objectId = property.id
            propertyId = extraData.apartmentId
            property = GetProperty(extraData.apartmentId)

            if not property then
                return
            end

            if property.object_id and property.object_id ~= objectId then
                return
            end
        end
    end

    -- Check if property already has a renter
    if property.renter then
        return
    end

    -- Validate rental is active
    if not (property.metadata and property.rental and property.rental.active and property.rental.price) then
        return
    end

    -- Check max properties limit
    if Config.MaxPropertiesPerPlayer and Config.MaxPropertiesPerPlayer >= 0 then
        if Config.MaxPropertiesPerPlayer ~= -1 then
            local playerProperties = GetPlayerProperties(identifier)
            if #playerProperties >= Config.MaxPropertiesPerPlayer then
                return library.Notification(playerId, TRANSLATE("notify.reached_properties_limit"), "error", 5000)
            end
        end
    end

    -- Calculate rental price based on cycle
    local rentalPrice
    if rentalCycle == "weekly" then
        -- Convert monthly price to weekly: (price * 12 months) / 52.17857 weeks
        rentalPrice = math.floor(tonumber(property.rental.price) * 12 / 52.17857142857143)
    else
        rentalPrice = tonumber(property.rental.price)
    end

    -- Check player money
    local playerMoney = SV.GetMoney(player, paymentMethod)
    if not playerMoney or not tonumber(playerMoney) then
        return
    end

    if tonumber(playerMoney) < tonumber(rentalPrice) then
        return library.Notification(playerId, TRANSLATE("notify.not_enough_money"), 5000, "error")
    end

    -- Handle IPL theme selection
    if property.type == "ipl" and extraData and extraData.selectedTheme then
        if property.metadata.ipl and extraData.selectedTheme then
            local iplConfig = AvailableIPLS[property.metadata.ipl]
            if iplConfig and iplConfig.settings and iplConfig.settings.Themes and iplConfig.settings.Themes[extraData.selectedTheme] then
                property.metadata.iplTheme = extraData.selectedTheme
                updateTheme = true
            end
        end
    end

    -- Remove money from player
    SV.RemoveMoney(player, paymentMethod, tonumber(rentalPrice))

    -- Set renter
    property.renter = identifier
    property.renter_name = SV.GetCharacterName(player)

    -- Set renter permissions
    property.permissions[identifier] = {
        _name = property.renter_name
    }

    -- Apply default permissions for renter
    for _, permission in ipairs(Config.DefaultPermissionsForRenter) do
        property.permissions[identifier][permission] = true
    end

    -- Update rental data
    property.sale.active = false
    property.rental.active = false
    property.rental.startTime = os.time()
    property.rental.terminateAtPeriod = nil
    property.rental.cycle = rentalCycle

    -- Notify player
    local notificationKey = rentalCycle == "weekly" and "notify.property:rented_weekly" or
        "notify.property:rented_monthly"
    library.Notification(playerId, TRANSLATE(notificationKey, rentalPrice), 5000, "success")

    -- Reset bills
    property.unpaidBills = 0
    property.unpaidRentBills = 0
    property.bills = library.GetOrCreateBills(propertyId, true)

    -- Build update query
    local sqlQuery =
    "UPDATE houses SET renter = @renter, renter_name = @renter_name, sale = @sale, rental = @rental, permissions = @permissions"

    -- Auto-give key if enabled
    if Config.UseKeysOnItem and Config.AutomaticGiveKeyForProperty then
        sqlQuery = sqlQuery .. ", `keys` = @keys"

        local keySerial = library.GenerateKeySerialNumber(propertyId)
        property.keys = json.decode(property.keys)
        table.insert(property.keys, keySerial)
        property.keys = json.encode(property.keys)

        SV.AddItem(playerId, player, "house_key", 1, {
            propertyId = propertyId,
            keySerialNumber = keySerial
        })
    end

    if updateTheme then
        sqlQuery = sqlQuery .. ", metadata = @metadata"
    end

    sqlQuery = sqlQuery .. " WHERE id = @id"

    -- Update database
    MySQL.update.await(sqlQuery, {
        ["@renter"] = property.renter,
        ["@renter_name"] = property.renter_name,
        ["@keys"] = property.keys,
        ["@permissions"] = json.encode(property.permissions),
        ["@metadata"] = json.encode(property.metadata),
        ["@sale"] = json.encode(property.sale),
        ["@rental"] = json.encode(property.rental),
        ["@id"] = tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "newRenter", propertyId, {
        renter = property.renter,
        renter_name = property.renter_name,
        keys = property.keys,
        permissions = property.permissions,
        sale = property.sale,
        rental = property.rental,
        bills = property.bills,
        iplTheme = updateTheme and extraData.selectedTheme or nil
    })

    -- Send webhook
    SV.Webhook("RentedProperty",
        WebhookText["TITLE.RentedProperty"],
        string.format(WebhookText["DESCRIPTION.RentedProperty"], property.renter_name, playerId, propertyId,
            property.rental.price),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Enter House (Moved to top of file)
-- ============================================
-- The enterHouse event is now registered at the top of the file
-- to ensure it's available when the resource starts

-- ============================================
-- EVENT: Exit House
-- ============================================
RegisterNetEvent("vms_housing:sv:exitHouse")
AddEventHandler("vms_housing:sv:exitHouse", function(propertyId, isUnderground, isEmergency, skipTeleport)
    local playerId = source
    local playerPed = GetPlayerPed(playerId)
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local property = GetProperty(propertyId)
    if not property then
        return
    end

    -- Handle building type properties
    if property.object_id and not skipTeleport then
        local objectProperty = GetProperty(property.object_id)
        if not objectProperty then
            return
        end

        if objectProperty.type == "building" then
            property = objectProperty
        end
    end

    -- Clear last property in database based on framework
    if Config.Core == "ESX" then
        MySQL.query("UPDATE `users` SET `last_property` = NULL WHERE `identifier` = ?", {
            SV.GetIdentifier(player)
        })
    else
        MySQL.query("UPDATE `players` SET `last_property` = NULL WHERE `citizenid` = ?", {
            SV.GetIdentifier(player)
        })
    end

    -- Clear player state
    Player(playerId).state.currentProperty = nil

    -- Teleport player outside
    if not skipTeleport then
        if isEmergency then
            -- Emergency exit (if configured)
            local exitCoords = property.metadata.emergencyOutside or { x = 0.0, y = 0.0, z = 0.0, w = 0.0 }
            SetEntityCoords(playerPed, vector3(exitCoords.x, exitCoords.y, exitCoords.z))
            SetEntityHeading(playerPed, exitCoords.w)
        else
            if isUnderground then
                -- Underground exit (5 units below normal exit)
                SetEntityCoords(playerPed, vector3(
                    property.metadata.exit.x,
                    property.metadata.exit.y,
                    property.metadata.exit.z - 5.0
                ))
            else
                -- Normal exit
                SetEntityCoords(playerPed, vector3(
                    property.metadata.exit.x,
                    property.metadata.exit.y,
                    property.metadata.exit.z
                ))
            end
            SetEntityHeading(playerPed, property.metadata.exit.w)
        end
    end

    -- Return to normal routing bucket
    RemovePlayerFromShellInstance(playerId)

    -- Remove player from inside list
    for i = 1, #Properties[propertyId].playersInside do
        if Properties[propertyId].playersInside[i] == playerId then
            table.remove(Properties[propertyId].playersInside, i)
            break
        end
    end
end)

-- ============================================
-- EVENT: Enter Preview House
-- ============================================
RegisterNetEvent("vms_housing:sv:enterPreviewHouse")
AddEventHandler("vms_housing:sv:enterPreviewHouse", function(propertyId)
    local playerId = source
    local playerPed = GetPlayerPed(playerId)
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local property = GetProperty(propertyId)
    if not property then
        return
    end

    -- Set routing bucket for preview
    local property = GetProperty(propertyId)
    local isShell = property and (property.type == "shell" or (property.metadata and property.metadata.shell))
    AssignPlayerToShellInstance(playerId, propertyId, isShell)
end)

-- ============================================
-- EVENT: Exit Preview House
-- ============================================
RegisterNetEvent("vms_housing:sv:exitPreviewHouse")
AddEventHandler("vms_housing:sv:exitPreviewHouse", function(propertyId)
    local playerId = source
    local playerPed = GetPlayerPed(playerId)
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local property = GetProperty(propertyId)
    if not property then
        return
    end

    -- Return to normal routing bucket
    RemovePlayerFromShellInstance(playerId)
end)

-- ============================================
-- EVENT: Enter Camera Mode (Different Environment)
-- ============================================
RegisterNetEvent("vms_housing:sv:enterCameraModeDifferentEnvironment")
AddEventHandler("vms_housing:sv:enterCameraModeDifferentEnvironment", function(propertyId, environment)
    local playerId = source
    local playerPed = GetPlayerPed(playerId)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    if environment == "inside" then
        -- Store current coordinates for later restoration
        local CameraCoordinates = {}
        CameraCoordinates[playerId] = GetEntityCoords(playerPed)

        -- Teleport inside based on property type
        if property.type == "shell" then
            local shellConfig = AvailableShells[property.metadata.shell]
            SetEntityCoords(playerPed, vector3(
                shellConfig.doors.x,
                shellConfig.doors.y,
                shellConfig.doors.z - 5.0
            ))
        elseif property.type == "ipl" then
            local iplConfig = AvailableIPLS[property.metadata.ipl]
            SetEntityCoords(playerPed, vector3(
                iplConfig.doors.x,
                iplConfig.doors.y,
                iplConfig.doors.z - 5.0
            ))
        end

        -- Set routing bucket based on property type
        local isShell = property.type == "shell"
        AssignPlayerToShellInstance(playerId, propertyId, isShell)
    else
        -- Teleport outside
        SetEntityCoords(playerPed, vector3(
            property.metadata.exit.x,
            property.metadata.exit.y,
            property.metadata.exit.z - 5.0
        ))

        -- Return to normal routing bucket
        RemovePlayerFromShellInstance(playerId)
    end
end)

-- ============================================
-- EVENT: Exit Camera Mode
-- ============================================
RegisterNetEvent("vms_housing:sv:exitCameraMode")
AddEventHandler("vms_housing:sv:exitCameraMode", function(propertyId, environment)
    local playerId = source
    local playerPed = GetPlayerPed(playerId)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    if environment == "outside" then
        -- Return to inside position
        if property.type == "shell" then
            local shellConfig = AvailableShells[property.metadata.shell]
            SetEntityCoords(playerPed, vector3(shellConfig.doors.x, shellConfig.doors.y, shellConfig.doors.z))
        elseif property.type == "ipl" then
            local iplConfig = AvailableIPLS[property.metadata.ipl]
            SetEntityCoords(playerPed, vector3(iplConfig.doors.x, iplConfig.doors.y, iplConfig.doors.z))
        end

        -- Set routing bucket based on property type
        local isShell = property.type == "shell"
        AssignPlayerToShellInstance(playerId, propertyId, isShell)
    else
        -- Restore original coordinates or exit position
        local CameraCoordinates = {}
        if CameraCoordinates[playerId] and CameraCoordinates[playerId].x then
            SetEntityCoords(playerPed, vector3(
                CameraCoordinates[playerId].x,
                CameraCoordinates[playerId].y,
                CameraCoordinates[playerId].z
            ))
        else
            SetEntityCoords(playerPed, vector3(
                property.metadata.exit.x,
                property.metadata.exit.y,
                property.metadata.exit.z
            ))
        end

        -- Return to normal routing bucket
        RemovePlayerFromShellInstance(playerId)
    end
end)

-- ============================================
-- EVENT: Auto Sell Property
-- ============================================
RegisterNetEvent("vms_housing:sv:autoSellProperty")
AddEventHandler("vms_housing:sv:autoSellProperty", function(propertyId)
    local playerId = source
    local player = SV.GetPlayer(playerId)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "automaticSell") then
        return library.Notification(playerId, TRANSLATE("notify.not_allowed"), "error", 5500)
    end

    -- Check if property has renter
    if property.renter then
        return library.Notification(playerId, TRANSLATE("notify.property:cannot_sell_with_renter"), "error", 5000)
    end

    -- Calculate sell price (percentage of default price)
    local sellPrice = nil
    if property.sale.defaultPrice then
        sellPrice = property.sale.defaultPrice * (Config.AutomaticSell / 100)
        if sellPrice < 1 then
            sellPrice = nil
        end
    end

    -- Give money to player if price is valid
    if sellPrice and sellPrice >= 1 then
        SV.AddMoney(player, "bank", sellPrice)
        library.Notification(playerId, TRANSLATE("notify.property:sold_property", sellPrice), 5500, "success")
    else
        library.Notification(playerId, TRANSLATE("notify.property:sold_property", 0), 5500, "success")
    end

    -- Reset property data
    property.owner = nil
    property.owner_name = nil
    property.keys = json.encode({})
    property.sale.active = property.sale.defaultActive
    property.sale.price = property.sale.defaultPrice or 0
    property.rental.active = property.rental.defaultActive
    property.rental.price = property.rental.defaultPrice or 0
    property.metadata.locked = false
    property.metadata.lightState = false
    property.metadata.upgrades = {}
    property.permissions = {}
    property.last_enter = nil
    property.furniture = {}

    -- Update database
    MySQL.query(
        "UPDATE `houses` SET `owner` = NULL, `owner_name` = NULL, `keys` = ?, `permissions` = ?, `metadata` = ?, `sale` = ?, `rental` = ?, last_enter = NULL WHERE `id` = ?",
        {
            property.keys,
            json.encode(property.permissions),
            json.encode(property.metadata),
            json.encode(property.sale),
            json.encode(property.rental),
            tonumber(propertyId)
        }
    )

    -- Delete furniture
    MySQL.query("DELETE FROM houses_furniture WHERE `house_id` = ?", { tonumber(propertyId) })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "autoSellProperty", propertyId, {
        keys = property.keys,
        metadata = property.metadata,
        sale = property.sale,
        rental = property.rental
    }, playerId)
end)

-- ============================================
-- EVENT: Purchase Property
-- ============================================
RegisterNetEvent("vms_housing:sv:purchaseProperty")
AddEventHandler("vms_housing:sv:purchaseProperty", function(propertyId, paymentMethod, extraData)
    local playerId = source
    local updateMetadata = false
    local updateTheme = false

    local player = SV.GetPlayer(playerId)
    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Handle apartment selection
    if extraData and extraData.apartmentId then
        if tostring(propertyId) ~= tostring(extraData.apartmentId) then
            local objectId = property.id
            propertyId = extraData.apartmentId
            property = GetProperty(extraData.apartmentId)

            if not property then
                return
            end

            if property.object_id and property.object_id ~= objectId then
                return
            end
        end
    end

    -- Check if property is available
    if property.owner or property.renter then
        return
    end

    -- Validate sale is active
    if not (property.metadata and property.sale and property.sale.active and property.sale.price) then
        return
    end

    -- Check max properties limit
    if Config.MaxPropertiesPerPlayer and Config.MaxPropertiesPerPlayer >= 0 then
        if Config.MaxPropertiesPerPlayer ~= -1 then
            local playerProperties = GetPlayerProperties(identifier)
            if #playerProperties >= Config.MaxPropertiesPerPlayer then
                return library.Notification(playerId, TRANSLATE("notify.reached_properties_limit"), "error", 5000)
            end
        end
    end

    -- Check player money
    local playerMoney = SV.GetMoney(player, paymentMethod)

    if not playerMoney or not tonumber(playerMoney) then
        library.Notification(playerId, "Invalid payment method or amount", "error", 5000)
        return
    end

    if tonumber(playerMoney) < tonumber(property.sale.price) then
        return library.Notification(playerId, TRANSLATE("notify.not_enough_money"), "error", 5000)
    end

    -- Handle IPL theme selection
    if property.type == "ipl" and extraData then
        if property.metadata.ipl and extraData.selectedTheme then
            local iplConfig = AvailableIPLS[property.metadata.ipl]
            if iplConfig and iplConfig.settings and iplConfig.settings.Themes and iplConfig.settings.Themes[extraData.selectedTheme] then
                property.metadata.iplTheme = extraData.selectedTheme
                updateTheme = true
                updateMetadata = true
            end
        end
    end

    -- Update cadastral tax period if enabled
    if Config.CityHallTaxes and Config.CityHallTaxes.PropertyCadastralTax and Config.CityHallTaxes.PropertyCadastralTax.Enabled then
        property.metadata.lastCadastralPeriod = os.date("%m:%Y", os.time())
        updateMetadata = true
    end

    -- Update property ownership
    property.sale.active = false
    property.rental.active = false
    property.bills = library.GetOrCreateBills(propertyId)
    property.unpaidBills = 0

    -- Add property purchase tax if enabled
    if Config.CityHallTaxes and Config.CityHallTaxes.PropertyPurchase and Config.CityHallTaxes.PropertyPurchase.Enabled then
        SV.AddTax(identifier, SV.GetCharacterName(player), property.name, property.address, "property_purchase_tax",
            tonumber(property.sale.price))
    end

    -- Remove money from player
    SV.RemoveMoney(player, paymentMethod, tonumber(property.sale.price))

    -- Notify player
    library.Notification(playerId, TRANSLATE("notify.property:purchased", property.sale.price), 5000, "success")

    -- Set new owner
    property.owner = identifier
    property.owner_name = SV.GetCharacterName(player)

    -- Unlock the property for the new owner
    if property.metadata then
        property.metadata.locked = false
    end

    -- Build update query
    local sqlQuery = "UPDATE houses SET owner = @owner, owner_name = @owner_name, sale = @sale, rental = @rental"

    -- Auto-give key if enabled
    if Config.UseKeysOnItem and Config.AutomaticGiveKeyForProperty then
        sqlQuery = sqlQuery .. ", `keys` = @keys"

        local keySerial = library.GenerateKeySerialNumber(propertyId)
        property.keys = json.decode(property.keys)
        table.insert(property.keys, keySerial)
        property.keys = json.encode(property.keys)

        SV.AddItem(playerId, player, "house_key", 1, {
            propertyId = propertyId,
            keySerialNumber = keySerial
        })
    end

    if updateMetadata then
        sqlQuery = sqlQuery .. ", metadata = @metadata"
    end

    sqlQuery = sqlQuery .. " WHERE id = @id"

    -- Update database
    MySQL.update.await(sqlQuery, {
        ["@owner"] = property.owner,
        ["@owner_name"] = property.owner_name,
        ["@keys"] = property.keys,
        ["@metadata"] = json.encode(property.metadata),
        ["@sale"] = json.encode(property.sale),
        ["@rental"] = json.encode(property.rental),
        ["@id"] = tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "newOwner", propertyId, {
        owner = property.owner,
        owner_name = property.owner_name,
        keys = property.keys,
        sale = property.sale,
        rental = property.rental,
        bills = property.bills,
        iplTheme = updateTheme and extraData.selectedTheme or nil
    })

    -- Send webhook
    SV.Webhook("PurchasedProperty",
        WebhookText["TITLE.PurchasedProperty"],
        string.format(WebhookText["DESCRIPTION.PurchasedProperty"], property.owner_name, playerId, propertyId,
            property.sale.price),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Rent Property
-- ============================================
RegisterNetEvent("vms_housing:sv:rentProperty")
AddEventHandler("vms_housing:sv:rentProperty", function(propertyId, paymentMethod, rentalCycle, extraData)
    local playerId = source
    local updateTheme = false

    -- Validate rental cycle
    local cycleConfig = Config.RentalCycles[rentalCycle]
    if not cycleConfig then
        return
    end

    local player = SV.GetPlayer(playerId)
    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Handle apartment selection
    if extraData and extraData.apartmentId then
        if tostring(propertyId) ~= tostring(extraData.apartmentId) then
            local objectId = property.id
            propertyId = extraData.apartmentId
            property = GetProperty(extraData.apartmentId)

            if not property then
                return
            end

            if property.object_id and property.object_id ~= objectId then
                return
            end
        end
    end

    -- Check if property already has a renter
    if property.renter then
        return
    end

    -- Validate rental is active
    if not (property.metadata and property.rental and property.rental.active and property.rental.price) then
        return
    end

    -- Check max properties limit
    if Config.MaxPropertiesPerPlayer and Config.MaxPropertiesPerPlayer >= 0 then
        if Config.MaxPropertiesPerPlayer ~= -1 then
            local playerProperties = GetPlayerProperties(identifier)
            if #playerProperties >= Config.MaxPropertiesPerPlayer then
                return library.Notification(playerId, TRANSLATE("notify.reached_properties_limit"), "error", 5000)
            end
        end
    end

    -- Calculate rental price based on cycle
    local rentalPrice
    if rentalCycle == "weekly" then
        -- Convert monthly price to weekly: (price * 12 months) / 52.17857 weeks
        rentalPrice = math.floor(tonumber(property.rental.price) * 12 / 52.17857142857143)
    else
        rentalPrice = tonumber(property.rental.price)
    end

    -- Check player money
    local playerMoney = SV.GetMoney(player, paymentMethod)
    if not playerMoney or not tonumber(playerMoney) then
        return
    end

    if tonumber(playerMoney) < tonumber(rentalPrice) then
        return library.Notification(playerId, TRANSLATE("notify.not_enough_money"), "error", 5000)
    end

    -- Handle IPL theme selection
    if property.type == "ipl" and extraData and extraData.selectedTheme then
        if property.metadata.ipl and extraData.selectedTheme then
            local iplConfig = AvailableIPLS[property.metadata.ipl]
            if iplConfig and iplConfig.settings and iplConfig.settings.Themes and iplConfig.settings.Themes[extraData.selectedTheme] then
                property.metadata.iplTheme = extraData.selectedTheme
                updateTheme = true
            end
        end
    end

    -- Remove money from player
    SV.RemoveMoney(player, paymentMethod, tonumber(rentalPrice))

    -- Set renter
    property.renter = identifier
    property.renter_name = SV.GetCharacterName(player)

    -- Set renter permissions
    property.permissions[identifier] = {
        _name = property.renter_name
    }

    -- Apply default permissions for renter
    for _, permission in ipairs(Config.DefaultPermissionsForRenter) do
        property.permissions[identifier][permission] = true
    end

    -- Update rental data
    property.sale.active = false
    property.rental.active = false
    property.rental.startTime = os.time()
    property.rental.terminateAtPeriod = nil
    property.rental.cycle = rentalCycle

    -- Notify player
    local notificationKey = rentalCycle == "weekly" and "notify.property:rented_weekly" or
        "notify.property:rented_monthly"
    library.Notification(playerId, TRANSLATE(notificationKey, rentalPrice), 5000, "success")

    -- Reset bills
    property.unpaidBills = 0
    property.unpaidRentBills = 0
    property.bills = library.GetOrCreateBills(propertyId, true)

    -- Build update query
    local sqlQuery =
    "UPDATE houses SET renter = @renter, renter_name = @renter_name, sale = @sale, rental = @rental, permissions = @permissions"

    -- Auto-give key if enabled
    if Config.UseKeysOnItem and Config.AutomaticGiveKeyForProperty then
        sqlQuery = sqlQuery .. ", `keys` = @keys"

        local keySerial = library.GenerateKeySerialNumber(propertyId)
        property.keys = json.decode(property.keys)
        table.insert(property.keys, keySerial)
        property.keys = json.encode(property.keys)

        SV.AddItem(playerId, player, "house_key", 1, {
            propertyId = propertyId,
            keySerialNumber = keySerial
        })
    end

    if updateTheme then
        sqlQuery = sqlQuery .. ", metadata = @metadata"
    end

    sqlQuery = sqlQuery .. " WHERE id = @id"

    -- Update database
    MySQL.update.await(sqlQuery, {
        ["@renter"] = property.renter,
        ["@renter_name"] = property.renter_name,
        ["@keys"] = property.keys,
        ["@permissions"] = json.encode(property.permissions),
        ["@metadata"] = json.encode(property.metadata),
        ["@sale"] = json.encode(property.sale),
        ["@rental"] = json.encode(property.rental),
        ["@id"] = tonumber(propertyId)
    })

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "newRenter", propertyId, {
        renter = property.renter,
        renter_name = property.renter_name,
        keys = property.keys,
        permissions = property.permissions,
        sale = property.sale,
        rental = property.rental,
        bills = property.bills,
        iplTheme = updateTheme and extraData.selectedTheme or nil
    })

    -- Send webhook
    SV.Webhook("RentedProperty",
        WebhookText["TITLE.RentedProperty"],
        string.format(WebhookText["DESCRIPTION.RentedProperty"], property.renter_name, playerId, propertyId,
            property.rental.price),
        0,
        identifier
    )
end)

-- ============================================
-- EVENT: Remove Permission
-- ============================================
RegisterNetEvent("vms_housing:sv:removePermission")
AddEventHandler("vms_housing:sv:removePermission", function(houseId, targetIdentifier)
    local source = source
    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(houseId)

    if not property then
        return
    end

    targetIdentifier = tostring(targetIdentifier)

    -- Check if player is owner or renter
    local isOwner = property.owner and property.owner == identifier
    local isRenter = property.renter and property.renter == identifier

    if not isOwner and not isRenter then
        return library.Notification(
            source,
            TRANSLATE("notify.not_allowed"),
            5500,
            "error"
        )
    end

    -- Cannot remove owner
    if property.owner == targetIdentifier then
        return library.Notification(
            source,
            TRANSLATE("notify.permissions:cannot_remove_owner"),
            5000,
            "error"
        )
    end

    -- Cannot remove self
    if identifier == targetIdentifier then
        return library.Notification(
            source,
            TRANSLATE("notify.permissions:cannot_remove_self"),
            5000,
            "error"
        )
    end

    -- Check if target has permissions
    if not property.permissions[targetIdentifier] then
        return library.Notification(
            source,
            TRANSLATE("notify.permissions:error"),
            5000,
            "error"
        )
    end

    -- If requester is renter, check they can't remove sensitive permissions
    if not isOwner then
        local targetPerms = property.permissions[targetIdentifier]
        if targetPerms.marketplaceManage or targetPerms.sell or targetPerms.automaticSell or
            targetPerms.rent or targetPerms.rentersManage then
            return library.Notification(
                source,
                TRANSLATE("notify.not_allowed"),
                5500,
                "error"
            )
        end
    end

    -- Send webhook notification
    SV.Webhook(
        "RemovedPermissions",
        WebhookText["TITLE.RemovedPermissions"],
        WebhookText["DESCRIPTION.RemovedPermissions"]:format(
            SV.GetCharacterName(player),
            identifier,
            property.permissions[targetIdentifier]._name,
            targetIdentifier,
            houseId
        ),
        0,
        identifier
    )

    -- Remove permissions
    property.permissions[targetIdentifier] = nil

    -- Update database
    MySQL.update.await(
        "UPDATE houses SET permissions = @permissions WHERE id = @id",
        {
            ["@permissions"] = json.encode(property.permissions),
            ["@id"] = tonumber(houseId)
        }
    )

    -- Trigger client update
    TriggerClientEvent(
        "vms_housing:cl:updateProperty",
        -1,
        "updatedPermissions",
        houseId,
        { permissions = property.permissions },
        source
    )
end)

-- ============================================
-- Event: Update Permission
-- ============================================
RegisterNetEvent("vms_housing:sv:updatePermission")
AddEventHandler("vms_housing:sv:updatePermission", function(houseId, targetIdentifier, permissions)
    local source = source
    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(houseId)

    if not property then
        return
    end

    targetIdentifier = tostring(targetIdentifier)

    -- Check if player is owner or renter
    local isOwner = property.owner and property.owner == identifier
    local isRenter = property.renter and property.renter == identifier

    if not isOwner and not isRenter then
        return library.Notification(
            source,
            TRANSLATE("notify.not_allowed"),
            5500,
            "error"
        )
    end

    -- Cannot modify owner
    if property.owner == targetIdentifier then
        return
    end

    -- Cannot modify self
    if identifier == targetIdentifier then
        return
    end

    -- Check if target has permissions
    if not property.permissions[targetIdentifier] then
        return
    end

    -- Update permissions based on requester's role
    -- Renters and owners can manage these basic permissions
    if isOwner or (property.permissions[identifier] and property.permissions[identifier].garage) then
        property.permissions[targetIdentifier].garage = permissions.garage and true or nil
    end

    if isOwner or (property.permissions[identifier] and property.permissions[identifier].furniture) then
        property.permissions[targetIdentifier].furniture = permissions.furniture and true or nil
    end

    if isOwner or (property.permissions[identifier] and property.permissions[identifier].billPayments) then
        property.permissions[targetIdentifier].billPayments = permissions.billPayments and true or nil
    end

    if isOwner or (property.permissions[identifier] and property.permissions[identifier].keysManage) then
        property.permissions[targetIdentifier].keysManage = permissions.keysManage and true or nil
    end

    if isOwner or (property.permissions[identifier] and property.permissions[identifier].upgradesManage) then
        property.permissions[targetIdentifier].upgradesManage = permissions.upgradesManage and true or nil
    end

    -- Only owners can manage these sensitive permissions
    if isOwner then
        property.permissions[targetIdentifier].marketplaceManage = permissions.marketplaceManage and true or nil
        property.permissions[targetIdentifier].sell = permissions.sell and true or nil
        property.permissions[targetIdentifier].automaticSell = permissions.automaticSell and true or nil
        property.permissions[targetIdentifier].rent = permissions.rent and true or nil
        property.permissions[targetIdentifier].rentersManage = permissions.rentersManage and true or nil
    end

    -- Build permission status for webhook (✅ or ❌)
    local perms = property.permissions[targetIdentifier]
    local garageIcon = perms.garage and "✅" or "❌"
    local furnitureIcon = perms.furniture and "✅" or "❌"
    local billsIcon = perms.billPayments and "✅" or "❌"
    local keysIcon = perms.keysManage and "✅" or "❌"
    local upgradesIcon = perms.upgradesManage and "✅" or "❌"
    local marketplaceIcon = perms.marketplaceManage and "✅" or "❌"
    local sellIcon = perms.sell and "✅" or "❌"
    local autoSellIcon = perms.automaticSell and "✅" or "❌"
    local rentIcon = perms.rent and "✅" or "❌"
    local rentersIcon = perms.rentersManage and "✅" or "❌"

    -- Send webhook notification
    SV.Webhook(
        "UpdatedPermissions",
        WebhookText["TITLE.UpdatedPermissions"],
        WebhookText["DESCRIPTION.UpdatedPermissions"]:format(
            SV.GetCharacterName(player),
            identifier,
            perms._name,
            targetIdentifier,
            houseId,
            garageIcon,
            furnitureIcon,
            billsIcon,
            keysIcon,
            upgradesIcon,
            marketplaceIcon,
            sellIcon,
            autoSellIcon,
            rentIcon,
            rentersIcon
        ),
        0,
        identifier
    )

    -- Update database
    MySQL.update.await(
        "UPDATE houses SET permissions = @permissions WHERE id = @id",
        {
            ["@permissions"] = json.encode(property.permissions),
            ["@id"] = tonumber(houseId)
        }
    )

    -- Trigger client update
    TriggerClientEvent(
        "vms_housing:cl:updateProperty",
        -1,
        "updatedPermissions",
        houseId,
        { permissions = property.permissions },
        source
    )
end)

-- ============================================
-- Event: Add Permission
-- ============================================
RegisterNetEvent("vms_housing:sv:addPermission")
AddEventHandler("vms_housing:sv:addPermission", function(houseId, targetPlayerId)
    local source = source
    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)

    -- Get target player
    local targetPlayer = SV.GetPlayer(tonumber(targetPlayerId))

    if not targetPlayer then
        return
    end

    local targetIdentifier = SV.GetIdentifier(targetPlayer)
    local property = GetProperty(houseId)

    if not property then
        return
    end

    -- Check if player is owner or renter
    local isOwner = property.owner and property.owner == identifier
    local isRenter = property.renter and property.renter == identifier

    if not isOwner and not isRenter then
        return library.Notification(
            source,
            TRANSLATE("notify.not_allowed"),
            5500,
            "error"
        )
    end

    -- Cannot add owner
    if property.owner == targetIdentifier then
        return
    end

    -- Cannot add self
    if identifier == targetIdentifier then
        return
    end

    -- Check if target already has permissions
    if property.permissions[targetIdentifier] then
        return
    end

    -- Count existing permissions
    local permissionCount = 0
    for _ in pairs(property.permissions) do
        permissionCount = permissionCount + 1
    end

    -- Check permissions limit
    if property.metadata.permissionsLimit then
        if permissionCount >= tonumber(property.metadata.permissionsLimit) then
            return library.Notification(
                source,
                TRANSLATE("notify.property:reached_permissions_limit"),
                5000,
                "error"
            )
        end
    else
        if permissionCount >= Config.PermissionsLimit then
            return library.Notification(
                source,
                TRANSLATE("notify.property:reached_permissions_limit"),
                5000,
                "error"
            )
        end
    end

    -- Add new permission entry
    property.permissions[targetIdentifier] = {
        _name = SV.GetCharacterName(targetPlayer)
    }

    -- Send webhook notification
    SV.Webhook(
        "AddedPermissions",
        WebhookText["TITLE.AddedPermissions"],
        WebhookText["DESCRIPTION.AddedPermissions"]:format(
            SV.GetCharacterName(player),
            identifier,
            property.permissions[targetIdentifier]._name,
            targetIdentifier,
            houseId
        ),
        0,
        identifier
    )

    -- Update database
    MySQL.update.await(
        "UPDATE houses SET permissions = @permissions WHERE id = @id",
        {
            ["@permissions"] = json.encode(property.permissions),
            ["@id"] = tonumber(houseId)
        }
    )

    -- Trigger client update
    TriggerClientEvent(
        "vms_housing:cl:updateProperty",
        -1,
        "updatedPermissions",
        houseId,
        { permissions = property.permissions },
        source
    )
end)

-- ============================================
-- Event: Move Out (Renter)
-- ============================================
RegisterNetEvent("vms_housing:sv:moveOut")
AddEventHandler("vms_housing:sv:moveOut", function(houseId)
    local source = source
    local property = GetProperty(houseId)

    if not property then
        return
    end

    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)

    -- Check if player is the renter
    local isRenter = property.renter and property.renter == identifier

    if not isRenter then
        return
    end

    local sqlQuery = ""

    -- Handle property with owner (managed rental)
    if property.owner then
        sqlQuery = [[
            UPDATE `houses`
                SET
                    `renter` = NULL,
                    `renter_name` = NULL,
                    `keys` = @keys,
                    `permissions` = @permissions,
                    `metadata` = @metadata,
                    `rental` = @rental
            WHERE id = @id
        ]]

        -- Remove keys if configured
        if Config.RemoveKeysOnRentEnd then
            property.keys = json.encode({})
        end

        property.unpaidRentBills = nil

        -- Delete unpaid rent bills from database
        MySQL.prepare(
            "DELETE FROM houses_bills WHERE `house_id` = ? AND `type` = ? AND `paid` = 0",
            { tonumber(houseId), "rent" }
        )

        -- Remove unpaid rent bills from property bills array
        for i = #property.bills, 1, -1 do
            local bill = property.bills[i]
            if bill.type == "rent" and (bill.paid == 0 or bill.paid == false) then
                table.remove(property.bills, i)
            end
        end

        -- Remove renter from permissions
        property.permissions[property.renter] = nil
    else
        -- Handle property without owner (autonomous rental)
        sqlQuery = [[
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

        -- Clear all keys
        property.keys = json.encode({})

        -- Restore marketplace listings to default state
        property.sale.active = property.sale.defaultActive
        property.rental.active = property.rental.defaultActive
        property.metadata.contact_number = nil

        -- Remove furniture if configured
        if Config.RemoveFurnitureOnRentEnd then
            property.furniture = {}
            MySQL.prepare(
                "DELETE FROM houses_furniture WHERE house_id = ?",
                { tonumber(houseId) }
            )
        end

        -- Clear all bills
        property.bills = {}
        property.unpaidBills = 0
        property.unpaidRentBills = nil

        MySQL.prepare(
            "DELETE FROM houses_bills WHERE house_id = ?",
            { tonumber(houseId) }
        )

        -- Clear all permissions
        property.permissions = {}
    end

    -- Clear renter information
    property.renter = nil
    property.renter_name = nil
    property.rental.startTime = nil
    property.rental.terminateAtPeriod = nil
    property.metadata.locked = true
    property.metadata.lightState = false
    property.metadata.lightStartTime = nil

    -- Update database
    MySQL.Async.execute(
        sqlQuery,
        {
            ["@keys"] = property.keys,
            ["@permissions"] = json.encode(property.permissions),
            ["@metadata"] = json.encode(property.metadata),
            ["@sale"] = json.encode(property.sale),
            ["@rental"] = json.encode(property.rental),
            ["@id"] = tonumber(houseId)
        }
    )

    library.Notification(
        source,
        TRANSLATE("notify.property:moved_out"),
        5000,
        "success"
    )

    -- Trigger client update
    TriggerClientEvent(
        "vms_housing:cl:updateProperty",
        -1,
        "movedOut",
        houseId,
        {
            keys = property.keys,
            permissions = property.permissions,
            metadata = property.metadata,
            sale = property.sale,
            rental = property.rental,
            bills = property.bills
        },
        source
    )
end)

-- ============================================
-- Event: Remove Owner (Admin Command)
-- ============================================
RegisterNetEvent("vms_housing:sv:removeOwner")
AddEventHandler("vms_housing:sv:removeOwner", function(houseId)
    local source = source
    local property = GetProperty(houseId)

    if not property then
        return
    end

    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)

    -- Property must have an owner to remove
    if not property.owner then
        return
    end

    local completelyRemoved = false
    local sqlQuery = "UPDATE `houses` SET `owner` = NULL, `owner_name` = NULL"

    -- If property has no renter, perform complete reset
    if not property.renter then
        completelyRemoved = true
        sqlQuery = sqlQuery ..
            ", `keys` = @keys, `permissions` = @permissions, `metadata` = @metadata, `sale` = @sale, `rental` = @rental, last_enter = NULL"

        -- Reset property to default state
        property.keys = json.encode({})
        property.permissions = {}
        property.metadata.locked = false
        property.metadata.lightState = false
        property.metadata.upgrades = {}

        -- Restore default sale settings
        property.sale.active = property.sale.defaultActive
        property.sale.price = property.sale.defaultPrice or 0

        -- Restore default rental settings
        property.rental.active = property.rental.defaultActive
        property.rental.price = property.rental.defaultPrice or 0

        property.last_enter = nil

        -- Remove all furniture
        property.furniture = {}
        MySQL.query(
            "DELETE FROM houses_furniture WHERE `house_id` = ?",
            { tonumber(houseId) }
        )
    end

    -- Clear owner information
    property.owner = nil
    property.owner_name = nil

    sqlQuery = sqlQuery .. " WHERE `id` = @id"

    -- Update database
    MySQL.query(
        sqlQuery,
        {
            ["@keys"] = property.keys,
            ["@permissions"] = json.encode(property.permissions),
            ["@metadata"] = json.encode(property.metadata),
            ["@sale"] = json.encode(property.sale),
            ["@rental"] = json.encode(property.rental),
            ["@id"] = tonumber(houseId)
        }
    )

    -- Trigger client update with appropriate data
    if completelyRemoved then
        TriggerClientEvent(
            "vms_housing:cl:updateProperty",
            -1,
            "forceRemovedOwner",
            houseId,
            {
                completelyRemoved = completelyRemoved,
                keys = property.keys,
                permissions = property.permissions,
                metadata = property.metadata,
                sale = property.sale,
                rental = property.rental
            },
            source
        )
    else
        TriggerClientEvent(
            "vms_housing:cl:updateProperty",
            -1,
            "forceRemovedOwner",
            houseId,
            { completelyRemoved = completelyRemoved },
            source
        )
    end
end)

-- ============================================
-- Event: Remove Renter (Admin Command)
-- ============================================
RegisterNetEvent("vms_housing:sv:removeRenter")
AddEventHandler("vms_housing:sv:removeRenter", function(houseId)
    local source = source
    local property = GetProperty(houseId)

    if not property then
        return
    end

    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)

    -- Property must have a renter to remove
    if not property.renter then
        return
    end

    local completelyRemoved = false
    local sqlQuery = "UPDATE `houses` SET `renter` = NULL, `renter_name` = NULL"

    -- If property has no owner, perform complete reset (autonomous rental)
    if not property.owner then
        completelyRemoved = true
        sqlQuery = sqlQuery ..
            ", `keys` = @keys, `permissions` = @permissions, `metadata` = @metadata, `sale` = @sale, `rental` = @rental, last_enter = NULL"

        -- Reset property to default state
        property.keys = json.encode({})
        property.permissions = {}
        property.metadata.locked = false
        property.metadata.lightState = false
        property.metadata.upgrades = {}

        -- Restore default sale settings
        property.sale.active = property.sale.defaultActive
        property.sale.price = property.sale.defaultPrice or 0

        -- Restore default rental settings
        property.rental.active = property.rental.defaultActive
        property.rental.price = property.rental.defaultPrice or 0

        property.last_enter = nil

        -- Remove all furniture
        property.furniture = {}
        MySQL.query(
            "DELETE FROM houses_furniture WHERE `house_id` = ?",
            { tonumber(houseId) }
        )
    else
        -- Property has owner - just remove renter permissions and keys
        if property.permissions[property.renter] then
            property.permissions[property.renter] = nil
        end

        -- Decode keys, remove renter's key, re-encode
        property.keys = json.decode(property.keys)
        if property.keys[identifier] then
            property.keys[identifier] = nil
        end
        property.keys = json.encode(property.keys)
    end

    -- Clear renter information
    property.renter = nil
    property.renter_name = nil

    sqlQuery = sqlQuery .. " WHERE `id` = @id"

    -- Update database
    MySQL.query(
        sqlQuery,
        {
            ["@keys"] = property.keys,
            ["@permissions"] = json.encode(property.permissions),
            ["@metadata"] = json.encode(property.metadata),
            ["@sale"] = json.encode(property.sale),
            ["@rental"] = json.encode(property.rental),
            ["@id"] = tonumber(houseId)
        }
    )

    -- Trigger client update with appropriate data
    if completelyRemoved then
        TriggerClientEvent(
            "vms_housing:cl:updateProperty",
            -1,
            "forceRemovedRenter",
            houseId,
            {
                completelyRemoved = completelyRemoved,
                keys = property.keys,
                permissions = property.permissions,
                metadata = property.metadata,
                sale = property.sale,
                rental = property.rental
            },
            source
        )
    else
        TriggerClientEvent(
            "vms_housing:cl:updateProperty",
            -1,
            "forceRemovedRenter",
            houseId,
            {
                completelyRemoved = completelyRemoved,
                keys = property.keys,
                permissions = property.permissions
            },
            source
        )
    end
end)

-- ============================================
-- EVENT: Pay Bill
-- ============================================
RegisterNetEvent("vms_housing:sv:payTheBill")
AddEventHandler("vms_housing:sv:payTheBill", function(propertyId, period, billType)
    local source = source
    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "billPayments") then
        library.Notification(source, TRANSLATE("notify.property:no_permission"), "error")
        return
    end

    -- Find the bill
    local billToPay = nil
    local billIndex = nil

    for i, bill in ipairs(property.bills or {}) do
        if bill.period == period and bill.type == billType and not bill.paid then
            billToPay = bill
            billIndex = i
            break
        end
    end

    if not billToPay then
        print("^1[payBill] Bill not found or already paid^7")
        library.Notification(source, "Bill not found or already paid", "error")
        return
    end

    -- Get bill amount (could be 'price' or 'total')
    local billAmount = billToPay.total or billToPay.price

    -- Validate bill amount
    if not billAmount or not tonumber(billAmount) then
        library.Notification(source, "Invalid bill amount", "error")
        return
    end

    billAmount = tonumber(billAmount)

    -- Check if player has enough money
    local playerMoney = SV.GetMoney(player, "bank")

    if not playerMoney or not tonumber(playerMoney) then
        library.Notification(source, "Could not retrieve bank balance", "error")
        return
    end

    if playerMoney < billAmount then
        library.Notification(source, TRANSLATE("notify.property:not_enough_money"), "error")
        return
    end

    -- Remove money from player
    SV.RemoveMoney(player, "bank", billAmount)

    -- Mark bill as paid in database
    MySQL.query(
        "UPDATE houses_bills SET `paid` = 1 WHERE `id` = ?",
        { billToPay.id }
    )

    -- Update bill in cache
    billToPay.paid = true
    property.bills[billIndex] = billToPay

    -- Update unpaid bill counters
    if billType == "rent" then
        property.unpaidRentBills = math.max(0, (property.unpaidRentBills or 0) - 1)
    else
        property.unpaidBills = math.max(0, (property.unpaidBills or 0) - 1)

        -- If all service bills are paid, restore electricity
        if property.unpaidBills == 0 and not property.metadata.lightState then
            property.metadata.lightState = true

            -- Update database
            MySQL.query(
                "UPDATE houses SET `metadata` = ? WHERE `id` = ?",
                { json.encode(property.metadata), tonumber(propertyId) }
            )

            -- Notify all players in property
            TriggerClientEvent("vms_housing:cl:updateProperty", -1, "toggleLight", propertyId, {
                lightState = true
            })
        end
    end

    -- Notify player
    library.Notification(source, string.format("Bill paid: $%s", billAmount), "success")

    -- Update client (pass source as 4th parameter so modal closes)
    TriggerClientEvent("vms_housing:cl:updateProperty", source, "paidBill", propertyId, {
        period = period,
        type = billType,
        unpaidBills = property.unpaidBills,
        unpaidRentBills = property.unpaidRentBills
    }, source)
end)

-- ============================================
-- TEST COMMAND: Generate Test Bill
-- ============================================
-- RegisterCommand("testbill", function(source, args, rawCommand)
--     local player = SV.GetPlayer(source)
--     if not player then
--         print("^1[testbill] Failed to get player object^7")
--         return
--     end

--     local identifier = SV.GetIdentifier(player)

--     -- Find a property owned by the player
--     local playerProperty = nil
--     local propertyId = nil

--     for id, property in pairs(Properties) do
--         if property.owner == identifier or property.renter == identifier then
--             playerProperty = property
--             propertyId = id
--             break
--         end
--     end

--     if not playerProperty then
--         print("^1[testbill] Player has no property^7")
--         library.Notification(source, "You don't own or rent any property", "error")
--         return
--     end

--     -- Generate a test bill with unique period (add seconds to make it unique)
--     local timestamp = os.time()
--     local testPeriod = "TEST_" .. timestamp     -- Unique test period
--     local billAmount = tonumber(args[1]) or 100 -- Default $100 or custom amount

--     local billDetails = {
--         electricityUsage = 50,
--         electricity = billAmount * 0.4,
--         waterUsage = 30,
--         water = billAmount * 0.3,
--         internet = billAmount * 0.3,
--         rateInfo = {
--             electricity = 0.15,
--             water = 0.10,
--             internet = 50
--         }
--     }

--     -- Insert test bill into database
--     local insertId = MySQL.insert.await([[
--         INSERT INTO houses_bills (house_id, period, type, total, paid, details)
--         VALUES (?, ?, ?, ?, ?, ?)
--     ]], {
--         tonumber(propertyId),
--         testPeriod,
--         "services",
--         billAmount,
--         0,
--         json.encode(billDetails)
--     })

--     if insertId then
--         -- Add bill to property cache
--         local newBill = {
--             id = insertId,
--             house_id = propertyId,
--             period = testPeriod,
--             type = "services",
--             total = billAmount,
--             paid = 0,
--             paid_at = nil,
--             details = json.encode(billDetails)
--         }

--         if not playerProperty.bills then
--             playerProperty.bills = {}
--         end

--         table.insert(playerProperty.bills, 1, newBill)
--         playerProperty.unpaidBills = (playerProperty.unpaidBills or 0) + 1

--         library.Notification(source,
--             string.format("Test bill created: $%s - Close and reopen property menu to see it", billAmount), "success")
--     else
--         library.Notification(source, "Failed to create test bill", "error")
--     end
-- end, false)

-- ============================================
-- EVENT: Add Property to Marketplace
-- ============================================
RegisterNetEvent("vms_housing:sv:addToMarketplace")
AddEventHandler("vms_housing:sv:addToMarketplace", function(propertyId, data)
    local source = source
    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "marketplaceManage") then
        library.Notification(source, TRANSLATE("notify.property:no_permission"), "error")
        return
    end

    -- Update property description if provided
    if data.description then
        property.description = data.description
    end

    -- Update contact number
    if data.contact_number then
        property.metadata.contact_number = data.contact_number
    end

    -- Update furnished status
    property.metadata.furnished = data.furnished or false

    -- Update sale information
    if data.sale then
        property.sale.active = true
        property.sale.price = tonumber(data.salePrice) or 0
    else
        property.sale.active = false
    end

    -- Update rental information
    if data.rental then
        property.rental.active = true
        property.rental.price = tonumber(data.rentalPrice) or 0
    else
        property.rental.active = false
    end

    -- Update database
    MySQL.query(
        "UPDATE houses SET `description` = ?, `metadata` = ?, `sale` = ?, `rental` = ? WHERE `id` = ?",
        {
            property.description,
            json.encode(property.metadata),
            json.encode(property.sale),
            json.encode(property.rental),
            tonumber(propertyId)
        }
    )

    -- Notify player
    library.Notification(source, TRANSLATE("notify.property:marketplace_offer_added"), "success")

    -- Update all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "marketplace", propertyId, {
        description = property.description,
        sale = property.sale,
        rental = property.rental,
        contact_number = property.metadata.contact_number,
        furnished = property.metadata.furnished
    })
end)

-- ============================================
-- EVENT: Remove Property from Marketplace
-- ============================================
RegisterNetEvent("vms_housing:sv:marketplaceRemove")
AddEventHandler("vms_housing:sv:marketplaceRemove", function(propertyId)
    local source = source
    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "marketplaceManage") then
        library.Notification(source, TRANSLATE("notify.property:no_permission"), "error")
        return
    end

    -- Deactivate marketplace listings
    property.sale.active = false
    property.rental.active = false

    -- Update database
    MySQL.query(
        "UPDATE houses SET `sale` = ?, `rental` = ? WHERE `id` = ?",
        {
            json.encode(property.sale),
            json.encode(property.rental),
            tonumber(propertyId)
        }
    )

    -- Notify player
    library.Notification(source, TRANSLATE("notify.property:marketplace_offer_removed"), "success")

    -- Update all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "marketplace", propertyId, {
        sale = property.sale,
        rental = property.rental
    })
end)

-- ============================================
-- EVENT: Save Marketplace Photo
-- ============================================
RegisterNetEvent("vms_housing:sv:saveMarketplacePhoto")
AddEventHandler("vms_housing:sv:saveMarketplacePhoto", function(propertyId, imageId, imageUrl)
    local source = source
    local player = SV.GetPlayer(source)

    if not player then
        return
    end

    local identifier = SV.GetIdentifier(player)
    local property = GetProperty(propertyId)

    if not property then
        return
    end

    -- Check permissions
    if not library.HasPermissions(propertyId, identifier, "marketplaceManage") then
        library.Notification(source, TRANSLATE("notify.property:no_permission"), "error")
        return
    end

    -- Initialize images table if it doesn't exist
    if not property.metadata.images then
        property.metadata.images = {}
    end

    -- Save or remove the image
    if imageUrl and imageUrl ~= "" then
        property.metadata.images[tostring(imageId)] = imageUrl
        library.Notification(source, "Marketplace photo saved successfully", "success")
    else
        property.metadata.images[tostring(imageId)] = nil
        library.Notification(source, "Marketplace photo removed successfully", "success")
    end

    -- Update database
    MySQL.query(
        "UPDATE houses SET `metadata` = ? WHERE `id` = ?",
        { json.encode(property.metadata), tonumber(propertyId) }
    )

    -- Update all clients
    TriggerClientEvent("vms_housing:cl:updateProperty", -1, "marketplaceImage", propertyId, {
        imageId = tostring(imageId),
        imageURL = imageUrl
    }, source)
end)
