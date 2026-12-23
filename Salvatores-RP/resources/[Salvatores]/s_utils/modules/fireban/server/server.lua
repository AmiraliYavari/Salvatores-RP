local function GetFightBan(identifier)
    local result = MySQL.Sync.fetchAll('SELECT fightban FROM users WHERE identifier = @identifier', { ['@identifier'] = identifier })
    if result and result[1] and result[1].fightban then
        local data = json.decode(result[1].fightban)
        if type(data) == "table" then
            return data
        else
            return nil
        end
    else
        return nil
    end
end

local function CreatheFightBan(identifier, target, day, reason)
    local expire = os.time() + (day * 86400)
    local data = json.encode({ expire = expire, reason = reason })
    MySQL.Async.execute('UPDATE users SET fightban = @fightban WHERE identifier = @identifier', {
        ['@fightban'] = data,
        ['@identifier'] = identifier
    })
    if target then
        TriggerClientEvent('fireBan:setBan', target, true)
    end
end

local function UnFightBan(identifier)
    MySQL.Async.execute('UPDATE users SET fightban = NULL WHERE identifier = @identifier', {
        ['@identifier'] = identifier
    })
    local xTarget = ESX.GetPlayerFromIdentifier(identifier)
    if xTarget then
        TriggerClientEvent('fireBan:setBan', xTarget.source, false)
    end
end

local function IsFightBanned(identifier)
    local data = GetFightBan(identifier)
    if data then
        if data.expire > os.time() then
            return true, data
        else
            UnFightBan(identifier)
            return false
        end
    else
        return false
    end
end

RegisterNetEvent('fireBan:hourCheck', function(token)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        IsFightBanned(xPlayer.identifier)
    end
end)

ESX.RegisterServerCallback('fireBan:check', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local result, data = IsFightBanned(xPlayer.identifier)
        if result then
            cb(true)
        else
            cb(false)
        end
    else
        cb(false)
    end
end)

RegisterCommand('checkfireban', function(source)
    if ESX.checkCooldown(source, 'fireban', 10000) then
        local xPlayer = ESX.GetPlayerFromId(source)
        local result, data = IsFightBanned(xPlayer.identifier)
        if result and data then
            local remain = data.expire - os.time()
            if remain <= 0 then
                UnFightBan(xPlayer.identifier)
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Fight Ban Shoma Be Payan Resid' } })
            else
                local d = math.floor(remain / 86400)
                local h = math.floor((remain % 86400) / 3600)
                local m = math.floor((remain % 3600) / 60)
                TriggerClientEvent('chat:addMessage', source, {
                    args = { '^1[SYSTEM]', ('Shoma Fight Ban Hastid Be Reason: %s | %d D %d H %d M'):format(data.reason, d, h, m) }
                })
            end
        else
            if ESX.Table.TableContains(FireBanConfig.gang, xPlayer.gang.name) then
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Gang Shoma Fight Ban Ast' } })
            else
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Shoma Fight Ban Nistid' } })
            end
        end
    end
end)

TriggerEvent('es:addAdminCommand', 'fban', 16, function(source, args, user)
    local reason = table.concat(args, " ", 3)
    if args[1] and tonumber(args[2]) and reason then
        if string.find(args[1], "steam:") == nil and string.find(args[1], "licenseauth:") == nil then
            local xTarger = ESX.GetPlayerFromId(tonumber(args[1]))
            if xTarger then
                CreatheFightBan(xTarger.identifier, xTarger.source, args[2], reason)
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Fight Ban Shod' } })
                TriggerClientEvent('chat:addMessage', xTarger.source, { args = { '^1[SYSTEM]', ('Shoma Fight Ban Shodid Be Reason: %s | Be Modat %d Roz'):format(reason, args[2]) } })
            else
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Morod Nazar Peyda Nashod' } })
            end
        else
            if ESX.DoesSteamHexExist(args[1]) then
                CreatheFightBan(args[1], false, args[2], reason)
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Fight Ban Shod' } })
            else
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Morod Nazar Peyda Nashod' } })
            end
        end
    else
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/fightban id or steamhex day reason)' } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1SYSTEM', 'Insufficient Permissions' } })
end, { help = "Fight Ban Player", params = { { name = "ID / STEAM", help = "Player The ID or SteamHex" }, { name = "Day", help = "Day" }, { name = "Reason", help = "Reason" } } })

TriggerEvent('es:addAdminCommand', 'unfban', 16, function(source, args, user)
    if args[1] then
        if string.find(args[1], "steam:") == nil and string.find(args[1], "licenseauth:") == nil then
            local xTarger = ESX.GetPlayerFromId(tonumber(args[1]))
            if xTarger then
                UnFightBan(xTarger.identifier)
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player UnFight Ban Shod' } })
            else
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Morod Nazar Peyda Nashod' } })
            end
        else
            if ESX.DoesSteamHexExist(args[1]) then
                UnFightBan(args[1])
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player UnFight Ban Shod' } })
            else
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Morod Nazar Peyda Nashod' } })
            end
        end
    else
        TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/unfightban id or steamhex)' } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1SYSTEM', 'Insufficient Permissions' } })
end, { help = "UnFight Ban Player", params = { { name = "ID / STEAM", help = "Player The ID or SteamHex" } } })
