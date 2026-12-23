-- local ChopActive = false

local function GetRandomItems()
    local items = {}
    local aitems = {
        -- "car_engine",
        "car_door",
        "car_hood",
        "veh_interior",
        "veh_wheels",
        "car_battery",
    }
    for i = 1, math.random(2, 5) do
        local random = aitems[math.random(1, #aitems)]
        items[random] = (items[random] or 0) + 1
    end
    return items
end

-- ESX.RegisterServerCallback('tgiann-aracparcalama:check-cd', function(source, cb)
--     if ChopActive then
--         cb(false)
--         return
--     end
--     cb(true)
-- end)

-- RegisterNetEvent('tgiann-chopshop:setcd')
-- AddEventHandler('tgiann-chopshop:setcd', function(token)
--     if not ESX.isValidToken(token) then return end
--     if not ChopActive then
--         ChopActive = true
--     end
-- end)

RegisterNetEvent('tgiann-aracparcalama:esya-verme')
AddEventHandler('tgiann-aracparcalama:esya-verme', function(token, plate)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        MySQL.update('UPDATE owned_vehicles SET chopped = 1 WHERE plate = @plate',
            { ['@plate'] = plate }
        )
        local itemsToGive = GetRandomItems()
        for itemName, count in pairs(itemsToGive) do
            xPlayer.addInventoryItem(itemName, count)
        end
    end
end)
