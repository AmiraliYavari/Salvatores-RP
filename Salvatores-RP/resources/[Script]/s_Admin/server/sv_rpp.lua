ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local blips = {}

local function TableLength()
    if #blips == 0 then
        return 0
    else
        return blips[#blips].index
    end
end

local function FindArea(areaID)
    for k, v in pairs(blips) do
        if k == areaID then
            return true
        end
    end
    return false
end

local function HasArea(source)
    for _, area in pairs(blips) do
        if area.owner == source then
            return true
        end
    end
    return false
end

TriggerEvent('es:addAdminCommand', 'rpp', 1, function(source, args, user)
    if tonumber(args[1]) and tonumber(args[1]) >= 4 and tonumber(args[1]) <= 50 then
        if not HasArea(source) then
            local radius = tonumber(args[1])
            if radius then
                radius = radius / 1.0
            else
                radius = 50.0
            end
            local index = math.floor(TableLength() + 1)
            local blip = {
                owner = source,
                name = "Admin Area [" .. index .. "] ",
                radius = radius,
                index = tostring(index),
                coords = GetEntityCoords(GetPlayerPed(source)),
            }
            table.insert(blips, blip)
            TriggerClientEvent("Fax:AdminAreaSet", -1, blip)
        else
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Shoma Faghat Yek Rpp Mitvanid Besazid' } })
        end
    else
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/rpp radius(4 - 50) )" } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end)

TriggerEvent('es:addAdminCommand', 'rpu', 1, function(source, args, user)
    if tonumber(args[1]) then
        local index = tonumber(args[1])
        if FindArea(index) then
            TriggerClientEvent("Fax:AdminAreaClear", -1, tostring(index))
            blips[index] = nil
        else
            TriggerClientEvent('esx:showNotification', source, "Blip ID Vared Shode Eshtebah Ast")
        end
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/rpu index)" } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end)

AddEventHandler("playerDropped", function()
    local src = source
    for index, area in pairs(blips) do
        if area.owner == src then
            TriggerClientEvent("Fax:AdminAreaClear", -1, tostring(area.index))
            blips[index] = nil
        end
    end
end)