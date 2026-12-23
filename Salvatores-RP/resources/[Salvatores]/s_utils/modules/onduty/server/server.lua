
RegisterServerEvent('duty:toggle')
AddEventHandler('duty:toggle', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    local currentJob = xPlayer.job.name
    local currentGrade = xPlayer.job.grade

    if currentJob:find("^off") then
        local baseJob = currentJob:gsub("^off", "")
        if ESX.DoesJobExist(baseJob, currentGrade) then
            xPlayer.setJob(baseJob, currentGrade)
            TriggerClientEvent('esx:showNotification', src, 'Shoma ON Duty Shodid!')
            TriggerEvent('DiscordBot:ToDiscord', ('duty_job_%s'):format(currentJob), 'Duty Log',
                ' Player ' .. GetPlayerName(src) .. ' OnDuty Shod', 'user', src, true, false)
        else
            TriggerClientEvent('esx:showNotification', src, 'Rank Shoma OnDuty Nadard')
        end
    else
        local offJob = "off" .. currentJob
        if ESX.DoesJobExist(offJob, currentGrade) then
            xPlayer.setJob(offJob, currentGrade)
            TriggerClientEvent('esx:showNotification', src, 'Shoma OFF Duty Shodid!')
            TriggerEvent('DiscordBot:ToDiscord', ('duty_job_%s'):format(currentJob), 'Duty Log',
                ' Player ' .. GetPlayerName(src) .. ' OffDuty Shod', 'user', src, true, false)
        else
            TriggerClientEvent('esx:showNotification', src, 'Rank Shoma OffDuty Nadard')
        end
    end
end)
