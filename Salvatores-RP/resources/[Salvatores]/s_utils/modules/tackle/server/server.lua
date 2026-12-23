local tackleCooldown = {}

RegisterServerEvent('tackle:tryTackle')
AddEventHandler('tackle:tryTackle', function(target)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(target)

    if not xPlayer or not xTarget then return end

    if ESX.militaryJobs2[xPlayer.job.name] then
        if tackleCooldown[src] then
            return
        end

        tackleCooldown[src] = true
        TriggerClientEvent('tackle:getTackled', xTarget.source, src)
        TriggerClientEvent('tackle:playTackle', src)
        SetTimeout(9000, function() tackleCooldown[src] = nil end)

        return
    end
    print(('%s tried to tackle %s without permission.'):format(xPlayer.identifier, xTarget.identifier))
end)
