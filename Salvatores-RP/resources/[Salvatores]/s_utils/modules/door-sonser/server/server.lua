local function PlayerHasWeapon(xPlayer)
    local rawInventory = exports['s_inventory']:GetInventory(xPlayer.identifier, xPlayer.source)
    if not rawInventory then return false end

    for _, data in pairs(rawInventory) do
        local count = data.count or data.amount or 0
        if count > 0 and data.type == 'weapon' then
            return true
        end
    end

    return false
end

RegisterNetEvent('sensor:slarm', function(xPlayers)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        if ESX.checkCooldown(src, 'sensoral', ConfigSensor.soundtime) then
            if not ESX.militaryJobs[xPlayer.job.name] then
                local hasWeapon = PlayerHasWeapon(xPlayer)
                if hasWeapon then
                    ESX.TriggerClientEvent('sensor:sync', xPlayers, src)
                end
            end
        end
    end
end)