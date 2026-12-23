local ESX = exports['essentialmode']:getSharedObject()

local Comserv = {}
local function SaveComserv(identifier, data)
	MySQL.update('UPDATE users SET comserv = ? WHERE identifier = ?', { data and json.encode(data) or nil, identifier })
end

TriggerEvent('es:addAdminCommand', 'cs', 3, function(source, args)
	if args[1] then
		if tonumber(args[1]) then
			local target = ESX.GetPlayerFromId(tonumber(args[1]))
			if target then
				TriggerClientEvent('s_comserv:openOffenseMenu', source, target.identifier)
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Player Mored Nazar Peyda Nashod")
			end
		else
			TriggerClientEvent('s_comserv:openOffenseMenu', source, args[1])
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/cs id or steamhex)' } })
	end
end)

TriggerEvent('es:addAdminCommand', 'uncs', 13, function(source, args)
	if tonumber(args[1]) then
		local target = ESX.GetPlayerFromId(tonumber(args[1]))
		local targetid = tonumber(args[1])
		if target then
			local jail = Comserv[targetid]
			if jail then
				local am = Comserv[targetid].Amount
				local re = Comserv[targetid].Reason
				Comserv[targetid] = nil
				SaveComserv(target.identifier, nil)
				TriggerClientEvent('s_comserv:finishCommunityService', targetid)
				ESX.AdminAlarm('^0Player ^2'..GetPlayerName(targetid)..'('..targetid..') ^0Tavasot Admin ^1'..GetPlayerName(source)..'^0 UnComserv Shod')
				exports["DiscordLogs"]:CreateLog({
					category = "comserv",
					title = "Comserv Player",
					action = "UnCs",
					color = "luminousvividpink",
					players = {
						{ id = source,        role = "Admin" },
						{ id = targetid, role = "Player" },
					},
					info = {
						{ name = "----- Comserv Info Old Uncs -----" },
						{ name = "Dalil",                            value = re },
						{ name = "Amount",                           value = am },
					},
				})
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Player Mored Nazar Ba Movafaghiyat ^3UnCs^0 Shod")
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Player Mored Nazar Dakhel Comserv Nist")
			end
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Player Mored Nazar Peyda Nashod")
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/uncs id)' } })
	end
end)

RegisterNetEvent('s_comserv:RegisterOffense', function(identifier, reason, count, notify)
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	if not xPlayer or xPlayer.permission_level < 1 then return end
	if type(identifier) ~= 'string' then return end
	if type(reason) ~= 'string' or #reason > 50 then return end
	if type(count) ~= 'number' or count < 1 or count > 1000 then return end
	if type(notify) ~= 'boolean' then notify = false end
	if not ESX.DoesSteamHexExist(identifier) then
		TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 }, " Steam Vared Shode Eshtebah Ast")
		return
	end
	local xTarget = ESX.GetPlayerFromIdentifier(identifier)
	local Name = xTarget and GetPlayerName(xTarget.source) or identifier
	local xID = xTarget and xTarget.source or identifier
	if xTarget then
		local id = xTarget.source
		local jail = Comserv[id] or { Amount = 0, Reason = "" }
		jail.Amount = jail.Amount + count
		jail.Reason = jail.Reason .. " | " .. reason
		Comserv[id] = jail
		SaveComserv(xTarget.identifier, jail)
		TriggerClientEvent('s_comserv:inCommunityService', id, jail.Amount, jail.Reason)
	else
		MySQL.scalar('SELECT comserv FROM users WHERE identifier = ?', { identifier }, function(result)
			if result then
				local data = json.decode(result)
				if data then
					count = data.Amount + count
					reason = data.Reason .. ' | ' .. reason
				end
			end
			SaveComserv(identifier, {
				Amount = count,
				Reason = reason
			})
		end)
	end
	TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 }, " Player Mored Nazar Ba Movafaghiyat ^3Comserv^0 Shod")
	SendLog(src, xID, reason, count)
	ESX.AdminAlarm('^0Player ^2'..Name..' ^0Tavasot Admin ^1'..GetPlayerName(src)..'^0 Comserv Shod Be Dalil '..reason..' | x'..count)
	if notify then
		TriggerClientEvent('chat:addMessage', -1, {
			template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 131, 0, 0.4); border-radius: 3px;"><i class="fas fa-exclamation-triangle"></i> [Punishment]<br>{0}</div>',
			args = { '^1' .. Name .. '^0 Be Elate ^2' .. reason .. ' ^0Be Anjam Tedad ^2' .. count .. ' ^0Community Service Mahkum Shod' }
		})
	end
end)

RegisterNetEvent('s_comserv:completeService', function()
	-- if not ESX.isValidToken(token) then return TriggerClientEvent('esx:showNotification', src, 'Ha !?') end
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	local jail = Comserv[src]
	if not jail then
		TriggerClientEvent('esx:showNotification', src, 'Meshkle Pish Amade Lotfan Be Admin Gozaresh Dahid')
		return
	end
	jail.Amount = jail.Amount - 1
	if jail.Amount == 0 then
		Comserv[src] = nil
		SaveComserv(xPlayer.identifier, nil)
		TriggerClientEvent('s_comserv:finishCommunityService', src)
	end
end)

RegisterNetEvent('s_comserv:checkIfSentenced', function()
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	if xPlayer then
		MySQL.scalar('SELECT comserv FROM users WHERE identifier = ?', { xPlayer.identifier }, function(result)
			if result then
				local data = json.decode(result)
				if data then
					Comserv[src] = data
					TriggerClientEvent('s_comserv:inCommunityService', src, data.Amount, data.Reason)
				end
			end
		end)
	end
end)

AddEventHandler('esx:playerDropped', function(source, xPlayer)
	local jail = Comserv[source]
	if not jail then return end
	SaveComserv(xPlayer.identifier, jail)
	Comserv[source] = nil
end)

ESX.RegisterServerCallback('s_comserv:IsCommunityService', function(source, cb)
	if Comserv[source] then
		cb(false)
	else
		cb(true)
	end
end)

ESX.RegisterServerCallback('s_comserv:hi', function(source, cb)
	cb(true)
end)

function SendLog(source, target, reason, amount)
	local xPlayer = ESX.GetPlayerFromId(target)
	if xPlayer then
		exports["DiscordLogs"]:CreateLog({
			category = "comserv",
			title = "Comserv Player",
			action = "Online",
			color = "luminousvividpink",
			players = {
				{ id = source,         role = "Admin" },
				{ id = xPlayer.source, role = "Player" },
			},
			info = {
				{ name = "Dalil",  value = reason },
				{ name = "Amount", value = amount },
			},
		})
	else
		exports["DiscordLogs"]:CreateLog({
			category = "comserv",
			title = "Comserv Player",
			action = "Offline",
			color = "luminousvividpink",
			players = {
				{ id = source, role = "Admin" },
			},
			info = {
				{ name = "SteamHex", value = target },
				{ name = "Dalil",    value = reason },
				{ name = "Amount",   value = amount },
			},
		})
	end
end
