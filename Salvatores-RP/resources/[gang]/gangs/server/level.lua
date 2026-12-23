ESX = nil
TriggerEvent(Config.ESX, function(obj) ESX = obj end)

local Gangs = {}


local function LoadGang(gangName, cb)
    if not gangName or gangName == 'nogang' then
        if cb then cb(nil) end
        return
    end
    if Gangs[gangName] then
        if cb then cb(Gangs[gangName]) end
        return
    end
    MySQL.Async.fetchAll('SELECT name, xp, level FROM gangs WHERE name = @name', {['@name'] = gangName}, function(result)
        if result and result[1] then
            Gangs[gangName] = {
                name = result[1].name,
                xp = tonumber(result[1].xp) or 0,
                level = tonumber(result[1].level) or 0
            }
        else
            Gangs[gangName] = { name = gangName, xp = 0, level = 0 }
            MySQL.Async.execute('INSERT INTO gangs (name, xp, level) VALUES (@name, @xp, @level)', {
                ['@name'] = gangName, ['@xp'] = 0, ['@level'] = 0
            })
        end
        if cb then cb(Gangs[gangName]) end
    end)
end


local function SaveGangToDB(gangName)
    if not Gangs[gangName] then return end
    MySQL.Async.execute('UPDATE gangs SET xp = @XP, level = @Level WHERE name = @gang_name', {
        ['@XP'] = Gangs[gangName].xp,
        ['@Level'] = Gangs[gangName].level,
        ['@gang_name'] = gangName
    })
end


local function ModifyGangXP(gangName, amount, reason)
    if not gangName or gangName == 'nogang' then return end
    LoadGang(gangName, function(g)
        if not g then return end
        g.xp = tonumber(g.xp) or 0
        g.level = tonumber(g.level) or 0

        if amount >= 0 then
            g.xp = g.xp + amount
            while Config.GangLeveL[g.level + 1] and g.xp >= Config.GangLeveL[g.level + 1] do
                g.xp = g.xp - Config.GangLeveL[g.level + 1]
                g.level = g.level + 1
                local players = ESX.GetExtendedPlayers('gang', gangName, true)
                for _, id in ipairs(players) do
                    TriggerClientEvent('RankUpMessage', id, 'Gang Shoma Level Up Shod Be ' .. g.level, 1500)
                end
            end
        else
            g.xp = g.xp + amount
            while g.xp < 0 and g.level > 0 do
                g.level = g.level - 1
                local prevReq = Config.GangLeveL[g.level + 1] or 0
                g.xp = g.xp + prevReq
            end
            if g.xp < 0 then g.xp = 0 end
            if g.level < 0 then g.level = 0 end
        end

        SaveGangToDB(gangName)
        local players = ESX.GetExtendedPlayers('gang', gangName, true)
        for _, id in ipairs(players) do
            TriggerClientEvent('For5M:AddXPtoGang', id, amount)
            if amount > 0 then
                TriggerClientEvent('chatMessage', id, '[System]', {255,0,0}, '^0Gang Shoma ^2' .. amount .. '^0 XP Az ^3' .. (reason or 'System') .. '^0 Daryaft Kard ')
            else
                TriggerClientEvent('chatMessage', id, '[System]', {255,0,0}, '^0Gang Shoma ^1' .. math.abs(amount) .. '^0 XP Az Dast Dad')
            end
        end
    end)
end

AddEventHandler('For5M:AddGangXP', function(amount, gang, res)
    ModifyGangXP(gang, amount, res)
end)

AddEventHandler('For5M:RemoveGangXP', function(amount, gang, res)
    ModifyGangXP(gang, -math.abs(amount), res)
end)


AddEventHandler('gangs:AddXP', function(source, amount, res)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.gang and xPlayer.gang.name and xPlayer.gang.name ~= 'nogang' then
        ModifyGangXP(xPlayer.gang.name, amount, res)
    end
end)


AddEventHandler('For5M:RemoveXP', function(source, amount, res)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.gang and xPlayer.gang.name and xPlayer.gang.name ~= 'nogang' then
        ModifyGangXP(xPlayer.gang.name, -math.abs(amount), ( res or 'System' ))
    end
end)


ESX.RegisterServerCallback('FMGangs:MyGangLevel', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer or not xPlayer.gang or xPlayer.gang.name == 'nogang' then
        cb(0, 0)
        return
    end
    LoadGang(xPlayer.gang.name, function(g)
        if not g then cb(0,0) return end
        cb(tonumber(g.level) or 0, math.floor(tonumber(g.xp) or 0))
    end)
end)


RegisterCommand('gang_set', function(source, args, raw)
    if source == 0 then
        local gang = args[1]
        local level = tonumber(args[2]) or 0
        local xp = tonumber(args[3]) or 0
        Gangs[gang] = { name = gang, level = level, xp = xp }
        SaveGangToDB(gang)
        print(('Gang %s set to level %d xp %d'):format(gang, level, xp))
    end
end, true)