local ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local items = {
    { name = 'sardinemahi',  chance = 25 },
    { name = 'sangsarmahi',  chance = 20 },
    { name = 'ordakmahi',    chance = 19 },
    { name = 'gezelmahi',    chance = 14 },
    { name = 'hamoormahi',   chance = 10 },
    { name = 'salmonmahi',   chance = 8 },
    { name = 'sefidmahi',    chance = 7 },
    { name = 'shirmahi',     chance = 5 },
    { name = 'meygo',        chance = 3 }, 
}

RegisterNetEvent('fishing:done')
AddEventHandler('fishing:done', function(token)
    if not ESX.isValidToken(token) then return end
    local xPlayer = ESX.GetPlayerFromId(source)
    local roll = math.random(100)
    local cumulative = 0
    for i = 1, #items do
        cumulative = cumulative + items[i].chance
        if roll <= cumulative then
            xPlayer.addInventoryItem(items[i].name, 1)
            return
        end
    end
end)