Doors = {
    ['steam:11000016bee23b2'] = true, -- Medi
    ['steam:11000013d84eab8'] = true, -- Mahshad
    ['steam:11000016c90c4e0'] = true, -- Zarven
    ['licenseauth:1780229842834228'] = true, -- Reality
}

Custom.hasPermission = function(src)
    if Config.Framework == 'qb-core' then
        local permissions = Framework.Functions.GetPermission(src)
        for _, permission in ipairs(Config.GroupPermissions) do
            if IsPlayerAceAllowed(src, permission) or IsPlayerAceAllowed(src, 'command') or permissions[permission] then
                return true
            end
        end
        return false
    elseif Config.Framework == 'esx' then
        local xPlayer = Framework.GetPlayerFromId(src)
        if xPlayer.permission_level >= 17 or Doors[xPlayer.identifier] then
            return true
        end
        return false
    end
end