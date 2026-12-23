-- ============================================================================
-- CREATE/UPDATE PROPERTY
-- ============================================================================
RegisterNetEvent("vms_housing:sv:createNewHouse", function(propertyType, propertyData, existingPropertyId)
    local source = source
    local player = SV.GetPlayer(source)
    local identifier = SV.GetIdentifier(player)

    -- Check creator permissions
    if not library.HasCreatorPermissions(player) then
        return
    end



    local newPropertyId = nil

    -- Handle motel room creation - set object_id to motel ID
    -- Only if propertyData.motel exists (meaning it's a room IN a motel)
    -- Keep the original property type (shell/ipl/mlo) for editing purposes
    if propertyData.motel then
        propertyData.building = propertyData.motel
    end

    -- Helper function to update building parking spaces
    local function updateBuildingParkingSpaces(propertyInfo)
        if not propertyInfo.object_id then return end

        local buildingData = Properties[tostring(propertyInfo.object_id)]
        if not buildingData or not buildingData.metadata.parkingSpaces then return end

        -- Remove old parking space assignments for this property
        if propertyData.parkingSpaces then
            for floorNum, spaces in pairs(buildingData.metadata.parkingSpaces) do
                if spaces then
                    for spaceKey, propertyIdValue in pairs(spaces) do
                        if tonumber(propertyIdValue) == tonumber(existingPropertyId) then
                            buildingData.metadata.parkingSpaces[tostring(floorNum)][tostring(spaceKey)] = nil
                        end
                    end
                end
            end

            -- Assign new parking spaces
            for floorNum, spaceList in pairs(propertyData.parkingSpaces) do
                if buildingData.metadata.parkingSpaces[tostring(floorNum)] then
                    for _, spaceNum in ipairs(spaceList) do
                        buildingData.metadata.parkingSpaces[tostring(floorNum)][tostring(spaceNum)] = tonumber(
                            newPropertyId)
                    end
                end
            end

            -- Register parking with garage system
            for floorNum, spaces in pairs(buildingData.metadata.parkingSpaces) do
                exports.vms_garagesv2:registerBuildingParking(
                    propertyData.building,
                    floorNum,
                    buildingData.name,
                    {
                        enterOnFoot = buildingData.metadata.exit,
                        enterWithVehicle = buildingData.metadata.parkingEnter
                    },
                    spaces
                )
                Citizen.Wait(100)
            end

            -- Update building metadata in database
            MySQL.update("UPDATE houses SET metadata = ? WHERE id = ?", {
                json.encode(buildingData.metadata),
                tonumber(propertyInfo.object_id)
            })

            TriggerClientEvent("vms_housing:cl:createdHouse", -1, tostring(propertyData.building), buildingData)
        end
    end

    -- ========================================================================
    -- CREATE NEW PROPERTY
    -- ========================================================================
    if not existingPropertyId then
        -- Parse metadata, sale, and rental data
        local metadata = json.decode(propertyData.metadata)
        local saleData = json.decode(propertyData.sale)
        local rentalData = json.decode(propertyData.rental)

        -- Set initial prices and active status from defaults
        saleData.price = saleData.defaultPrice
        saleData.active = saleData.defaultActive
        rentalData.price = rentalData.defaultPrice
        rentalData.active = rentalData.defaultActive

        -- Re-encode for database
        saleData = json.encode(saleData)
        rentalData = json.encode(rentalData)

        -- Initialize parking spaces for buildings with garage system
        if Config.Garages == "vms_garagesv2" and propertyType == "building" and propertyData.apartmentParking then
            metadata.parkingSpaces = {}
            for floor = 1, propertyData.parkingFloors do
                metadata.parkingSpaces[tostring(floor)] = {}
            end
        end

        -- Insert property into database
        local success, result = pcall(function()
            return MySQL.insert.await(
                "INSERT INTO `houses` (`type`, `object_id`, `name`, `region`, `address`, `metadata`, `sale`, `rental`, `description`, `creator`) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                {
                    propertyType,
                    propertyData.building or propertyData.motel,
                    propertyData.name,
                    propertyData.region,
                    propertyData.address,
                    json.encode(metadata),
                    saleData,
                    rentalData,
                    propertyData.description,
                    identifier
                }
            )
        end)

        if not success then
            return library.Notification(source, "Failed to create property. Check server console for details.", 5000,
                "error")
        end

        newPropertyId = result

        -- Register storage if configured
        if metadata.storage and metadata.storage.x then
            library.RegisterStorage({
                id = "house_storage-" .. newPropertyId,
                slots = tonumber(metadata.storage.slots),
                weight = tonumber(metadata.storage.weight)
            })
        end

        -- Create property cache entry
        Properties[tostring(newPropertyId)] = {
            id = newPropertyId,
            object_id = (propertyData.building and tonumber(propertyData.building)) or
                (propertyData.motel and tonumber(propertyData.motel)),
            type = propertyType,
            name = propertyData.name,
            region = propertyData.region,
            address = propertyData.address,
            furniture = {},
            bills = {},
            unpaidBills = 0,
            keys = json.encode({}),
            permissions = {},
            metadata = metadata,
            sale = json.decode(saleData),
            rental = json.decode(rentalData),
            description = propertyData.description,
            last_enter = 0,
            creator = identifier
        }

        -- Send webhook notification
        SV.Webhook(
            "CreatedProperty",
            WebhookText["TITLE.CreatedProperty"],
            WebhookText["DESCRIPTION.CreatedProperty"]:format(
                GetPlayerName(source),
                source,
                propertyType,
                newPropertyId,
                propertyData.name,
                propertyData.description,
                propertyData.region,
                propertyData.address,
                propertyData.building and "Building" or (propertyData.motel and "Motel" or ""),
                propertyData.building or propertyData.motel or "-",
                Properties[tostring(newPropertyId)].sale.active and
                ("✅ $" .. Properties[tostring(newPropertyId)].sale.price) or "❌ No",
                Properties[tostring(newPropertyId)].rental.active and
                ("✅ $" .. Properties[tostring(newPropertyId)].rental.price) or "❌ No"
            ),
            0,
            identifier
        )

        -- Register garage if configured
        if metadata.garage and RegisterGarage then
            RegisterGarage(tostring(newPropertyId), Properties[tostring(newPropertyId)], true)
        end

        -- Register parking with garage system v2
        if Config.Garages == "vms_garagesv2" then
            if metadata.parking then
                exports.vms_garagesv2:registerPropertyParking(
                    tostring(newPropertyId),
                    "Property " .. propertyData.name,
                    metadata.zone,
                    metadata.parking
                )
            end

            -- Register building parking spaces
            if propertyType == "building" and propertyData.apartmentParking then
                for floor = 1, propertyData.parkingFloors do
                    exports.vms_garagesv2:registerBuildingParking(
                        newPropertyId,
                        floor,
                        propertyData.name,
                        {
                            enterOnFoot = metadata.exit,
                            enterWithVehicle = metadata.parkingEnter
                        }
                    )
                end
            end

            -- Assign parking spaces for apartment in building
            if propertyData.building and propertyData.parkingSpaces then
                local buildingData = Properties[tostring(propertyData.building)]
                if buildingData and buildingData.metadata.parkingSpaces then
                    for floorNum, spaceList in pairs(propertyData.parkingSpaces) do
                        if buildingData.metadata.parkingSpaces[tostring(floorNum)] then
                            for _, spaceNum in ipairs(spaceList) do
                                buildingData.metadata.parkingSpaces[tostring(floorNum)][tostring(spaceNum)] = tonumber(
                                    newPropertyId)
                            end
                        end
                    end

                    -- Register and update building parking
                    for floorNum, spaces in pairs(buildingData.metadata.parkingSpaces) do
                        exports.vms_garagesv2:registerBuildingParking(
                            propertyData.building,
                            floorNum,
                            buildingData.name,
                            {
                                enterOnFoot = buildingData.metadata.exit,
                                enterWithVehicle = buildingData.metadata.parkingEnter
                            },
                            spaces
                        )
                        Citizen.Wait(100)
                    end

                    MySQL.update("UPDATE houses SET metadata = ? WHERE id = ?", {
                        json.encode(buildingData.metadata),
                        tonumber(propertyData.building)
                    })

                    TriggerClientEvent("vms_housing:cl:createdHouse", -1, tostring(propertyData.building), buildingData)
                end
            end
        end

        -- ========================================================================
        -- UPDATE EXISTING PROPERTY
        -- ========================================================================
    else
        newPropertyId = existingPropertyId
        local existingProperty = GetProperty(tostring(newPropertyId))
        if not existingProperty then return end

        -- Parse incoming data
        propertyData.metadata = json.decode(propertyData.metadata)
        propertyData.sale = json.decode(propertyData.sale)
        propertyData.rental = json.decode(propertyData.rental)

        -- Update property based on type
        if existingProperty.type == "shell" then
            existingProperty.metadata.shell = propertyData.metadata.shell
            existingProperty.metadata.allowFurnitureOutside = propertyData.metadata.allowFurnitureOutside
            existingProperty.metadata.allowFurnitureInside = propertyData.metadata.allowFurnitureInside
            existingProperty.metadata.enter = propertyData.metadata.enter
            existingProperty.metadata.exit = propertyData.metadata.exit
            existingProperty.metadata.garage = propertyData.metadata.garage
            existingProperty.metadata.parking = propertyData.metadata.parking
            existingProperty.metadata.wardrobe = propertyData.metadata.wardrobe

            -- Register storage if newly added
            if not existingProperty.metadata.storage and propertyData.metadata.storage then
                library.RegisterStorage({
                    id = "house_storage-" .. newPropertyId,
                    slots = tonumber(propertyData.metadata.storage.slots),
                    weight = tonumber(propertyData.metadata.storage.weight)
                })
            end
            existingProperty.metadata.storage = propertyData.metadata.storage
            updateBuildingParkingSpaces(existingProperty)
        elseif existingProperty.type == "ipl" then
            existingProperty.metadata.ipl = propertyData.metadata.ipl
            existingProperty.metadata.iplTheme = propertyData.metadata.iplTheme
            existingProperty.metadata.allowFurnitureOutside = propertyData.metadata.allowFurnitureOutside
            existingProperty.metadata.allowFurnitureInside = propertyData.metadata.allowFurnitureInside
            existingProperty.metadata.allowChangeTheme = propertyData.metadata.allowChangeTheme
            existingProperty.metadata.allowChangeThemePurchased = propertyData.metadata.allowChangeThemePurchased
            existingProperty.metadata.enter = propertyData.metadata.enter
            existingProperty.metadata.exit = propertyData.metadata.exit
            existingProperty.metadata.garage = propertyData.metadata.garage
            existingProperty.metadata.parking = propertyData.metadata.parking
            existingProperty.metadata.wardrobe = propertyData.metadata.wardrobe

            if not existingProperty.metadata.storage and propertyData.metadata.storage then
                library.RegisterStorage({
                    id = "house_storage-" .. newPropertyId,
                    slots = tonumber(propertyData.metadata.storage.slots),
                    weight = tonumber(propertyData.metadata.storage.weight)
                })
            end
            existingProperty.metadata.storage = propertyData.metadata.storage
            updateBuildingParkingSpaces(existingProperty)
        elseif existingProperty.type == "mlo" then
            existingProperty.metadata.allowFurnitureOutside = propertyData.metadata.allowFurnitureOutside
            existingProperty.metadata.allowFurnitureInside = propertyData.metadata.allowFurnitureInside
            existingProperty.metadata.interiorZone = propertyData.metadata.interiorZone
            existingProperty.metadata.menu = propertyData.metadata.menu
            existingProperty.metadata.garage = propertyData.metadata.garage
            existingProperty.metadata.parking = propertyData.metadata.parking
            existingProperty.metadata.doors = propertyData.metadata.doors
            existingProperty.metadata.wardrobe = propertyData.metadata.wardrobe

            if not existingProperty.metadata.storage and propertyData.metadata.storage then
                library.RegisterStorage({
                    id = "house_storage-" .. newPropertyId,
                    slots = tonumber(propertyData.metadata.storage.slots),
                    weight = tonumber(propertyData.metadata.storage.weight)
                })
            end
            existingProperty.metadata.storage = propertyData.metadata.storage
        elseif existingProperty.type == "building" then
            existingProperty.metadata.enter = propertyData.metadata.enter
            existingProperty.metadata.exit = propertyData.metadata.exit

            local parkingSpaces = {}
            if propertyData.apartmentParking then
                existingProperty.metadata.parkingEnter = propertyData.metadata.parkingEnter

                for floor = 1, propertyData.parkingFloors do
                    local floorKey = tostring(floor)
                    parkingSpaces[floorKey] = existingProperty.metadata.parkingSpaces and
                        existingProperty.metadata.parkingSpaces[floorKey] or {}

                    exports.vms_garagesv2:registerBuildingParking(
                        newPropertyId,
                        floor,
                        propertyData.name,
                        {
                            enterOnFoot = existingProperty.metadata.exit,
                            enterWithVehicle = existingProperty.metadata.parkingEnter
                        },
                        parkingSpaces
                    )
                    Citizen.Wait(100)
                end
                existingProperty.metadata.parkingSpaces = parkingSpaces
            else
                existingProperty.metadata.parkingEnter = nil
                existingProperty.metadata.parkingSpaces = nil
            end
        end

        -- Update common metadata fields
        existingProperty.metadata.zone = propertyData.metadata.zone
        existingProperty.metadata.keysLimit = propertyData.metadata.keysLimit or nil
        existingProperty.metadata.permissionsLimit = propertyData.metadata.permissionsLimit or nil

        if propertyData.metadata.deliveryType then
            existingProperty.metadata.deliveryType = propertyData.metadata.deliveryType
            existingProperty.metadata.delivery = propertyData.metadata.delivery
        else
            existingProperty.metadata.deliveryType = nil
            existingProperty.metadata.delivery = nil
        end

        propertyData.metadata = existingProperty.metadata

        -- Update sale data
        if propertyData.sale and existingProperty.sale then
            if propertyData.sale.defaultPrice and propertyData.sale.defaultPrice > 0 then
                existingProperty.sale.defaultPrice = propertyData.sale.defaultPrice
                if not existingProperty.owner then
                    existingProperty.sale.price = existingProperty.sale.defaultPrice
                end
            else
                existingProperty.sale.price = existingProperty.sale.defaultPrice or 0
            end

            if not existingProperty.owner and not existingProperty.renter then
                existingProperty.sale.defaultActive = propertyData.sale.defaultActive
                existingProperty.sale.active = propertyData.sale.defaultActive
            end
            propertyData.sale = existingProperty.sale
        end

        -- Update rental data
        if propertyData.rental and existingProperty.rental then
            if propertyData.rental.defaultPrice and propertyData.rental.defaultPrice > 0 then
                existingProperty.rental.defaultPrice = propertyData.rental.defaultPrice
                if not existingProperty.owner then
                    existingProperty.rental.price = existingProperty.rental.defaultPrice
                end
            else
                existingProperty.rental.price = existingProperty.rental.defaultPrice or 0
            end

            if not existingProperty.owner and not existingProperty.renter then
                existingProperty.rental.defaultActive = propertyData.rental.defaultActive
                existingProperty.rental.active = propertyData.rental.defaultActive
            end
            propertyData.rental = existingProperty.rental
        end

        -- Update database
        MySQL.update(
            "UPDATE houses SET name = ?, region = ?, address = ?, metadata = ?, sale = ?, rental = ?, description = ? WHERE id = ?",
            {
                propertyData.name,
                propertyData.region,
                propertyData.address,
                json.encode(propertyData.metadata),
                json.encode(propertyData.sale),
                json.encode(propertyData.rental),
                propertyData.description,
                existingPropertyId
            }
        )

        -- Update cached property
        existingProperty.name = propertyData.name
        existingProperty.description = propertyData.description
        existingProperty.region = propertyData.region
        existingProperty.address = propertyData.address
        existingProperty.metadata = propertyData.metadata
        existingProperty.sale = propertyData.sale
        existingProperty.rental = propertyData.rental

        -- Re-register garage/parking
        if propertyData.metadata.garage and RegisterGarage then
            RegisterGarage(tostring(newPropertyId), existingProperty, false)
        end

        if propertyData.metadata.parking then
            exports.vms_garagesv2:registerPropertyParking(
                tostring(newPropertyId),
                "Property " .. propertyData.name,
                propertyData.metadata.zone,
                propertyData.metadata.parking
            )
        end

        -- Send webhook
        SV.Webhook(
            "EditedProperty",
            WebhookText["TITLE.EditedProperty"],
            WebhookText["DESCRIPTION.EditedProperty"]:format(
                GetPlayerName(source),
                source,
                existingProperty.type,
                existingPropertyId,
                propertyData.name,
                propertyData.description,
                propertyData.region,
                propertyData.address,
                propertyData.building and "Building" or (propertyData.motel and "Motel" or ""),
                propertyData.building or propertyData.motel or "-",
                existingProperty.sale.active and ("✅ $" .. existingProperty.sale.price) or "❌ No",
                existingProperty.rental.active and ("✅ $" .. existingProperty.rental.price) or "❌ No"
            ),
            0,
            identifier
        )
    end

    -- Notify all clients
    TriggerClientEvent("vms_housing:cl:createdHouse", -1, tostring(newPropertyId), Properties[tostring(newPropertyId)])
end)

-- ============================================================================
-- DELETE PROPERTY
-- ============================================================================
RegisterNetEvent("vms_housing:sv:deleteHouse", function(propertyId)
    local source = source
    local player = SV.GetPlayer(source)
    local identifier = SV.GetIdentifier(player)

    if not library.HasCreatorPermissions(player) then
        return
    end

    local property = GetProperty(tostring(propertyId))

    local function updateBuildingAfterDeletion(deletedProperty)
        if not deletedProperty.object_id then return end

        local building = Properties[tostring(deletedProperty.object_id)]
        if not building or not building.metadata.parkingSpaces then return end

        -- Remove parking space assignments
        for floorNum, spaces in pairs(building.metadata.parkingSpaces) do
            if spaces then
                for spaceKey, assignedPropertyId in pairs(spaces) do
                    if tonumber(assignedPropertyId) == tonumber(propertyId) then
                        building.metadata.parkingSpaces[tostring(floorNum)][tostring(spaceKey)] = nil
                    end
                end
            end
        end

        -- Re-register parking
        for floorNum, spaces in pairs(building.metadata.parkingSpaces) do
            exports.vms_garagesv2:registerBuildingParking(
                deletedProperty.object_id,
                floorNum,
                building.name,
                {
                    enterOnFoot = building.metadata.exit,
                    enterWithVehicle = building.metadata.parkingEnter
                },
                spaces
            )
            Citizen.Wait(100)
        end

        MySQL.update("UPDATE houses SET metadata = ? WHERE id = ?", {
            json.encode(building.metadata),
            tonumber(deletedProperty.object_id)
        })

        TriggerClientEvent("vms_housing:cl:createdHouse", -1, tostring(deletedProperty.object_id), building)
    end

    MySQL.query("DELETE FROM `houses` WHERE id = ?", { propertyId }, function()
        updateBuildingAfterDeletion(property)
        Properties[tostring(propertyId)] = nil

        SV.Webhook(
            "EditedProperty",
            WebhookText["TITLE.DeletedProperty"],
            WebhookText["DESCRIPTION.DeletedProperty"]:format(
                GetPlayerName(source),
                source,
                propertyId
            ),
            0,
            identifier
        )

        TriggerClientEvent("vms_housing:cl:removedHouse", -1, tostring(propertyId))
    end)

    MySQL.query("DELETE FROM houses_bills WHERE house_id = ?", { tonumber(propertyId) })
    MySQL.query("DELETE FROM houses_furniture WHERE house_id = ?", { tonumber(propertyId) })
end)

-- ============================================================================
-- ADD FURNITURE (BATCH REGISTRATION)
-- ============================================================================
RegisterNetEvent("vms_housing:sv:addFurniture", function(furnitureList)
    local source = source
    local player = SV.GetPlayer(source)
    local identifier = SV.GetIdentifier(player)

    if not library.HasCreatorPermissions(player) then
        return
    end

    local newItems = {}
    local itemsList = ""

    for modelName, itemData in pairs(furnitureList) do
        if not Furniture[modelName] then
            table.insert(newItems, modelName)
            Furniture[modelName] = {
                label = "",
                price = 0,
                deliverySize = itemData.deliverySize or 1,
                tag = "",
                isOutdoor = true,
                isIndoor = true
            }
            itemsList = itemsList .. string.format("\n                %s,\n            ", modelName)
        end
    end

    SV.Webhook(
        "CreatedFurniture",
        WebhookText["TITLE.CreatedFurniture"],
        WebhookText["DESCRIPTION.CreatedFurniture"]:format(
            GetPlayerName(source),
            source,
            itemsList
        ),
        0,
        identifier
    )

    SaveFurniture("insert", newItems)
    TriggerClientEvent("vms_housing:cl:reloadFurnitureList", -1, json.encode(Furniture))
end)

-- ============================================================================
-- MODIFY FURNITURE
-- ============================================================================
RegisterNetEvent("vms_housing:sv:modifyFurniture", function(modelName, furnitureData)
    local source = source
    local player = SV.GetPlayer(source)
    local identifier = SV.GetIdentifier(player)

    if not library.HasCreatorPermissions(player) then
        return
    end

    if Furniture[modelName] then
        local deliverySize = nil
        if furnitureData.isSmallDelivery then
            deliverySize = 1
        elseif furnitureData.isMediumDelivery then
            deliverySize = 2
        elseif furnitureData.isBigDelivery then
            deliverySize = 3
        end

        Furniture[modelName] = {
            label = furnitureData.label,
            price = furnitureData.price,
            deliverySize = deliverySize,
            tag = furnitureData.tag or "",
            isOutdoor = furnitureData.isFurnitureOutside,
            isIndoor = furnitureData.isFurnitureInside,
            interactableName = furnitureData.interactableName,
            metadata = furnitureData.metadata
        }

        SV.Webhook(
            "EditedFurniture",
            WebhookText["TITLE.EditedFurniture"],
            WebhookText["DESCRIPTION.EditedFurniture"]:format(
                GetPlayerName(source),
                source,
                furnitureData.label,
                furnitureData.price,
                deliverySize,
                furnitureData.tag or "",
                furnitureData.isFurnitureOutside and "✅" or "❌",
                furnitureData.isFurnitureInside and "✅" or "❌",
                furnitureData.interactableName,
                library.Dump(furnitureData.metadata)
            ),
            0,
            identifier
        )

        SaveFurniture("update", modelName)
        TriggerClientEvent("vms_housing:cl:reloadFurniture", -1, modelName, Furniture[modelName])
    end
end)

-- ============================================================================
-- DELETE FURNITURE
-- ============================================================================
RegisterNetEvent("vms_housing:sv:deleteFurniture", function(modelName)
    local source = source
    local player = SV.GetPlayer(source)
    local identifier = SV.GetIdentifier(player)

    if not library.HasCreatorPermissions(player) then
        return
    end

    if Furniture[modelName] then
        Furniture[modelName] = nil

        SV.Webhook(
            "DeletedFurniture",
            WebhookText["TITLE.DeletedFurniture"],
            WebhookText["DESCRIPTION.DeletedFurniture"]:format(
                GetPlayerName(source),
                source,
                modelName
            ),
            0,
            identifier
        )

        SaveFurniture("delete", modelName)
        TriggerClientEvent("vms_housing:cl:reloadFurniture", -1, modelName)
    end
end)
