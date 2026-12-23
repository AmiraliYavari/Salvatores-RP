Framework.GetGroup = function(source)
    if Config.Framework == 'qb-core' then 
        local group = Framework.Functions.GetPermission(source)
        return group
    elseif Config.Framework == 'esx' then 
        local Player = Framework.GetPlayerFromId(source)
        return Player.group
    end
end

Framework.GetIdentifier = function(source)
    local src = source
    if Config.Framework == 'qb-core' then 
        local Player = Framework.Functions.GetPlayer(source)
        if not Player then return end
        return Player.PlayerData.citizenid
    elseif Config.Framework == 'esx' then 
        local Player = Framework.GetPlayerFromId(source)
        if not Player then return end
        return Player.identifier
    end
end