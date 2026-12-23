RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    Framework.GetPlayerData().job = job
end)

RegisterNetEvent('esx:setGang')
AddEventHandler('esx:setGang', function(gang)
    Framework.GetPlayerData().gang = gang
end)


Framework.GetPlayerIdentifier = function()
    local identifier = nil

    if Config.Framework == 'qb-core' then
        identifier = Framework.Functions.GetPlayerData().citizenid
    elseif Config.Framework == 'esx' then
        identifier = Framework.GetPlayerData().identifier
    end

    return identifier
end

Framework.IsPlayerAdmin = function()
   return Framework.GetPlayerData().permission_level >= 1
end

Framework.GetPlayerJob = function()
    if Config.Framework == 'qb-core' then
        return Framework.Functions.GetPlayerData().job.name
    elseif Config.Framework == 'esx' then
        return Framework.GetPlayerData().job.name
    end
end

Framework.GetPlayerJobGrade = function()
    if Config.Framework == 'qb-core' then
        return Framework.Functions.GetPlayerData().job.grade.level
    elseif Config.Framework == 'esx' then
        return Framework.GetPlayerData().job.grade
    end
end

Framework.GetPlayerGang = function()
    if Config.Framework == 'qb-core' then
        return Framework.Functions.GetPlayerData().job.grade.level
    elseif Config.Framework == 'esx' then
        return Framework.GetPlayerData().gang.name
    end
end

Framework.GetPlayerGangGrade = function()
    if Config.Framework == 'qb-core' then
        return Framework.Functions.GetPlayerData().job.grade.level
    elseif Config.Framework == 'esx' then
        return Framework.GetPlayerData().gang.grade
    end
end