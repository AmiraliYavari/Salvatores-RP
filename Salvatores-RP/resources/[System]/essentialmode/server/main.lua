local LastSave = {}
local restart = false
login = {}

function GetIds(src)
	local ids = GetPlayerIdentifiers(src)
	local ip = GetPlayerEndpoint(src)
	ids = (ids and ids[1]) and ids or (ip and { "ip:" .. ip } or false)
	ids = ids ~= nil and ids or false
	if ids and #ids > 1 then
		for k, id in ipairs(ids) do
			if string.sub(id, 1, 3) == "ip:" then table.remove(ids, k) end
		end
	end
	return ids
end

AddEventHandler('playerDropped', function(resoan)
	local Source = source
	if ESX.Players[Source] then
		local User = ESX.Players[Source]
		TriggerEvent("esx:playerDropped", Source, User)
		TriggerClientEvent("esx:onPlayerLogout", Source, User)
		login[GetIds(Source)[1]] = nil
		if User.aduty then
			local identifier = User.identifier
			local playTime = os.time() - (timePlay[identifier] and timePlay[identifier].onTime or os.time())
			local time = os.date("!%H:%M:%S", playTime)
			exports["DiscordLogs"]:CreateLog({
				category = "adminaduty",
				title = "Admin Aduty",
				action = "OffDuty(Disconnect)",
				color = "aqua",
				players = {
					{ id = Source, role = "Admin" },
				},
				info = {
					{ name = "Time", value = time },
				},
			})
		end
		MySQL.update('UPDATE users SET `is_dead` = @is_dead, `money` = @money, `bank` = @bank, `status` = @status, `position` = @position WHERE identifier = @identifier',
		{
			['@is_dead']    = (User.Injure or User.IsDead) and 1 or 0,
			['@money']      = User.money,
			['@bank']       = User.bank,
			['@position']   = json.encode(User.coords),
			['@status']     = json.encode(User.status),
			['@identifier'] = User.identifier
		})
		exports["DiscordLogs"]:CreateLog({
			category = "disconnect",
			title = "Disconnect Player To Server",
			color = "red",
			players = {
				{ id = Source, role = "Player" },
			},
			info = {
				{ name = "Resoan",    value = tostring(resoan or "None") },
				{ name = "Ic Name",    value = tostring(User.fullname or "None") },
				{ name = "Cash Money", value = tostring(User.money or 0) },
				{ name = "Bank Money", value = tostring(User.bank or 0) },
				{ name = "Job", value = tostring(User.job.name or "None") },
				{ name = "Gang", value = tostring(User.gang.name or "None") },
				{ name = "Permission", value = tostring(User.permission_level or "None") },
			},
		})
		if LastSave[Source] then
			LastSave[Source] = nil
		end
		ESX.Players[Source] = nil
	end
end)

RegisterServerEvent('playerConnecting')
AddEventHandler('playerConnecting', function(name, setKickReason)
	-- local id
	-- for k, v in ipairs(GetPlayerIdentifiers(source)) do
	-- 	if string.sub(v, 1, string.len("steam:")) == "steam:" then
	-- 		id = v
	-- 		break
	-- 	end
	-- end

	-- if not string.match(name, "^[A-Za-z0-9%._%- ]+$") then
	-- 	setKickReason("Name Steam/VMP Shoma Moshkel Dare (Shamele Charachter Haye Gheyre Mojaz)\n")
	-- 	CancelEvent()
	-- 	return
	-- end

	-- if not id then
	-- 	setKickReason("Unable to find SteamID, please relaunch Vmp with steam open or restart Vmp & Steam if steam is already open")
	-- 	CancelEvent()
	-- 	return
	-- end

	if restart then
		setKickReason("Server DarHale Restart Mibashad Sabor Bashid")
		CancelEvent()
		return
	end
end)

AddEventHandler('esx:PlayerConnectingSuccess', function(source, id)
	login[source] = id
end)

RegisterServerEvent('esx:onPlayerJoined')
AddEventHandler('esx:onPlayerJoined', function()
	local _source = source
	local ids = GetIds(_source)
	Citizen.CreateThread(function()
		local id
		if login[ids[1]] then
			id = login[ids[1]]
			-- print("Loading User Auth License: " .. id)
		else
			for k, v in ipairs(GetPlayerIdentifiers(_source)) do
				if string.sub(v, 1, string.len("steam:")) == "steam:" then
					id = v
					break
				end
			end
		end
		if not id then
			DropPlayer(_source, "Error Loading Character\nError Code: no-identifier-active")
			return
		end
		if ESX.GetPlayerFromIdentifier(id) then
			DropPlayer(_source, "Error Loading Character\nError Code: identifier-active-ingame")
			return
		end
		LoadUser(id, _source)
	end)
end)

AddEventHandler('es:incorrectAmountOfArguments', function(source, wantedArguments, passedArguments, user, command)
	if (source == 0) then
		print("Argument count mismatch (passed " .. passedArguments .. ", wanted " .. wantedArguments .. ")")
	else
		TriggerClientEvent('chat:addMessage', source, {
			args = { "^1SYSTEM", "Incorrect amount of arguments! (" .. passedArguments .. " passed, " .. requiredArguments .. " wanted)" }
		})
	end
end)

AddEventHandler('es:setSessionSetting', function(k, v)
	settings.sessionSettings[k] = v
end)

AddEventHandler('es:getSessionSetting', function(k, cb)
	cb(settings.sessionSettings[k])
end)

-- local firstSpawn = {}
-- RegisterServerEvent('playerSpawn')
-- AddEventHandler('playerSpawn', function()
-- 	local Source = source
-- 	if (firstSpawn[Source] == nil) then
-- 		Citizen.CreateThread(function()
-- 			while ESX.Players[Source] == nil do Wait(0) end
-- 			TriggerEvent("es:firstSpawn", Source, ESX.Players[Source])
-- 			return
-- 		end)
-- 	end
-- end)

AddEventHandler("es:setDefaultSettings", function(tbl)
	for k, v in pairs(tbl) do
		if (settings.defaultSettings[k] ~= nil) then
			settings.defaultSettings[k] = v
		end
	end
	debugMsg("Default settings edited.")
end)

AddEventHandler('chatMessage', function(source, n, message)
	if (startswith(message, settings.defaultSettings.commandDelimeter)) then
		local command_args = stringsplit(message, " ")

		command_args[1] = string.gsub(command_args[1], settings.defaultSettings.commandDelimeter, "")

		local command = commands[command_args[1]]

		if (command) then
			local Source = source
			CancelEvent()
			if (command.perm > 0) then
				if (ESX.Players[source].permission_level >= command.perm or groups[ESX.Players[source].group]:canTarget(command.group)) then
					if (not (command.arguments == #command_args - 1) and command.arguments > -1) then
						TriggerEvent("es:incorrectAmountOfArguments", source, commands[command].arguments, #args, ESX.Players[source])
					else
						command.cmd(source, command_args, ESX.Players[source])
						TriggerEvent("es:adminCommandRan", source, command_args, ESX.Players[source])
						log('User (' ..
							GetPlayerName(Source) ..
							') ran admin command ' ..
							command_args[1] .. ', with parameters: ' .. table.concat(command_args, ' '))
					end
				else
					command.callbackfailed(source, command_args, ESX.Players[source])
					TriggerEvent("es:adminCommandFailed", source, command_args, ESX.Players[source])

					if (type(settings.defaultSettings.permissionDenied) == "string" and not WasEventCanceled()) then
						TriggerClientEvent('chatMessage', source, "", { 0, 0, 0 }, defaultSettings.permissionDenied)
					end

					log('User (' ..
						GetPlayerName(Source) ..
						') tried to execute command without having permission: ' .. command_args[1])
					debugMsg("Non admin (" ..
						GetPlayerName(Source) .. ") attempted to run admin command: " .. command_args[1])
				end
			else
				if (not (command.arguments <= (#command_args - 1)) and command.arguments > -1) then
					TriggerEvent("es:incorrectAmountOfArguments", source, commands[command].arguments, #args, ESX.Players[source])
				else
					command.cmd(source, command_args, ESX.Players[source])
					TriggerEvent("es:userCommandRan", source, command_args)
				end
			end

			TriggerEvent("es:commandRan", source, command_args, ESX.Players[source])
		else
			TriggerEvent('es:invalidCommandHandler', source, command_args, ESX.Players[source])
			if WasEventCanceled() then
				CancelEvent()
			end
		end
	else
		TriggerEvent('es:chatMessage', source, message, ESX.Players[source])
		if WasEventCanceled() then
			CancelEvent()
		end
	end
end)

function addCommand(command, callback, suggestion, arguments)
	commands[command] = {}
	commands[command].perm = 0
	commands[command].group = "user"
	commands[command].cmd = callback
	commands[command].arguments = arguments or -1

	if suggestion then
		if not suggestion.params or not type(suggestion.params) == "table" then suggestion.params = {} end
		if not suggestion.help or not type(suggestion.help) == "string" then suggestion.help = "" end

		commandSuggestions[command] = suggestion
	end

	RegisterCommand(command, function(source, args)
		if ((#args <= commands[command].arguments and #args == commands[command].arguments) or commands[command].arguments == -1) then
			callback(source, args, ESX.Players[source])
		else
			TriggerEvent("es:incorrectAmountOfArguments", source, commands[command].arguments, #args, ESX.Players[source])
		end
	end, false)

	debugMsg("Command added: " .. command)
end

AddEventHandler('es:addCommand', function(command, callback, suggestion, arguments)
	addCommand(command, callback, suggestion, arguments)
end)

function addAdminCommand(command, perm, callback, callbackfailed, suggestion, arguments)
	print(("Command Loaded: %s | Permission Level: %s"):format(command, perm))
	commands[command] = {}
	commands[command].perm = perm
	commands[command].cmd = callback
	commands[command].callbackfailed = callbackfailed
	commands[command].arguments = arguments or -1

	if suggestion then
		if not suggestion.params or not type(suggestion.params) == "table" then suggestion.params = {} end
		if not suggestion.help or not type(suggestion.help) == "string" then suggestion.help = "" end

		AdminCommandsSuggestions[command] = suggestion
	end

	RegisterCommand(command, function(source, args)
		if (source ~= 0) then
			if ESX.Players[source].permission_level >= perm then
				if ESX.Players[source].aduty then
					if ((#args <= commands[command].arguments and #args == commands[command].arguments) or commands[command].arguments == -1) then
						callback(source, args, ESX.Players[source])
					else
						TriggerEvent("es:incorrectAmountOfArguments", source, commands[command].arguments, #args, ESX.Players[source])
					end
				else
					TriggerClientEvent('chat:addMessage', source,
						{ args = { '^1[SYSTEM]', ' ^0Shoma Nemitavanid Dar Halate ^1Off-Duty ^0Az Command Admini Estefade Konid!' } })
				end
			else
				callbackfailed(source, args, ESX.Players[source])
			end
		else
			if ((#args <= commands[command].arguments and #args == commands[command].arguments) or commands[command].arguments == -1) then
				callback(source, args, ESX.Players[source])
			else
				TriggerEvent("es:incorrectAmountOfArguments", source, commands[command].arguments, #args, ESX.Players[source])
			end
		end
	end)

	debugMsg("Admin command added: " .. command .. ", requires permission level: " .. perm)
end

AddEventHandler('es:addAdminCommand', function(command, perm, callback, callbackfailed, suggestion, arguments)
	addAdminCommand(command, perm, callback, callbackfailed, suggestion, arguments)
end)

function addGroupCommand(command, group, callback, callbackfailed, suggestion, arguments)
	commands[command] = {}
	commands[command].perm = math.maxinteger
	commands[command].group = group
	commands[command].cmd = callback
	commands[command].callbackfailed = callbackfailed
	commands[command].arguments = arguments or -1

	if suggestion then
		if not suggestion.params or not type(suggestion.params) == "table" then suggestion.params = {} end
		if not suggestion.help or not type(suggestion.help) == "string" then suggestion.help = "" end

		AdminCommandsSuggestions[command] = suggestion
	end

	RegisterCommand(command, function(source, args)
		if ((#args <= commands[command].arguments and #args == commands[command].arguments) or commands[command].arguments == -1) then
			callback(source, args, ESX.Players[source])
		else
			TriggerEvent("es:incorrectAmountOfArguments", source, commands[command].arguments, #args, ESX.Players[source])
		end
	end, false)

	debugMsg("Group command added: " .. command .. ", requires group: " .. group)
end

AddEventHandler('es:addGroupCommand', function(command, group, callback, callbackfailed, suggestion, arguments)
	addGroupCommand(command, group, callback, callbackfailed, suggestion, arguments)
end)

RegisterServerEvent('updatePositions')
AddEventHandler('updatePositions', function(x, y, z, a)
	if ESX.Players[source] then
		ESX.Players[source].setCoords(x, y, z)
	end
end)

AddEventHandler("esx:addnewplayercar", function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	local plate = ESX.GeneratePlate()
	local vehicleData = {}
	vehicleData.model = GetHashKey('asbo')
	vehicleData.plate = plate
	MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle, type, stored) VALUES (@owner, @plate, @vehicle, @type, @stored)',
	{
		["@owner"] = xPlayer.identifier,
		["@plate"] = plate,
		["@vehicle"] = json.encode(vehicleData),
		["@type"] = "car",
		["@stored"] = 1,

	})
end)

RegisterServerEvent('esx:useItem')
AddEventHandler('esx:useItem', function(itemName, itemData)
	local xPlayer = ESX.GetPlayerFromId(source)
	local count   = xPlayer.getInventoryItem(itemName).count
	if count or count.count > 0 then
		ESX.UseItem(source, itemName, itemData)
	else
		TriggerClientEvent('esx:showNotification', xPlayer.source, 'Meghdar Kafi Braye Use Nadarid')
	end
end)

ESX.RegisterServerCallback('esx:getPlayerData', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then
		return
	end
	cb({
		identifier   = xPlayer.identifier,
		inventory    = xPlayer.inventory,
		job          = xPlayer.job,
		loadout      = xPlayer.loadout,
		lastPosition = xPlayer.coords,
		money        = xPlayer.money
	})
end)

ESX.RegisterServerCallback('esx:getOtherPlayerDataCard', function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(target)
	if not xPlayer then
		TriggerClientEvent('esx:showNotification', source, 'Player Mored Nazar Peyda Nashod')
		return
	end
	local identifier = xPlayer.identifier
	local result     = MySQL.query.await("SELECT firstname, lastname, skin FROM users WHERE identifier = @identifier", {
		['@identifier'] = identifier
	})
	local name1      = result[1].firstname
	local name2      = result[1].lastname
	local sex
	if result[1].skin ~= nil then
		skin = json.decode(result[1].skin)
		local isMale = skin.sex == 0
		if isMale then sex = 'Male' else sex = 'Female' end
	end
	local data = {
		identifier = identifier,
		name       = name1 .. ' ' .. name2,
		money      = xPlayer.money,
		job        = xPlayer.job,
		inventory  = xPlayer.inventory,
		weapons    = xPlayer.loadout,
		gang       = xPlayer.gang.name,
		sex        = sex
	}
	TriggerEvent('esx_status:getStatus', target, 'drunk', function(status)
		if status ~= nil then
			data.drunk = math.floor(status.percent)
		end
	end)

	TriggerEvent('esx_license:getLicenses', target, function(licenses)
		data.licenses = licenses
		cb(data)
	end)
end)

ESX.RegisterServerCallback('esx:nameAvalibity', function(source, cb, firstname, lastname)
    MySQL.scalar('SELECT 1 FROM users WHERE LOWER(firstname) = LOWER(?) AND LOWER(lastname) = LOWER(?) LIMIT 1', { firstname, lastname }, function(result)
        cb(result ~= nil)
    end)
end)

ESX.RegisterServerCallback('esx:removeItem', function(source, cb, itemName, amount)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local Item = xPlayer.getInventoryItem(itemName)
		if Item and Item.count >= amount then
			xPlayer.removeInventoryItem(itemName, amount)
			cb(true)
		else
			cb(false)
		end
	else
		cb(nil)
	end
end)

ESX.RegisterServerCallback('esx:checkemsstatus', function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(target)
	if xPlayer then
		cb(xPlayer.Injure, xPlayer.IsDead)
	end
end)

ESX.RegisterServerCallback('esx:getName', function(source, cb, src)
	local xPlayer = ESX.GetPlayerFromId(src)
	if xPlayer then
		cb(xPlayer.fullname)
	else
		cb('Unknown')
	end
end)

ESX.RegisterServerCallback('esx:checkName', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		cb(xPlayer.fullname)
	else
		cb('NIL')
	end
end)

ESX.RegisterServerCallback('esx:GetPlayerCoords', function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(target)
	if xPlayer then
		cb(GetEntityCoords(GetPlayerPed(tonumber(target))))
	end
end)

ESX.RegisterServerCallback('esx:checkDeath', function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(target)
	if xPlayer then
		cb(xPlayer.IsDead)
	else
		cb(nil)
	end
end)

ESX.RegisterServerCallback('esx:checkInjure', function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(target)
	if xPlayer then
		cb(xPlayer.Injure)
	else
		cb(nil)
	end
end)

ESX.RegisterServerCallback('esx_aduty:getAdminPerm', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		cb(xPlayer.permission_level)
	else
		cb(nil)
	end
end)

ESX.RegisterServerCallback('esx_aduty:checkAduty', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.permission_level >= 1 then
		cb(xPlayer.get('aduty'))
	else
		cb(false)
	end
end)

ESX.RegisterServerCallback('esx_aduty:checkAdmin', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.permission_level >= 1 then
		cb(true)
	else
		cb(false)
	end
end)

ESX.RegisterServerCallback('esx_aduty:getadminsinfo', function(source, cb)
	local Me = ESX.GetPlayerFromId(source)
	if Me.permission_level > 0 then
		local xPlayers = ESX.GetPlayers()
		local players  = {}
		local adminha  = 0
		for i = 1, #xPlayers, 1 do
			local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
			local vaziat = xPlayer.get('aduty')
			if tonumber(xPlayer.permission_level) >= 1 then
				local perm = Ranks[tonumber(xPlayer.permission_level)] or tostring(xPlayer.permission_level)
				local yyy = vaziat and "OnDuty" or "OffDuty"
				adminha = adminha + 1
				table.insert(players, {
					source = xPlayer.source,
					name   = tostring(GetPlayerName(xPlayers[i])),
					perm   = perm,
					vaziat = yyy
				})
			end
		end
		cb(players, adminha)
	else
		TriggerClientEvent("esx:showNotification", source, "Shoma Admin Nistid")
	end
end)

RegisterNetEvent('esx:DeleteEntity')
AddEventHandler('esx:DeleteEntity', function(token, net)
    if not ESX.isValidToken(token) then return end
    if tonumber(net) then
        local entity = NetworkGetEntityFromNetworkId(net)
        if DoesEntityExist(entity) then
            DeleteEntity(entity)
        end
    end
end)

AddEventHandler("s_Admin:getPlayerVehicles", function(src, identifier)
	local result = MySQL.query.await("SELECT * FROM owned_vehicles WHERE owner = @id", { ['@id'] = identifier })
	if not result or #result == 0 then
		return TriggerClientEvent('chat:addMessage', src, { args = { '^1[SYSTEM]', 'Hich Vehicle Peyda Nashod' } })
	end
	local vehicles = {}
	for _, v in pairs(result) do
		local vehData = json.decode(v.vehicle)
		table.insert(vehicles, {
			plate = v.plate,
			model = vehData.model,
			impounded = v.stored,
			garage = v.parking,
			vehdata = vehData
		})
	end
	TriggerClientEvent("s_Admin:openVehicleAdminMenu", src, vehicles)
end)

RegisterServerEvent("s_Admin:editVehicle")
AddEventHandler("s_Admin:editVehicle", function(action, plate, status)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then return end
	if action == 'impound' then
		if xPlayer.permission_level < 15 then return end
		local impoundValue
		if status == 'Y' then
			impoundValue = 1
		elseif status == 'N' then
			impoundValue = 0
		else
			impoundValue = tonumber(status)
			if not impoundValue then return end
		end
		MySQL.update("UPDATE owned_vehicles SET stored = @imp WHERE plate = @plate", {
			['@imp'] = impoundValue,
			['@plate'] = plate
		})
		exports["DiscordLogs"]:CreateLog({
			category = "admincmdhr",
			title = "Vehicle System",
			action = "Change Impound",
			color = "aqua",
			players = {
				{ id = source, role = "Admin" },
			},
			info = {
				{ name = "Plate",        value = plate },
				{ name = "impoundValue", value = impoundValue },
			},
		})
	elseif action == 'remove' then
		if xPlayer.permission_level < 16 then return end
		MySQL.update("DELETE FROM owned_vehicles WHERE plate = @plate", { ['@plate'] = plate })
		exports["DiscordLogs"]:CreateLog({
			category = "admincmdhr",
			title = "Vehicle System",
			action = "Remove Vehicle",
			color = "aqua",
			players = {
				{ id = source, role = "Admin" },
			},
			info = {
				{ name = "Plate", value = plate },
			},
		})
	end
end)

RegisterServerEvent('s_Admin:settpwcoords')
AddEventHandler('s_Admin:settpwcoords', function(target, coords)
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	if not xPlayer then return end
	if xPlayer.permission_level >= 1 then
		if tonumber(target) and GetPlayerName(tonumber(target)) then
			TriggerClientEvent("s_Admin:tpwaypoint", target, coords)
			TriggerClientEvent("chatMessage", source, "[SYSTEM]", { 3, 190, 1 }, " ^0Shoma Player Ba ^2ID^0 " .. target .. " Ra Be Mekan Mark Shode ^1Teleport^0 Kardid")
		else
			TriggerClientEvent('chat:addMessage', src, { args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
		end
	end
end)

AddEventHandler("txAdmin:events:scheduledRestart", function(eventData)
	local secondsRemaining = eventData.secondsRemaining
	if secondsRemaining == 120 then
		restart = true
		print("^1[RESTART] ^0Kick All Player")
		local xPlayers = ESX.GetExtendedPlayers()
		local TPlayers = #xPlayers
		local delay = 150
		local kicked = 0
		CreateThread(function()
			for i = 1, #xPlayers do
				local xPlayer = xPlayers[i]
				xPlayer.kick("Server Dar Hale Restart Shodan Ast Lotfan VMP Khod Ra Bebandid Va Baz Konid Mamnun Az Saburitoon")
				kicked = kicked + 1
				if kicked >= TPlayers then
					break
				end
				Wait(delay)
			end
		end)
	end
end)

RegisterServerEvent('sl:saveme')
AddEventHandler('sl:saveme', function(token)
	if not ESX.isValidToken(token) then return end
	local src = source
	local current = os.time()
	if ESX.Players[src] then
		if LastSave[src] == nil or (current - LastSave[src]) >= 240 then
			LastSave[src] = current
			exports['s_inventory']:SaveInventory(src)
			MySQL.update('UPDATE users SET `money` = @money, `bank` = @bank, `position` = @position WHERE identifier = @identifier',
			{
				['@money']      = ESX.Players[src].money,
				['@bank']       = ESX.Players[src].bank,
				['@position']   = json.encode(ESX.Players[src].coords),
				-- ['@loadout']    = json.encode(ESX.Players[src].loadout),
				['@identifier'] = ESX.Players[src].identifier
			})
		end
	end
end)
