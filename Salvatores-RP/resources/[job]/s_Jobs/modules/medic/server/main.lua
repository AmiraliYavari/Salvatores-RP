RegisterServerEvent('medic:revive')
AddEventHandler('medic:revive', function(target)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.job.name == 'ambulance' and xPlayer.job.grade >= 0 then
		xPlayer.addMoney(math.random(5000, 6000))
		TriggerClientEvent('medic:revive', target, true, false, false, false, false, true)
	else
		print(('esx_ambulancejob: %s attempted to revive!'):format(xPlayer.identifier))
	end
end)

RegisterServerEvent('medic:heal')
AddEventHandler('medic:heal', function(target, type)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.job.name == 'ambulance' and xPlayer.job.grade >= 0 then
		TriggerClientEvent('medic:heal', target, type)
	else
		print(('esx_ambulancejob: %s attempted to heal!'):format(xPlayer.identifier))
	end
end)

ESX.RegisterServerCallback('medic:removeItem', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	local name = xPlayer.fullname
	local oocname = GetPlayerName(source)
	local removed = 'Name Steam : ' .. oocname .. '(' .. source .. ')\nName Ic : ' .. name .. '\n'
	local inventory = xPlayer.GetInventoryServer()
	removed = removed .. 'Removed Items:\n'
	for slot, item in pairs(inventory) do
		if item and item.count and item.count > 0 then
			removed = removed .. ('%s | Slot: %s | Count: %s\n'):format(item.name, tostring(slot), tostring(item.count))
		end
	end
	exports['s_inventory']:ClearInventory(source)
	TriggerEvent('DiscordBot:ToDiscord', 'newlifeambulance', xPlayer.fullname .. '(' .. source .. ')',
		'```css\n' .. removed .. '\n```', 'steam', source, false, false)
	cb(true)
end)

TriggerEvent('es:addAdminCommand', 'revive', 1, function(source, args, user)
	if tonumber(args[1]) then
		if GetPlayerName(tonumber(args[1])) then
			TriggerClientEvent('medic:revive', tonumber(args[1]), true, nil, true)
			TriggerClientEvent('chat:addMessage', source, { args = { "^1SYSTEM", "Shoma Player : ^2" .. GetPlayerName(args[1]) .. " ^0 Ra Revive Kardid " } })
			exports["DiscordLogs"]:CreateLog({
				category = "admincmd",
				title = "Revive Player",
				color = "orange",
				players = {
					{ id = source,            role = "Admin" },
					{ id = tonumber(args[1]), role = "Player" },
				},
			})
			ESX.AdminAlarm("^0Admin ^2" ..GetPlayerName(source)..'('..source ..')'.." ^0Player ^2" ..GetPlayerName(tonumber(args[1]))..'('..tonumber(args[1])..')'.." ^0Ra ^3Revive ^0Dad")
		end
	else
		TriggerClientEvent('medic:revive', source, true, nil, true)
		exports["DiscordLogs"]:CreateLog({
			category = "admincmd",
			title = "Revive Player",
			color = "orange",
			players = {
				{ id = source, role = "Admin" },
			},
		})
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1SYSTEM', 'Insufficient Permissions' } })
end, { help = 'Revive a Player', params = { { name = 'id' } } })

RegisterServerEvent('medic:job:syncAnim')
AddEventHandler('medic:job:syncAnim', function(senderNetId, targetId)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == 'ambulance' then
		TriggerClientEvent('medic:syncAnim', targetId, senderNetId)
	end
end)

ESX.RegisterServerCallback('esx:checkemsstatus', function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(target)
	if xPlayer then
		cb(xPlayer.Injure, xPlayer.IsDead)
	end
end)

ESX.RegisterServerCallback('esx_ambulancejob:getDeathStatus', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		MySQL.scalar('SELECT is_dead FROM users WHERE identifier = @identifier', {
			['@identifier'] = xPlayer.identifier
		}, function(isDead)
			cb(isDead)
		end)
	end
end)

RegisterServerEvent('medic:setDeathState')
AddEventHandler('medic:setDeathState', function(isInjure, isDead)
	local xPlayer = ESX.GetPlayerFromId(source)
	xPlayer.set('Injure', isInjure)
	xPlayer.set('IsDead', isDead)
	-- if isInjure or isDead then
	-- 	MySQL.Sync.execute('UPDATE users SET is_dead = @isDead WHERE identifier = @identifier', {
	-- 		['@identifier'] = xPlayer.identifier,
	-- 		['@isDead'] = 1
	-- 	})
	-- else
	-- 	MySQL.Sync.execute('UPDATE users SET is_dead = @isDead WHERE identifier = @identifier', {
	-- 		['@identifier'] = xPlayer.identifier,
	-- 		['@isDead'] = 0
	-- 	})
	-- end
end)

RegisterServerEvent("GetDiagnosis")
AddEventHandler("GetDiagnosis", function(id)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.job.name == "ambulance" then
		TriggerClientEvent("PassDiagnosis", id, source)
	else
		TriggerClientEvent("esx:showNotification", source, "Shoma Medic Nistid!")
	end
end)

RegisterServerEvent("PassDiagnosis")
AddEventHandler("PassDiagnosis", function(a, b, c, d, e, f, g, id)
	TriggerClientEvent("OpenBodyDamage", source, a, b, c, d, e, f, g)
	TriggerClientEvent("OpenBodyDamage", id, a, b, c, d, e, f, g)
end)

RegisterServerEvent('esx_beds:gethelp')
AddEventHandler('esx_beds:gethelp', function(hospital)
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	local allowed = false
	if not Shared.ambulance.Asghar.Hospitals[hospital].Bed.occupied then
		if xPlayer.money >= Shared.ambulance.Asghar.Price then
			xPlayer.removeMoney(Shared.ambulance.Asghar.Price)
			allowed = true
		else
			TriggerClientEvent('chat:addMessage', src, { args = { '^1[SYSTEM]', 'Shoma Poul Kafi Nadarid' } })
		end
		if allowed then
			TriggerClientEvent('esx_beds:revive', src, hospital)
			Shared.ambulance.Asghar.Hospitals[hospital].Bed.occupied = true
			Wait(Shared.ambulance.Asghar.ReviveTime * 1000)
			Shared.ambulance.Asghar.Hospitals[hospital].Bed.occupied = false
		end
	else
		TriggerClientEvent('chat:addMessage', src,
			{ args = { '^1[SYSTEM]', 'Yek Bimar Dar Hal-e Modava Hast, Sabr Konid' } })
	end
end)

local playersHealing = {}
ESX.RegisterUsableItem('medikit', function(source)
	if not playersHealing[source] then
		local xPlayer = ESX.GetPlayerFromId(source)
		xPlayer.removeInventoryItem('medikit', 1)

		playersHealing[source] = true
		TriggerClientEvent('medic:useItem', source, 'medikit')

		Citizen.Wait(10000)
		playersHealing[source] = nil
	end
end)

ESX.RegisterUsableItem('bandage', function(source)
	if not playersHealing[source] then
		local xPlayer = ESX.GetPlayerFromId(source)
		xPlayer.removeInventoryItem('bandage', 1)

		playersHealing[source] = true
		TriggerClientEvent('medic:useItem', source, 'bandage')

		Citizen.Wait(10000)
		playersHealing[source] = nil
	end
end)

local cooldown = 25 * 60
local playerCooldowns = {}

local function checkCooldown(source)
	local currentTime = os.time()
	if playerCooldowns[source] and currentTime - playerCooldowns[source] < cooldown then
		TriggerClientEvent('esx:showNotification', source, '~r~ Masraft Ziyad Khob Nist')
		return false
	end
	playerCooldowns[source] = currentTime
	return true
end

AddEventHandler('playerDropped', function()
	if playerCooldowns[source] then
		playerCooldowns[source] = nil
	end
end)

local function RegisterItem(itemName)
	ESX.RegisterUsableItem(itemName, function(source)
		local xPlayer = ESX.GetPlayerFromId(source)
		if not checkCooldown(source) then
			return
		end
		if itemName == 'epinephrine' and xPlayer.IsDead then
			return
		end
		if (itemName == 'erythropoietin' or itemName == 'acetaminophen') and (xPlayer.Injure or xPlayer.IsDead) then
			return
		end
		xPlayer.removeInventoryItem(itemName, 1)
		TriggerClientEvent('medic:useItem', source, itemName)
	end)
end

RegisterItem('gelophen')
RegisterItem('acetaminophen')
RegisterItem('erythropoietin')
RegisterItem('epinephrine')
