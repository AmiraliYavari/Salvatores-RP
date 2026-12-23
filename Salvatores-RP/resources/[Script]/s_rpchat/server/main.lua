local ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterNetEvent('rpchat:ooc', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        ESX.TriggerClientEvent('sendProximityMessageOOC', players, source, GetPlayerName(source), msg)
    end
end)

RegisterNetEvent('rpchat:s', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        ESX.TriggerClientEvent('sendProximityMessageShout', players, source, GetPlayerName(source), msg)
    end
end)

RegisterNetEvent('mpCommand', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'police' then
        ESX.TriggerClientEvent('sendProximityMessageMP', players, source, msg)
    end
end)

RegisterNetEvent('mpCommand2', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'sheriff' then
        ESX.TriggerClientEvent('sendProximityMessageMP2', players, source, msg)
    end
end)

RegisterNetEvent('mpCommand3', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'ambulance' then
        ESX.TriggerClientEvent('sendProximityMessageMP3', players, source, msg)
    end
end)

RegisterNetEvent('mpCommand4', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'fbi' then
        ESX.TriggerClientEvent('sendProximityMessageMP4', players, source, msg)
    end
end)

RegisterNetEvent('mpCommand5', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'mechanic' then
        ESX.TriggerClientEvent('sendProximityMessageMP5', players, source, msg)
    end
end)

RegisterNetEvent('mpCommand6', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'mt' then
        ESX.TriggerClientEvent('sendProximityMessageMP6', players, source, msg)
    end
end)

RegisterNetEvent('mpCommand7', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'justice' then
        ESX.TriggerClientEvent('sendProximityMessageMP7', players, source, msg)
    end
end)

RegisterNetEvent('mpCommand8', function(token, msg, players)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.job.name == 'army' then
        ESX.TriggerClientEvent('sendProximityMessageMP8', players, source, msg)
    end
end)

local function isOnDuty(job)
    return not job:find("^off")
end

ESX.RegisterServerCallback("rpchat:GetGang", function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local gang = xPlayer.gang.name
    if gang ~= 'nogang' then
        local xPlayers = ESX.GetExtendedPlayers('gang', gang)
        cb(true, xPlayers)
    else
        cb(false)
    end
end)

ESX.RegisterServerCallback("rpchat:GetJob", function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and isOnDuty(xPlayer.job.name) then
		local jobname = xPlayer.job.name
		if ESX.jobs2[jobname] or ESX.BasicJobs[jobname] then
			local xTarget = ESX.GetExtendedPlayers('job', { jobname, "off"..jobname })
            cb(true, xTarget)
		else
			cb(false)
		end
	else
		cb(false)
	end
end)

RegisterCommand('f', function(source, args)
	if not ESX.checkCooldown(source, 'cmdf', 10000) then
		TriggerClientEvent('esx:showNotification', source, 'Spam Nakonid')
		return
	end
    if not args[1] then return end
	local xPlayer = ESX.GetPlayerFromId(source)
	local baseJob = xPlayer.job.name:gsub("^off", "")
	if ESX.jobs3[baseJob] or ESX.BasicJobs[baseJob] then
		local dutyText = isOnDuty(xPlayer.job.name) and " ^5[  ^2On-Duty ^4| ^1" or " ^5[  ^2Off-Duty ^4| ^1"
		local message = table.concat(args, " ")
		local name = xPlayer.fullname
		local grade_label = xPlayer.job.grade_label
		local fullmsg = dutyText .. grade_label .. " ^5]: ^3" .. name .. " ^4(( ^0" .. message .. " ^4))"
        local xTarget = ESX.GetExtendedPlayers('job', { baseJob, "off"..baseJob }, true)
        ESX.TriggerClientEvent('chatMessage', xTarget, "", { 255, 0, 0 }, fullmsg)
	end
end)

local jobs2 = {
    ["police"] = true,
    ["government"] = true,
    ["fbi"] = true,
    ["sheriff"] = true,
    ["ambulance"] = true,
    ["justice"] = true,
    ["army"] = true,
    ["mt"] = true,
}

RegisterCommand("dep", function(source, args)
    if not ESX.checkCooldown(source, 'cmddep', 5000) then
        TriggerClientEvent('esx:showNotification', source, 'Spam Nakonid')
        return
    end
    local xPlayer = ESX.GetPlayerFromId(source)
    local xJob = xPlayer.job.name
    if jobs2[xJob] then
        if xPlayer.job.grade >= 4 then
            if args[1] then
                local name = xPlayer.fullname
                local jobLabel = xPlayer.job.label
                local message = table.concat(args, " ")
                local xPlayers = ESX.GetExtendedPlayers()
                for _, v in pairs(xPlayers) do
                    if ESX.jobs2[v.job.name] then
                        TriggerClientEvent('sendProximityMessageDep', v.source, jobLabel, name, message)
                    end
                end
            else
                TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "^0Shoma Hadeaghal Bayad Yek Kalame Type Konid")
            end
        else
            TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "^0Shoma Dastresi Kafi Braye Estefade Az In Dastor Ra Nadarid")
        end
    end
end, false)