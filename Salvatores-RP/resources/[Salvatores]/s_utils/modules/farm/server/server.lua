local ESX = exports['essentialmode']:getSharedObject()

local PlayerFarms = {}

local function GetIdentifier(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    return xPlayer and xPlayer.identifier or nil
end

ESX.RegisterServerCallback('farm:getOwnedFarms', function(source, cb)
    local identifier = GetIdentifier(source)
    if not identifier then return cb({}, {}) end
    local owned = {}
    MySQL.query('SELECT * FROM farms WHERE owner = ?', { identifier }, function(result)
        if result then
            for _, v in ipairs(result) do
                local data = {}
                if v.data and v.data ~= '' then
                    data = json.decode(v.data)
                end
                owned[v.id] = {
                    id = v.id,
                    type = v.type,
                    index = v.index,
                    data = data
                }
            end
        end
        cb(owned)
    end)
end)

ESX.RegisterServerCallback('farm:getFarmsId', function(source, cb)
    MySQL.query('SELECT type, COUNT(*) as count FROM farms GROUP BY type', {}, function(results)
        local counts = {}
        if results then
            for _, v in ipairs(results) do
                counts[v.type] = v.count
            end
        end
        cb(counts)
    end)
end)

RegisterNetEvent('farm:buy', function(token, farmType)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = GetIdentifier(source)
    local config = farmConfig.farms[farmType]
    if not config then return end
    MySQL.scalar('SELECT COUNT(*) FROM farms WHERE owner = ? AND type = ?', { identifier, farmType }, function(count)
        if count < config.buySlot then
            if xPlayer.money >= config.price then
                xPlayer.removeMoney(config.price)
                MySQL.scalar('SELECT COUNT(*) + 1 FROM farms WHERE type = ?', { farmType }, function(newIndex)
                    local data = { plants = {}, keys = {} }
                    MySQL.insert('INSERT INTO farms (owner, type, `index`, data) VALUES (?, ?, ?, ?)', { identifier, farmType, newIndex, json.encode(data) }, function(insert)
                        if insert then
                            TriggerClientEvent('farm:updateOwned', source, { [insert] = { id = insert, type = farmType, index = newIndex, data = data } })
                            TriggerClientEvent('esx:showNotification', source, 'Shoma Mazraa Ra Ba Movafaghiat Kharidari Kardid')
                        end
                    end)
                end)
            else
                TriggerClientEvent('esx:showNotification', source, 'Shoma Poul Kafi Baraye Kharid Nadarid')
            end
        end
    end)
end)

RegisterNetEvent('farm:enter', function(token, farmid)
    if not ESX.isValidToken(token) then return end
    local source = source
    local identifier = GetIdentifier(source)
    MySQL.query('SELECT * FROM farms WHERE id = ?', { farmid }, function(result)
        if result and #result > 0 then
            local farm = result[1]
            local hasAccess = false
            if farm.owner == identifier then
                hasAccess = true
            end
            if hasAccess then
                local data = {}
                if farm.data and farm.data ~= '' then
                    data = json.decode(farm.data)
                end
                PlayerFarms[source] = farm.id
                TriggerClientEvent('farm:enterFarm', source, farm.id, {
                    type = farm.type,
                    index = farm.index,
                    data = data
                })
            end
        end
    end)
end)

RegisterNetEvent('farm:exit', function(token)
    if not ESX.isValidToken(token) then return end
    local source = source
    local farmid = PlayerFarms[source]
    if farmid then
        PlayerFarms[source] = nil
    end
end)

RegisterNetEvent('farm:plant', function(token, seedKey, coords)
    if not ESX.isValidToken(token) then return end
    local source = source
    local farmid = PlayerFarms[source]
    local xPlayer = ESX.GetPlayerFromId(source)
    if not farmid then return end
    local seedConfig = farmConfig.seeds[seedKey]
    if not seedConfig then return end

    for item, count in pairs(seedConfig.requiredItems) do
        if xPlayer.getInventoryItem(item).count < count then
            return TriggerClientEvent('esx:showNotification', source, 'Shoma Item Haye Lazem Ra Nadarid')
        end
    end

    for item, count in pairs(seedConfig.requiredItems) do
        xPlayer.removeInventoryItem(item, count)
    end

    MySQL.query('SELECT data FROM farms WHERE id = ?', { farmid }, function(result)
        if result and #result > 0 then
            local data = (result[1].data and result[1].data ~= '') and json.decode(result[1].data) or { plants = {}, keys = {} }
            local newPlant = {
                plantId = os.time() .. math.random(1000, 9999),
                name = seedKey,
                coords = { x = coords.x, y = coords.y, z = coords.z },
                plantTime = os.time(),
                irrigated = false,
                irrigatedTime = nil
            }
            table.insert(data.plants, newPlant)
            MySQL.update('UPDATE farms SET data = ? WHERE id = ?', { json.encode(data), farmid }, function(rows)
                if rows > 0 then
                    TriggerClientEvent('farm:addPlant', source, newPlant)
                end
            end)
        end
    end)
end)

RegisterNetEvent('farm:irrigated', function(token, plantId)
    if not ESX.isValidToken(token) then return end
    local source = source
    local farmid = PlayerFarms[source]
    if not farmid then return end
    MySQL.query('SELECT data FROM farms WHERE id = ?', { farmid }, function(result)
        if result and #result > 0 then
            local data = json.decode(result[1].data)
            local found = false
            local updatedPlant = nil
            if data.plants then
                for _, v in ipairs(data.plants) do
                    if v.plantId == plantId then
                        v.irrigated = true
                        v.irrigatedTime = os.time()
                        found = true
                        updatedPlant = v
                        break
                    end
                end
            end
            if found then
                MySQL.update('UPDATE farms SET data = ? WHERE id = ?', { json.encode(data), farmid }, function(rows)
                    if rows > 0 then
                        TriggerClientEvent('farm:updatePlant', source, updatedPlant)
                    end
                end)
            end
        end
    end)
end)

RegisterNetEvent('farm:pickup', function(token, plantid)
    if not ESX.isValidToken(token) then return end
    local source = source
    local farmid = PlayerFarms[source]
    local xPlayer = ESX.GetPlayerFromId(source)
    if not farmid then return end
    MySQL.query('SELECT data FROM farms WHERE id = ?', { farmid }, function(result)
        if result and #result > 0 then
            local data = json.decode(result[1].data)
            local plantInfo = nil
            local plantIndex = nil
            if data.plants then
                for k, v in ipairs(data.plants) do
                    if v.plantId == plantid then
                        plantInfo = v
                        plantIndex = k
                        break
                    end
                end
            end
            if plantInfo then
                local seedConfig = farmConfig.seeds[plantInfo.name]
                if seedConfig.givingItems then
                    for item, reward in pairs(seedConfig.givingItems) do
                        local count = 0
                        if type(reward) == 'table' then
                            if reward.chance then
                                if math.random(1, 100) <= reward.chance then
                                    count = type(reward.count) == 'table' and math.random(reward.count[1], reward.count[2]) or reward.count
                                    xPlayer.addInventoryItem(item, count)
                                end
                            else
                                count = math.random(reward[1], reward[2])
                                xPlayer.addInventoryItem(item, count)
                            end
                        else
                            count = reward
                            xPlayer.addInventoryItem(item, count)
                        end
                    end
                end
                table.remove(data.plants, plantIndex)
                MySQL.update('UPDATE farms SET data = ? WHERE id = ?', { json.encode(data), farmid }, function(rows)
                    if rows > 0 then
                        TriggerClientEvent('farm:removePlant', source, plantid)
                    end
                end)
            end
        end
    end)
end)

RegisterNetEvent('farm:removePlant', function(token, plantid)
    if not ESX.isValidToken(token) then return end
    local source = source
    local farmid = PlayerFarms[source]
    if not farmid then return end
    MySQL.query('SELECT data FROM farms WHERE id = ?', { farmid }, function(result)
        if result and #result > 0 then
            local data = json.decode(result[1].data)
            local found = false
            if data.plants then
                for k, v in ipairs(data.plants) do
                    if v.plantId == plantid then
                        table.remove(data.plants, k)
                        found = true
                        break
                    end
                end
            end
            if found then
                MySQL.update('UPDATE farms SET data = ? WHERE id = ?', { json.encode(data), farmid }, function(rows)
                    if rows > 0 then
                        TriggerClientEvent('farm:removePlant', source, plantid)
                    end
                end)
            end
        end
    end)
end)
