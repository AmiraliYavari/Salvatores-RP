ESX = exports['essentialmode']:getSharedObject()

TriggerEvent('es:addAdminCommand', 'register', 10, function(source, args, user)
    if tonumber(args[1]) then
        if GetPlayerName(args[1]) then
            TriggerClientEvent("s_loading:showRegister", args[1], true, true)
        else
            TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Player Mored Nazar Peyda Nashod")
        end
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/register id)" } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "Open A Register Menu For Player", params = { { name = "ID", help = "Player The ID" } } })

local function checkAlphanumeric(str)
    return (string.match(str, "%W"))
end

local function checkForNumbers(str)
    return (string.match(str, "%d"))
end

local function checkNameFormat(name)
    if not checkAlphanumeric(name) then
        if not checkForNumbers(name) then
            local stringLength = string.len(name)
            if stringLength > 0 and stringLength < Config.MaxNameLength then
                return true
            else
                return false
            end
        else
            return false
        end
    else
        return false
    end
end

ESX.RegisterServerCallback('vms_identity:registerIdentity', function(source, cb, data)
    if not checkNameFormat(data.firstname) then
        return TriggerClientEvent('esx:showNotification', source, 'Invalid Format Of <b>First Name</b>')
    end
    if not checkNameFormat(data.lastname) then
        return TriggerClientEvent('esx:showNotification', source, 'Invalid Format Of <b>Last Name</b>')
    end
    cb(true)
end)

ESX.RegisterServerCallback('getSkin', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = xPlayer.identifier
    MySQL.Async.fetchScalar('SELECT skin FROM users WHERE identifier = @identifier', { ['@identifier'] = identifier },
        function(result)
            if result ~= nil and #result > 2 then
                cb(true)
            else
                cb(false)
            end
        end)
end)
