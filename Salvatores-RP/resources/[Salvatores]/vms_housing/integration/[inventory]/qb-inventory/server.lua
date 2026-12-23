if Config.Inventory ~= 'qb-inventory' then
    return
end

-- Store registered storages for later use
local RegisteredStorages = {}

function RegisterStorage(metadata)
    local slots = tonumber(metadata.slots)
    local weight = tonumber(metadata.weight)

    if not slots or not weight then
        return
    end

    -- Store the metadata for when the storage is opened
    RegisteredStorages[metadata.id] = {
        label = metadata.label or 'Storage',
        slots = slots,
        maxweight = weight * 1000, -- Convert to grams (qb-inventory uses grams)
    }
end

RegisterNetEvent('vms_housing:qb-inventory:openStorage', function(id, data)
    local src = source

    if not id or not string.find(id, "house_storage") then
        print('[s_housing] Invalid storage ID: ' .. tostring(id))
        return
    end

    -- Get the storage data from registration or use passed data
    local storageData = RegisteredStorages[id]
    if not storageData and data then
        -- Use data passed from client
        storageData = {
            label = 'House Storage',
            slots = tonumber(data.slots) or 50,
            maxweight = (tonumber(data.maxweight) or 400) * 1000, -- Convert to grams
        }
        -- Cache it for future use
        RegisteredStorages[id] = storageData
    elseif not storageData then
        -- Use default values
        storageData = {
            label = 'House Storage',
            slots = 50,
            maxweight = 400000, -- 400kg in grams
        }
        RegisteredStorages[id] = storageData
    end

    print('[s_housing] Opening storage: ' ..
    id .. ' with slots: ' .. storageData.slots .. ' and weight: ' .. storageData.maxweight)

    -- Open inventory with the storage data
    exports['qb-inventory']:OpenInventory(src, id, storageData)
end)

function RegisterUsableItem(name, cb)
    Core.Functions.CreateUseableItem(name, function(src, item)
        cb(src, item.name, { metadata = item.info })
    end)
end

function GetItem(src, xPlayer, name, data, search)
    if search == 'key' then
        local items = exports['qb-inventory']:GetItemsByName(src, name)
        for k, v in pairs(items) do
            if v.info and v.info.keySerialNumber == data.keySerialNumber then
                return v
            end
        end
    end
end

function AddItem(src, xPlayer, name, count, metadata)
    exports['qb-inventory']:AddItem(src, name, count, false, metadata)
end

function RemoveItem(src, xPlayer, name, count)
    exports['qb-inventory']:RemoveItem(src, name, count)
end
