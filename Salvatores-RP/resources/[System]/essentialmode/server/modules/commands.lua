AdminPlayers = {}

Ranks = {
	[1] = "Helper",
	[2] = "Senior Helper",
	[3] = "Head Helper",
	[4] = "Supporter",
	[5] = "Senior Supporter",
	[6] = "Head Supporter",
	[7] = "Admin",
	[8] = "Senior Admin",
	[9] = "Head Admin",
	[10] = "Server Director",
	[11] = "Executive",
	[12] = "Moderator",
	[13] = "Supervisor",
	[14] = "Content Manger",
	[15] = "Administrator",
	[16] = "Manager",
	[17] = "Game Master",
}

timePlay = {}

RegisterCommand('addcar', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.permission_level >= 17 then
		if xPlayer.get('aduty') then
			if tonumber(args[1]) then
				local newOwner = tonumber(args[1])
				local plate = args[2]
				if GetPlayerName(newOwner) then
					TriggerClientEvent('addDonationCar', source, newOwner, plate)
					exports["DiscordLogs"]:CreateLog({
						category = "admincmdhr",
						title = "Add Player Car",
						color = "yellow",
						players = {
							{ id = source,   role = "Admin" },
							{ id = newOwner, role = "Player" },
						},
					})
				else
					TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
						" ^0Player Mored Nazar Peyda Nashod Nist")
				end
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', "Lotfan ID ya Name Sahebe Mashin Ro befrestid!" } })
			end
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
				" ^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid!")
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
	end
end)

TriggerEvent('es:addAdminCommand', 'addcargang', 17, function(source, args, user)
	if args[1] and ESX.DoesGangExist(args[1], 1) then
		local plate = nil
		TriggerClientEvent('addGangCar', source, args[1], plate)
		exports["DiscordLogs"]:CreateLog({
			category = "admincmdhr",
			title = "Add Gang Car",
			color = "yellow",
			players = {
				{ id = source, role = "Admin" },
			},
			info = {
				{ name = "GangName", value = args[1] },
			},
		})
	else
		TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
			" ^0Gang Mored Nazar Peyda Nashod")
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "Add Car For Gang", params = { { name = "Gang", help = "Name Gang" } } })


TriggerEvent('es:addAdminCommand', 'changeplate', 17, function(source, args, user)
	if args then
		local Plate = table.concat(args, " ")
		TriggerClientEvent('ChangeCarPlate', source, Plate)
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', "Lotfan Plake Jadid Mashin Ro Vared Konid!" } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "Avaz Kardane Pelake Mashin", params = { { name = "Plate", help = "Pelake Jadid" } } })

TriggerEvent('es:addAdminCommand', 'openveh', 1, function(source, args, user)
	if args[1] then
		if tonumber(args[1]) then
			local xPlayer2 = ESX.GetPlayerFromId(args[1])
			if GetPlayerName(args[1]) then
				TriggerEvent("s_Admin:getPlayerVehicles", source, xPlayer2.identifier)
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
					" Player Mored Nazar Peyda Nashod")
			end
		else
			TriggerEvent("s_Admin:getPlayerVehicles", source, args[1])
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', "Shoma Dar Ghesmat Aval SteamHex Ya ID Ya Esm Gang Vared Nakardid" } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "Open Get Player Vehicles", params = { { name = "ID", help = _U('id_param') } } })

TriggerEvent('es:addAdminCommand', 'tp', 1, function(source, args, user)
	for i = 1, #args do
		args[i] = args[i]:gsub(",", "")
	end

	local x = tonumber(args[1])
	local y = tonumber(args[2])
	local z = tonumber(args[3])

	if x and y and z then
		TriggerClientEvent('esx:teleport', source, { x = x, y = y, z = z })
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', "Invalid coordinates!" } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, {
	help = "Teleport To Coords",
	params = {
		{ name = "x", help = "X Coords" },
		{ name = "y", help = "Y Coords" },
		{ name = "z", help = "Z Coords" }
	}
})

TriggerEvent('es:addAdminCommand', 'setjob', 8, function(source, args, user)
		local xPlayer2 = ESX.GetPlayerFromId(source)
		if tonumber(args[1]) and args[2] and tonumber(args[3]) then
			if ESX.DoesJobExist(args[2], tonumber(args[3])) then
				local xPlayer = ESX.GetPlayerFromId(tonumber(args[1]))
				if xPlayer then
					if tonumber(args[3]) == exports['s_society']:GetMaxGrade(args[2]) and args[2] ~= 'nojob' then
						if (xPlayer2.permission_level < 15) and (not ESX.FactionA[xPlayer2.identifier]) then
							TriggerClientEvent('chat:addMessage', source, {
								args = { '^1[SYSTEM]', 'Faghat Owner Mitavanad In Job Ra Setjob Bezanad Ba In Rank' }
							})
							return
						end
					end
					xPlayer.setJob(args[2], tonumber(args[3]))
					ESX.AdminAlarm("^0Admin : ^2"..GetPlayerName(source).."("..source..") ^0 Player : ^2"..GetPlayerName(args[1]).."("..args[1]..") ^0 Ra SetJob : "..args[2].." Ba Rank "..args[3].." Kard")
					exports["DiscordLogs"]:CreateLog({
						category = "admincmdhr",
						title = "SetJob Player",
						color = "navy",
						players = {
							{ id = source,            role = "Admin" },
							{ id = tonumber(args[1]), role = "Player" },
						},
						info = {
							{ name = "JobName", value = args[2] },
							{ name = "JobRank", value = args[3] },
						},
					})
				else
					TriggerClientEvent('chat:addMessage', source,
						{ args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
				end
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', 'Job Ba In Grade Vojud Nadard' } })
			end
		else
			TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Invalid Usage' } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
	end,
	{ help = 'SetJob For Player', params = { { name = "id", help = _U('id_param') }, { name = "job", help = 'Job Name' }, { name = "grade", help = 'Grade' } } })


TriggerEvent('es:addAdminCommand', 'setgang', 8, function(source, args, user)
		if tonumber(args[1]) and args[2] and tonumber(args[3]) then
			if ESX.DoesGangExist(args[2], tonumber(args[3])) then
				local xPlayer = ESX.GetPlayerFromId(tonumber(args[1]))
				if xPlayer then
					xPlayer.setGang(args[2], tonumber(args[3]))
					ESX.AdminAlarm("^0Admin : ^2"..GetPlayerName(source).."("..source..") ^0 Player : ^2"..GetPlayerName(args[1]).."("..args[1]..") ^0 Ra SetGang : "..args[2].." Ba Rank "..args[3].." Kard")
					exports["DiscordLogs"]:CreateLog({
						category = "admincmdhr",
						title = "SetGang Player",
						color = "navy",
						players = {
							{ id = source,            role = "Admin" },
							{ id = tonumber(args[1]), role = "Player" },
						},
						info = {
							{ name = "GangName", value = args[2] },
							{ name = "GangRank", value = args[3] },
						},
					})
				else
					TriggerClientEvent('chat:addMessage', source,
						{ args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
				end
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', 'Gang Ba In Grade Vojud Nadard' } })
			end
		else
			TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Invalid Usage' } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
	end, { help = 'SetGang For Player', params = { { name = "id", help = _U('id_param') }, { name = "gang", help = 'Gang Name' }, { name = "grade", help = 'Grade' } } })

TriggerEvent('es:addAdminCommand', 'loadipl', 17, function(source, args, user)
	TriggerClientEvent('esx:loadIPL', -1, args[1])
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'load IPL' })


TriggerEvent('es:addAdminCommand', 'unloadipl', 17, function(source, args, user)
	TriggerClientEvent('esx:unloadIPL', -1, args[1])
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Unload IPL' })


TriggerEvent('es:addAdminCommand', 'dvall', 17, function(source, args, user)
	TriggerClientEvent('esx:DeleteAllVehicle', -1)
	ESX.AdminAlarm("^0Tamam Mashin Ha Tavasot ^2" .. GetPlayerName(source) .. " ^0Delete Shodan")
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficient Permissions" } })
end, { help = "Delete All Vehicles" })


TriggerEvent('es:addAdminCommand', 'dvall2', 13, function(source, args, user)
	TriggerClientEvent('esx:showNotification', -1, "~h~Mashin Haye Bisar Neshin Ta ~r~1 Min ~w~Digar Delete Mishavand!")
	Wait(30000)
	TriggerClientEvent('esx:showNotification', -1, "~h~Mashin Haye Bisar Neshin Ta ~r~30s ~w~Digar Delete Mishavand!")
	Wait(10000)
	TriggerClientEvent('esx:showNotification', -1, "~h~Mashin Haye Bisar Neshin Ta ~r~20s ~w~Digar Delete Mishavand!")
	Wait(10000)
	TriggerClientEvent('esx:showNotification', -1, "~h~Mashin Haye Bisar Neshin Ta ~r~10s ~w~Digar Delete Mishavand!")
	Wait(7000)
	TriggerClientEvent('esx:showNotification', -1, "~h~Mashin Haye Bisar Neshin Ta ~r~3s ~w~Digar Delete Mishavand!")
	Wait(1000)
	TriggerClientEvent('esx:showNotification', -1, "~h~Mashin Haye Bisar Neshin Ta ~r~2s ~w~Digar Delete Mishavand!")
	Wait(1000)
	TriggerClientEvent('esx:showNotification', -1, "~h~Mashin Haye Bisar Neshin Ta ~r~1s ~w~Digar Delete Mishavand!")
	Wait(1000)
	TriggerClientEvent('esx:DeleteAllVehicle', -1)
	ESX.AdminAlarm("^0Tamam Mashin Ha Tavasot ^2" .. GetPlayerName(source) .. " ^0Delete Shodan")
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficient Permissions" } })
end, { help = "Delete All Vehicles With Announce" })

TriggerEvent('es:addAdminCommand', 'dv', 1, function(source, args, user)
	if args[1] then
		if (tonumber(args[1]) and GetPlayerName(tonumber(args[1]))) then
			local player = tonumber(args[1])
			ESX.AdminAlarm("^0Admin ^2"..GetPlayerName(source).."("..source..") ^0 Mashin Player ^2"..GetPlayerName(player).."("..player..") ^0Ra ^3Delete ^0Dad")
			TriggerClientEvent('esx:deleteVehicle', player)
			exports["DiscordLogs"]:CreateLog({
				category = "admincmd",
				title = "Dv Car",
				color = "red",
				players = {
					{ id = source, role = "Admin" },
					{ id = player, role = "Player" },
				},
			})
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { "^1[SYSTEM]", "Player Mored Nazar Peyda Nashod" } })
		end
	else
		TriggerClientEvent('esx:deleteVehicle', source)
		exports["DiscordLogs"]:CreateLog({
			category = "admincmd",
			title = "Dv Car",
			color = "red",
			players = {
				{ id = source, role = "Admin" },
			},
		})
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Delete Vehicle' })


TriggerEvent('es:addAdminCommand', 'spawnped', 17, function(source, args, user)
	TriggerClientEvent('esx:spawnPed', source, args[1])
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Spawn Ped', params = { { name = "name", help = 'Name Ped' } } })


TriggerEvent('es:addAdminCommand', 'spawnobject', 17, function(source, args, user)
	TriggerClientEvent('esx:spawnObject', source, args[1])
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Spawn Object', params = { { name = "name", help = 'Name Object' } } })

TriggerEvent('es:addAdminCommand', 'giveitem', 15, function(source, args, user)
		if tonumber(args[1]) and args[2] and tonumber(args[3]) then
			local _source = source
			local xPlayer = ESX.GetPlayerFromId(args[1])
			local item    = args[2]
			local count   = tonumber(args[3])
			if not xPlayer then
				TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
				return
			end
			if string.lower(item) == 'cash' then
                TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Shoma Nmitavanid Cash Add Bedid' } })
                return
            end
			if count ~= 0 and count ~= nil then
				if xPlayer.addInventoryItem(item, count) then
					exports["DiscordLogs"]:CreateLog({
						category = "admincmdhr",
						title = "AddItem Player",
						color = "purple",
						players = {
							{ id = source,            role = "Admin" },
							{ id = tonumber(args[1]), role = "Player" },
						},
						info = {
							{ name = "ItemName", value = item },
							{ name = "Amount",   value = count },
						},
					})
				else
					TriggerClientEvent('esx:showNotification', _source, _U('invalid_item'))
				end
			else
				TriggerClientEvent('esx:showNotification', _source, _U('invalid_amount'))
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/giveitem id name count)" } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Give Item', params = { { name = "id", help = _U('id_param') }, { name = "item", help = 'Item Name' }, { name = "amount", help = 'Amount' } } })

TriggerEvent('es:addCommand', 'clear', function(source, args, user)
	TriggerClientEvent('chat:clear', source)
end, { help = "Clear The Chat" })

TriggerEvent('es:addAdminCommand', 'clearall', 10, function(source, args, user)
	TriggerClientEvent('chat:clear', -1)
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficienct Permissions" } })
end, { help = "Clear All Chat" })


TriggerEvent('es:addAdminCommand', 'noclip', 1, function(source, args, user)
	TriggerClientEvent("s_Admin:ToggleNoclip", source)
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficienct Permissions" } })
end, { help = "Enable or Disable Noclip" })


local frozencmd = {}
TriggerEvent('es:addAdminCommand', 'freeze', 1, function(source, args, user)
	local targetId = tonumber(args[1])
	if targetId and GetPlayerName(targetId) then
		frozencmd[targetId] = not frozencmd[targetId]

		TriggerClientEvent('es_admin:freezePlayer', targetId, frozencmd[targetId])

		local state = frozencmd[targetId] and "Frozen" or "Unfrozen"

		TriggerClientEvent('chat:addMessage', targetId,
			{ args = { "^1[SYSTEM]", "Shoma " .. state .. " Shodid Tavasot ^2" .. GetPlayerName(source) } })
		TriggerClientEvent('chat:addMessage', source,
			{ args = { "^1[SYSTEM]", "Player ^2" .. GetPlayerName(targetId) .. "^0 Has Been " .. state } })

		exports["DiscordLogs"]:CreateLog({
			category = "admincmd",
			title = "Freeze/Unfreeze Player",
			color = "darkorange",
			players = {
				{ id = source,   role = "Admin" },
				{ id = targetId, role = "Player" },
			},
		})
	else
		TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Player Mored Nazar Peyda Nashod" } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficient Permissions" } })
end, { help = "Freeze Or Unfreeze A User", params = { { name = "ID", help = _U('id_param') } } })


TriggerEvent('es:addAdminCommand', 'goto', 1, function(source, args, user)
	local targetId = tonumber(args[1])
	if tonumber(targetId) and GetPlayerName(tonumber(targetId)) then
		local xPlayer = ESX.GetPlayerFromId(targetId)

		TriggerClientEvent('es_admin:teleportUser', source, xPlayer.coords.x, xPlayer.coords.y, xPlayer.coords.z)
		TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Teleported To Player ^2" .. GetPlayerName(targetId) } })
	else
		TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Player Mored Nazar Peyda Nashod" } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficient Permissions" } })
end, { help = "Teleport To A User", params = { { name = "ID", help = _U('id_param') } } })


TriggerEvent("es:addAdminCommand", "bring", 1, function(source, args, user)
	if tonumber(args[1]) then
		local Target = tonumber(args[1])
		if GetPlayerName(Target) then
			if source ~= Target then
				local coords = GetEntityCoords(GetPlayerPed(source))
				TriggerClientEvent('es_admin:teleportUser', Target, coords.x, coords.y, coords.z)
				TriggerClientEvent("chatMessage", Target, "[SYSTEM]", { 255, 0, 0 }, "^0Shoma Bring Shodid Tavasot Admin ^2" .. GetPlayerName(source))
				TriggerClientEvent("chatMessage", source, "[SYSTEM]", { 255, 0, 0 }, "^0Shoma Player ^2" .. GetPlayerName(Target) .. "^0 Ra Bring Kardid")
			else
				TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Shoma Nmitavanid Khod Ra Bring Dahid' } })
			end
		else
			TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/bring id)' } })
	end
end, function(source, args, user)
	TriggerClientEvent("chat:addMessage", source, { args = { "^1SYSTEM", "Insufficient Permissions" } })
end, { help = "Bring The Player", params = { { name = "ID", help = _U('id_param') } } })


TriggerEvent('es:addAdminCommand', 'slay', 1, function(source, args, user)
	local targetId = tonumber(args[1])
	if (tonumber(targetId) and GetPlayerName(tonumber(targetId))) then
		TriggerClientEvent('es_admin:kill', targetId)
		TriggerClientEvent('chat:addMessage', targetId,
			{ args = { "^1[SYSTEM]", "You Have Been Killed By ^2" .. GetPlayerName(source) } })
		TriggerClientEvent('chat:addMessage', source,
			{ args = { "^1[SYSTEM]", "Player ^2" .. GetPlayerName(targetId) .. "^0 Has Been Killed" } })
		exports["DiscordLogs"]:CreateLog({
			category = "admincmd",
			title = "Slay Player",
			color = "darkorange",
			players = {
				{ id = source,            role = "Admin" },
				{ id = tonumber(args[1]), role = "Player" },
			},
		})
	else
		TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Player Mored Nazar Peyda Nashod" } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficient Permissions" } })
end, { help = "Slay A User", params = { { name = "ID", help = _U('id_param') } } })


TriggerEvent('es:addAdminCommand', 'fix', 2, function(source, args, user)
	if tonumber(args[1]) then
		if GetPlayerName(tonumber(args[1])) then
			local player = tonumber(args[1])
			TriggerClientEvent('es_admin:repair', player)
			ESX.AdminAlarm("^0Admin ^2"..GetPlayerName(source)..'('..source..')'.." ^0Player ^2"..GetPlayerName(player)..'('..player..')'.." ^0Ra ^3Fix ^0Dad")
			exports["DiscordLogs"]:CreateLog({
				category = "admincmd",
				title = "FixCar Player",
				color = "darkvividpink",
				players = {
					{ id = source, role = "Admin" },
					{ id = player, role = "Player" },
				},
			})
		else
			TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Player Mored Nazar Peyda Nashod" } })
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/fix id)' } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficient Permissions" } })
end, { help = "Repair A Car", params = { { name = "ID", help = _U('id_param') } } })

TriggerEvent('es:addAdminCommand', 'flip', 3, function(source, args, user)
	if tonumber(args[1]) then
		if GetPlayerName(tonumber(args[1])) then
			local player = tonumber(args[1])
			TriggerClientEvent('es_admin:flip', player)
			exports["DiscordLogs"]:CreateLog({
				category = "admincmd",
				title = "FlipCar Player",
				color = "darkblue",
				players = {
					{ id = source, role = "Admin" },
					{ id = player, role = "Player" },
				},
			})
		else
			TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Player Mored Nazar Peyda Nashod" } })
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/flip id)' } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficient Permissions" } })
end, { help = "Flip A Car", params = { { name = "ID", help = _U('id_param') } } })

TriggerEvent('es:addAdminCommand', 'reviveall', 15, function(source, args, user)
	TriggerClientEvent('medic:revive', -1)
	ESX.AdminAlarm("^0Tamam Player Ha Tavasot ^2"..GetPlayerName(source).." ^0Revive Shodan")
	exports["DiscordLogs"]:CreateLog({
		category = "admincmdhr",
		title = "Revive All Player",
		color = "purple",
		players = {
			{ id = source, role = "Admin" },
		},
	})
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Revive All Players' })

TriggerEvent('es:addAdminCommand', 'rewardall', 17, function(source, args, user)
	local xPlayers = ESX.GetPlayers()
	for i = 1, #xPlayers, 1 do
		local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
		xPlayer.addMoney(tonumber(args[1]))
		TriggerClientEvent('esx:showNotification', xPlayer.source, 'Shoma $' .. args[1] .. ' Jayze Daryaft Kardid')
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Jayze Dadan Be Hame Playerha' })

TriggerEvent('es:addAdminCommand', 'healall', 17, function(source, args, user)
	TriggerClientEvent('esx_basicneeds:healPlayer', -1)
	ESX.AdminAlarm("^0Tamam Player Ha Tavasot ^2"..GetPlayerName(source).." ^0Heal Shodan")
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Heal All Player' })

local ncz = false
TriggerEvent('es:addAdminCommand', 'ncz', 17, function(source, args, user)
	ncz = not ncz
	TriggerClientEvent('es:ncz', -1, ncz)
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Disable Fireing in All City' })


RegisterCommand('aa2', function(source, args, user)
	local xPlayers = ESX.GetPlayerFromId(source)
	if xPlayers.permission_level >= 17 then
		if xPlayers.aduty then
			xPlayers.set('aduty', false)
			TriggerClientEvent('s_Admin:ChangeMenuStatus', source, false)
			TriggerClientEvent("es:AdminOffDuty", source)
		else
			xPlayers.set('aduty', true)
			TriggerClientEvent('s_Admin:ChangeMenuStatus', source, true)
			TriggerClientEvent("es:AdminOnDuty2", source)
		end
	end
end)

RegisterCommand('aduty', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	local identifier = xPlayer.identifier
	if xPlayer.permission_level > 0 then
		if xPlayer.aduty then
			local xPlayers = ESX.GetExtendedPlayers('admin', 1, true)
			ESX.TriggerClientEvent('esx:showNotification', xPlayers, 'Admin <span style="color: red">' .. GetPlayerName(source) .. "</span> Off Duty Shod")
			xPlayer.set('aduty', false)
			TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', ' ^0Shoma ^1OffDuty ^0Shodid' } })
			TriggerClientEvent("es:AdminOffDuty", source)
			TriggerClientEvent('s_Admin:ChangeMenuStatus', source, false)
			ExecuteCommand('add_principal identifier.' .. xPlayer.identifier .. ' group.user')
			local playTime = os.time() - (timePlay[identifier] and timePlay[identifier].onTime or os.time())
			local time = os.date("!%H:%M:%S", playTime)
			exports["DiscordLogs"]:CreateLog({
				category = "adminaduty",
				title = "Admin Aduty",
				action = "OffDuty",
				color = "aqua",
				players = {
					{ id = source, role = "Admin" },
				},
				info = {
					{ name = "Time", value = time },
				},
			})
			timePlay[identifier] = nil
			TriggerEvent("s_Admin:Tag:set", source, false)
		else
			local xPlayers = ESX.GetExtendedPlayers('admin', 1, true)
			ESX.TriggerClientEvent('esx:showNotification', xPlayers, 'Admin <span style="color: green">' .. GetPlayerName(source) .. "</span> On Duty Shod")
			exports["DiscordLogs"]:CreateLog({
				category = "adminaduty",
				title = "Admin Aduty",
				action = "OnDuty",
				color = "aqua",
				players = {
					{ id = source, role = "Admin" },
				},
			})
			ExecuteCommand('add_principal identifier.' .. xPlayer.identifier .. ' group.admin')
			xPlayer.set('aduty', true)
			TriggerClientEvent("es:AdminOnDuty", source)
			TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', ' ^0Shoma ^2OnDuty ^0Shodid' } })
			TriggerClientEvent('esx_basicneeds:healPlayer', source)
			TriggerClientEvent('s_Admin:ChangeMenuStatus', source, true)
			timePlay[identifier] = { source = source, onTime = os.time(), timePlay = 0 }
			TriggerEvent("s_Admin:Tag:set", source, true)
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', ' ^0Insufficient Permissions' } })
	end
end)

AddEventHandler('esx:playerLoaded', function(source)
	Wait(2000)
	-- Not Disocrd
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and (not xPlayer.discord or xPlayer.discord == "") then
		Wait(10000)
		TriggerClientEvent('chat:addMessage', source, {
			args = { '^1[SYSTEM]', '^0Discord Shoma Peyda Nashod Letfan VMP Khod Ra Be Discord Vasl Konid!' }
		})
	end
end)

RegisterCommand('pskin', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.get('allowskin') then
		xPlayer.set('allowskin', false)
		TriggerClientEvent('esx_skin:openSaveableMenu', source)
	else
		TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }," ^0Admin Be Shoma Ejaze In Kar Ra Nadade Ast")
	end
end, false)

TriggerEvent('es:addAdminCommand', 'alskin', 4, function(source, args, user)
	if tonumber(args[1]) then
		local xTarget = ESX.GetPlayerFromId(tonumber(args[1]))
		if xTarget then
			xTarget.set('allowskin', true)
			TriggerClientEvent('chatMessage', args[1], "[SYSTEM]", { 255, 0, 0 },
				" ^3Admin " .. GetPlayerName(source) .. " Be Shoma Ejaze Change Skin Dad ^1(/pskin)")
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
				" ^1Ejaze Be " .. GetPlayerName(args[1]) .. " Dade Shod")
		else
			TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/alskin id)' } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Give A Clothing Menu', params = { { name = "ID", help = _U('id_param') } } })

TriggerEvent('es:addAdminCommand', 'pm', 1, function(source, args, user)
	if tonumber(args[1]) and args[2] then
		local target = tonumber(args[1])
		if GetPlayerName(target) then
			local message = table.concat(args, " ", 2)
			if source ~= target then
				TriggerClientEvent('chatMessage', target, "(STAFF)->(" .. GetPlayerName(source) .. ")", { 255, 0, 0 }, "^0 " .. message)
				TriggerClientEvent('chatMessage', source, "(STAFF)->(" .. GetPlayerName(source) .. ")", { 255, 0, 0 }, "^0 " .. message)
			else
				TriggerClientEvent('esx:showNotification', source, "Shoma Nmitvanid Be Khod Pm Bedid")
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/pm id matn)' } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Pm The Player', params = { { name = "ID", help = _U('id_param') }, { name = "message", help = 'Matn' } } })

TriggerEvent('es:addAdminCommand', 'setarmor', 9, function(source, args, user)
		if tonumber(args[1]) and tonumber(args[2]) then
			local target = tonumber(args[1])
			local armor = tonumber(args[2])
			if armor <= 100 then
				if GetPlayerName(target) then
					TriggerClientEvent('chatMessage', target, "[SYSTEM]", { 255, 0, 0 }, " ^2" .. GetPlayerName(source) .. " ^0 Armor Shomara Be ^3" .. armor .. " ^0Taghir Dad")
					TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "^0 Shoma Be ^2 " .. GetPlayerName(target) .. " ^0Armor ^3" .. armor .. " ^0Dadid")
					TriggerClientEvent('es_admin:armor', target, armor)
					exports["DiscordLogs"]:CreateLog({
						category = "admincmd",
						title = "SetArmor Player",
						color = "green",
						players = {
							{ id = source,            role = "Admin" },
							{ id = tonumber(args[1]), role = "Player" },
						},
						info = {
							{ name = "Amount Armor", value = armor },
						}
					})
				else
					TriggerClientEvent('chat:addMessage', source,
						{ args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
				end
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', '^0Shoma Nemitavanid Meghdar Armor Ra Bishtar Az 100 Vared Konid' } })
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/setarmor id amount)' } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Set Armor The Player', params = { { name = "ID", help = _U('id_param') }, { name = "armor", help = 'Meghdar Armor' } } })

TriggerEvent('es:addAdminCommand', 'heal', 5, function(source, args, user)
	if tonumber(args[1]) then
		local player = tonumber(args[1])
		if GetPlayerName(player) then
			TriggerClientEvent('esx_basicneeds:healPlayer', player)
			TriggerClientEvent('chatMessage', player, "[SYSTEM]", { 255, 0, 0 },
				"^0Shoma Tavasot ^2" .. GetPlayerName(source) .. " ^0Heal Shodid")
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
				"^0 Shoma be ^2 " .. GetPlayerName(player) .. " ^0Heal Dadid")
			exports["DiscordLogs"]:CreateLog({
				category = "admincmd",
				title = "Heal Player",
				color = "green",
				players = {
					{ id = source,           role = "Admin" },
					{ id = tonumber(player), role = "Player" },
				},
			})
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/heal id)' } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Heal The Player', params = { { name = "ID", help = _U('id_param') } } })

TriggerEvent('es:addAdminCommand', 'kick', 9, function(source, args, user)
		if tonumber(args[1]) and args[2] then
			if GetPlayerName(tonumber(args[1])) then
				local reason = table.concat(args, " ", 2)
				local target = ESX.GetPlayerFromId(tonumber(args[1]))
				ESX.AdminAlarm("^0Player ^2"..GetPlayerName(tonumber(args[1])).." ^0Tavasote Admin ^2"..GetPlayerName(source).." ^0Be Dalile ^3"..reason.." ^0Kick Shod")
				exports["DiscordLogs"]:CreateLog({
					category = "kick",
					title = "Kick Player To Server",
					color = "red",
					players = {
						{ id = source,            role = "Admin" },
						{ id = tonumber(args[1]), role = "Player" },
					},
					info = {
						{ name = "Dalil", value = reason },
					},
				})
				Wait(1000)
				target.kick("[KICK]: Shoma Tavasote Admin " ..
					GetPlayerName(source) .. " Kick Shodid Be Dalil: " .. reason)
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/kick id dalil)' } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Kick The Player', params = { { name = "ID", help = _U('id_param') }, { name = "resean", help = 'Dalil' } } })

TriggerEvent('es:addAdminCommand', 'announce', 13, function(source, args, user)
		local msg = table.concat(args, " ")
		if msg and msg ~= "" and msg ~= " " then
			TriggerClientEvent('chat:addMessage', -1, {
				template =
				'<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 0, 0, 0.4); border-radius: 3px;"><i class="far fa-newspaper"></i> Announcement:<br>  {1}</div>',
				args = { GetPlayerName(source), msg }
			})
			exports["DiscordLogs"]:CreateLog({
				category = "admincmd",
				title = "Announce Log",
				color = "darkred",
				players = {
					{ id = source, role = "Admin" },
				},
				info = {
					{ name = "Text", value = msg },
				},
			})
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/announce matn)' } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "Announce A Message To The All Player", params = { { name = "announcement", help = "The Message To Announce" } } })

TriggerEvent('es:addAdminCommand', 'setworld', 4, function(source, args, user)
		if tonumber(args[1]) and tonumber(args[2]) then
			local target = tonumber(args[1])
			local world = tonumber(args[2])
			if GetPlayerName(target) then
				SetPlayerRoutingBucket(target, world)
				SetRoutingBucketEntityLockdownMode(world, 'inactive')
				TriggerClientEvent('chat:addMessage', target,
					{ args = { '^1[SYSTEM]', '^0World Shoma Tavasot Admin Be World ' .. world .. ' Taghir Peyda Kard' } })
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', '^0Shoma World Player Ra Be World ' .. world .. ' Taghir Dadid' } })
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/setworld id worldid)' } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Change World The Player', params = { { name = "ID", help = 'The ID Of The Player' }, { name = "World", help = 'World ID' } } })

TriggerEvent('es:addAdminCommand', 'setworldall', 17, function(source, args, user)
	if tonumber(args[1]) then
		local world = tonumber(args[1])
		for _, playerId in ipairs(GetPlayers()) do
			SetPlayerRoutingBucket(playerId, world)
			SetRoutingBucketEntityLockdownMode(world, 'inactive')
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/setworldall worldid)' } })
	end
end, function(source, args, user)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = 'Change World All Player', params = { { name = "World", help = 'World ID' } } })

TriggerEvent('es:addAdminCommand', 'az', 1, function(source)
	TriggerClientEvent('es_admin:teleportUser', source, -5869.378418, -958.645813, 502.757202)
end, function(source)
	TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "TP To Admin Zone" })

TriggerEvent('es:addAdminCommand', 'fine', 5, function(source, args, user)
		if tonumber(args[1]) and tonumber(args[2]) and args[3] then
			local target = tonumber(args[1])
			local money = tonumber(args[2])
			if GetPlayerName(target) then
				local targetPlayer = ESX.GetPlayerFromId(target)
				local oldmoney = targetPlayer.bank
				local reason = table.concat(args, " ", 3)

				targetPlayer.removeBank(money)
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', " ^0Shoma Az^1 " .. GetPlayerName(target) .. " ^0Mablagh ^2" .. money .. "$ ^0Kam Kardid!" } })
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', " ^0Pool Ghadimi ^3" .. GetPlayerName(target) .. " ^1" .. oldmoney .. "$^0 Poul Jadid ^2" .. targetPlayer.bank .. "$" } })
				TriggerClientEvent('chat:addMessage', -1, {
					template =
					'<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 131, 0, 0.4); border-radius: 3px;"><i class="fas fa-exclamation-triangle"></i> Punishment<br>  {1}</div>',
					args = { GetPlayerName(source), " ^1" .. GetPlayerName(target) .. "^0 Be Elate ^1" .. reason .. "^0 Be Mablaqe ^2$" .. ESX.Math.GroupDigits(money) .. "^0 Jarime Shod" }
				})
				exports["DiscordLogs"]:CreateLog({
					category = "fine",
					title = "Fine Log",
					color = "red",
					players = {
						{ id = source, role = "Admin" },
						{ id = target, role = "Player" },
					},
					info = {
						{ name = "Reason", value = reason },
						{ name = "Money",  value = money },
					},
				})
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', " ^0Player Mored Nazar Peyda Nashod" } })
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/fine id price dalil)' } })
		end
	end, function(source, args, user)
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, { help = "Fine The Player", params = { { name = "ID", help = _U('id_param') }, { name = "Price", help = "Price" }, { name = "Reason", help = "Dalil Jarime" } } })


local AllowAdmin = {
	["steam:11000015ab2cb19"] = true
}

RegisterCommand('setperm', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)

	local isSuperAdmin = function()
		return AllowAdmin[xPlayer.identifier] or false
	end

	local function GetTarget(identifier)
		if string.sub(identifier, 1, 6) == "steam:" or string.sub(identifier, 1, 12) == "licenseauth:" then
			return identifier, true
		else
			return ESX.GetPlayerFromId(tonumber(identifier)), false
		end
	end

	local function Log(target, steamHex, perm)
		exports["DiscordLogs"]:CreateLog({
			category = "admincmdhr",
			title = "SetPerm Player",
			color = "purple",
			players = { { id = source, role = "Admin" } },
			info = {
				{ name = "Permissions",    value = perm },
				{ name = "ID Or SteamHex", value = target or steamHex },
			},
		})
	end

	if isSuperAdmin() then
		if args[1] and tonumber(args[2]) then
			local target, IsSteam = GetTarget(args[1])
			local newPerm = tonumber(args[2])
			if target and not IsSteam then
				target.set('permission_level', newPerm)
				ESX.SetPermission(target.identifier, newPerm)
				TriggerClientEvent('chatMessage', target.source, "^1[SYSTEM]: ^0Permission ^2" .. newPerm .. "^0 Be Shoma Dad Shod")
				Log(target, nil, newPerm)
			elseif target and IsSteam then
				MySQL.Async.execute('UPDATE users SET permission_level = @perm WHERE identifier = @identifier', {
					['@perm'] = newPerm,
					['@identifier'] = target
				}, function(rows)
					if rows > 0 then
						TriggerClientEvent('chatMessage', source, "^1[SYSTEM]: ^0Permission ^2" .. newPerm .. " ^0Dade Shod")
						Log(nil, target, newPerm)
					else
						TriggerClientEvent('chatMessage', source, "^1[SYSTEM]: ^0Player Peyda Nashod")
					end
				end)
			end
		else
			TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '/setperm id rank' } })
		end
	else
		if xPlayer.permission_level >= 15 and xPlayer.get('aduty') then
			if args[1] and tonumber(args[2]) then
				local target, IsSteam = GetTarget(args[1])
				local newPerm = tonumber(args[2])
				local myPerm = tonumber(xPlayer.permission_level)
				if newPerm <= myPerm then
					if target and not IsSteam then
						if source ~= target.source then
							local targetp = tonumber(target.permission_level)
							if targetp < myPerm then
								target.set('permission_level', newPerm)
								ESX.SetPermission(target.identifier, newPerm)
								if newPerm == 0 then
									TriggerClientEvent('chatMessage', source, "^1[SYSTEM]: ^0Player ^2" .. GetPlayerName(target.source) .. " ^1Demote ^0Shod")
									TriggerClientEvent('chatMessage', target.source, "^1[SYSTEM]: ^0Perm Shoma Tavasot ^2" .. GetPlayerName(source) .. " ^1Demote ^0Shod")
								else
									TriggerClientEvent('chatMessage', source, "^1[SYSTEM]: ^0Be ^2" ..GetPlayerName(target.source) .. " ^0Permission ^4" .. (Ranks[newPerm] or newPerm) .. " ^0Dade Shod")
									TriggerClientEvent('chatMessage', target.source, "^1[SYSTEM]: ^0Admin ^2" ..GetPlayerName(source) .. " ^0Be Shoma Permission ^4" .. (Ranks[newPerm] or newPerm) .. " ^0Dad")
								end
								Log(target, nil, newPerm)
							else
								TriggerClientEvent('chat:addMessage', source,
									{ args = { '^1[SYSTEM]', 'Shoma Nmitavanid Perm Bala Tar Az Khod Ra Be Kasi Dahid' } })
							end
						else
							TriggerClientEvent('chat:addMessage', source,
								{ args = { '^1[SYSTEM]', 'Shoma Nmitavanid Be Khodetan Perm Dahid' } })
						end
					elseif target and IsSteam then
						MySQL.Async.fetchAll('SELECT permission_level FROM users WHERE identifier = @identifier', {
							['@identifier'] = target
						}, function(results)
							if results and results[1] then
								local targetp = tonumber(results[1].permission_level)
								if targetp < myPerm then
									ESX.SetPermission(target, newPerm)
									TriggerClientEvent('chatMessage', source, "^1[SYSTEM]: ^0Permission ^2" ..(Ranks[newPerm] or newPerm) .. " ^0Be ^2" .. target .. " ^0Dade Shod")
									Log(nil, target, newPerm)
								else
									TriggerClientEvent('chat:addMessage', source,
										{ args = { '^1[SYSTEM]', 'Shoma Nmitavanid Perm Bala Tar Az Khod Ra Be Kasi Dahid' } })
								end
							else
								TriggerClientEvent('chat:addMessage', source,
									{ args = { '^1[SYSTEM]', 'Player Morod Nazar Peyda Nashod' } })
							end
						end)
					else
						TriggerClientEvent('chat:addMessage', source,
							{ args = { '^1[SYSTEM]', 'Player Morod Nazar Peyda Nashod' } })
					end
				else
					TriggerClientEvent('chat:addMessage', source,
						{ args = { '^1[SYSTEM]', 'Shoma Nmitavanid Perm Bala Tar Az Khod Ra Be Kasi Dahid' } })
				end
			else
				TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '/setperm id rank' } })
			end
		end
	end
end)

RegisterCommand('kickall', function(source, args)
	if source == 0 then
		local reason = table.concat(args, " ")
		if reason == "" then
			reason = 'Server Dar Hale Restart Shodan Ast Lotfan VMP Khod Ra Bebandid Va Baz Konid Mamnun Az Saburitoon (Salvatores System)'
		end

		local xPlayers = ESX.GetPlayers()
		for i = 1, #xPlayers, 1 do
			local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
			xPlayer.kick(reason)
		end
	end
end, false)

RegisterCommand('a', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	if tonumber(xPlayer.permission_level) >= 1 then
		if args[1] then
			local name = GetPlayerName(source)
			local message = table.concat(args, " ")
			local xPlayers = ESX.GetPlayers()
			for i = 1, #xPlayers, 1 do
				local xP = ESX.GetPlayerFromId(xPlayers[i])
				if tonumber(xP.permission_level) > 0 then
					local perm = Ranks[tonumber(xPlayer.permission_level)] or tostring(xPlayer.permission_level)
					TriggerClientEvent('chatMessage', xPlayers[i],
						"^2[^1Admin^0:^4" .. perm .. '^2] ^8' .. name .. "(" .. source .. ")^0: " .. message)
				end
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', 'Shoma Nemitavanid Matn Khali Befrestid' } })
		end
	end
end)

local gohNakhor = {}
RegisterCommand('g', function(source, args)
	if not gohNakhor[source] then
		local xPlayer = ESX.GetPlayerFromId(source)
		if xPlayer and xPlayer.gang.name ~= 'nogang' then
			if args[1] then
				local name = xPlayer.fullname
				local message = table.concat(args, " ")
				local xPlayers = ESX.GetPlayers()
				for i = 1, #xPlayers, 1 do
					local xP = ESX.GetPlayerFromId(xPlayers[i])
					if xP.gang.name == xPlayer.gang.name then
						TriggerClientEvent('chat:addMessage', xPlayers[i],
							{ args = { "^0[ ^1" .. xPlayer.gang.label .. "^0:^4" .. xPlayer.gang.grade_label .. "^0 ]", "^2" .. name .. '(' .. source .. ')' .. "^0: " .. message } })
					end
				end
				gohNakhor[source] = true
				SetTimeout(5000, function()
					gohNakhor[source] = false
				end)
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', 'Shoma Nemitavanid Matn Khali Befrestid' } })
			end
		else
			TriggerClientEvent('chat:addMessage', source,
				{ args = { '^1[SYSTEM]', 'Shoma Ozv Hich ^1Gangi ^0Nistid' } })
		end
	else
		TriggerClientEvent('chat:addMessage', source,
			{ args = { '^1[SYSTEM]', 'Spam Nakon Hoy!' } })
	end
end)

local Access = {
	["bf400"]  = true,
	["neon"]   = true,
	["bmx"]    = true,
	["faggio"] = true,
}

local BlackList = {
	["bm_m8"]  = true,
	["nh2r"]   = true,
	["405glx"] = true,
	["pars"]   = true,
}

local function spawnCar(source, target, car)
	TriggerClientEvent('esx:spawnVehicle', target, car)
	ESX.AdminAlarm("^0Admin ^2"..GetPlayerName(source).."("..source..") ^0 Be Player ^2"..GetPlayerName(target).."("..target..") ^0Mashin ^3"..car.." ^0 Ra Dad")
	local players = { { id = source, role = "Admin" } }
	if target ~= source then table.insert(players, { id = target, role = "Player" }) end
	exports["DiscordLogs"]:CreateLog({
		category = "admincmd",
		title = "Spawn Car",
		action = car,
		color = "lightgrey",
		players = players,
	})
end

RegisterCommand('car', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	local esm = args[1]
	local playerid = args[2]
	if not esm then
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', '/car name id' } })
		return
	end
	esm = string.lower(esm)
	if xPlayer.permission_level >= 8 then
		if not xPlayer.get('aduty') then
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
				" ^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid")
			return
		end

		if BlackList[esm] and xPlayer.permission_level < 15 then
			TriggerClientEvent('chat:addMessage', source, {
				args = { '^1[SYSTEM]', 'Shoma Dastresi Spawn in Mashin Ra Nadarid' }
			})
			return
		end

		if tonumber(playerid) then
			if GetPlayerName(tonumber(playerid)) then
				spawnCar(source, playerid, esm)
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
			end
		else
			spawnCar(source, source, esm)
		end
	elseif xPlayer.permission_level >= 1 and xPlayer.permission_level <= 7 then
		if not xPlayer.get('aduty') then
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
				" ^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid")
			return
		end

		if Access[esm] then
			if tonumber(playerid) then
				if GetPlayerName(tonumber(playerid)) then
					spawnCar(source, playerid, esm)
				else
					TriggerClientEvent('chat:addMessage', source,
						{ args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
				end
			else
				spawnCar(source, source, esm)
			end
		else
			TriggerClientEvent('chat:addMessage', source, {
				args = { '^1[SYSTEM]', 'Shoma Faghat [ Faggio, BMX, BF400, Neon ] Mitavanid Spawn Konid' }
			})
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
	end
end)


RegisterCommand('mcar', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	local esm = args[1]
	local playerid = args[2]
	if xPlayer.permission_level >= 15 then
		if not xPlayer.get('aduty') then
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
				" ^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid")
			return
		end
		esm = string.lower(esm)
		-- if BlackList[esm] and xPlayer.permission_level < 13 then
		-- 	TriggerClientEvent('chat:addMessage', source, {
		-- 		args = { '^1[SYSTEM]', 'Shoma Dastresi Spawn in Mashin Ra Nadarid' }
		-- 	})
		-- 	return
		-- end
		if tonumber(playerid) then
			if GetPlayerName(tonumber(playerid)) then
				TriggerClientEvent('es:spawnMaxVehicle', playerid, esm)
				exports["DiscordLogs"]:CreateLog({
					category = "admincmd",
					title = "Spawn CarMax",
					action = esm,
					color = "lightgrey",
					players = {
						{ id = source,   role = "Admin" },
						{ id = playerid, role = "Player" },
					},
				})
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', 'Player Mored Nazar Peyda Nashod' } })
			end
		else
			TriggerClientEvent('es:spawnMaxVehicle', source, esm)
			exports["DiscordLogs"]:CreateLog({
				category = "admincmd",
				title = "Spawn CarMax",
				action = esm,
				color = "lightgrey",
				players = {
					{ id = source, role = "Admin" },
				},
			})
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
	end
end)

RegisterCommand('setmoney', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.permission_level >= 17 then
		if args[1] and args[2] and args[3] then
			local targetid = tonumber(args[1])
			local typemoney = tostring(args[2])
			local moneyam = tonumber(args[3])
			if GetPlayerName(targetid) then
				if typemoney == "cash" or typemoney == "bank" then
					local target = ESX.GetPlayerFromId(targetid)
					if typemoney == "cash" then
						target.setMoney(moneyam)
						TriggerClientEvent('chatMessage', source,
							"^1[SetMoney]^0: Pule Jibe User ^2" ..
							GetPlayerName(targetid) .. " ^0Be (^2" .. moneyam .. "$^0) Set Shod")
						TriggerClientEvent('chatMessage', targetid,
							"^1[SetMoney]^0: Admin ^2" ..
							GetPlayerName(source) .. " ^0Pule Jibe Shomaro Be (^2" .. moneyam .. "$^0) Set Kard")

						exports["DiscordLogs"]:CreateLog({
							category = "admincmdhr",
							title = "Set Player Money",
							color = "yellow",
							players = {
								{ id = source,   role = "Admin" },
								{ id = targetid, role = "Player" },
							},
							info = {
								{ name = "Type",   value = typemoney },
								{ name = "Amount", value = moneyam },
							},
						})
					else
						target.setBank(moneyam)
						TriggerClientEvent('chatMessage', source,
							"^1[SetMoney]^0: Bank User ^2" ..
							GetPlayerName(targetid) .. " ^0Be (^2" .. moneyam .. "$^0) Set Shod")
						TriggerClientEvent('chatMessage', targetid,
							"^1[SetMoney]^0: Admin ^2" ..
							GetPlayerName(source) .. " ^0Bank Shomaro Be (^2" .. moneyam .. "$^0) Set Kard")
						exports["DiscordLogs"]:CreateLog({
							category = "admincmdhr",
							title = "Set Player Money",
							color = "yellow",
							players = {
								{ id = source,   role = "Admin" },
								{ id = targetid, role = "Player" },
							},
							info = {
								{ name = "Type",   value = typemoney },
								{ name = "Amount", value = moneyam },
							},
						})
					end
				else
					TriggerClientEvent('chatMessage', source, "^1>[SetMoney Error]: /setmoney ID TYPE(cash-bank) MEGHDAR")
				end
			else
				TriggerClientEvent('chat:addMessage', source,
					{ args = { '^1[SYSTEM]', " ^0Player Mored Nazar Online Nist" } })
			end
		else
			TriggerClientEvent('chatMessage', source, "^1>[SetMoney Error]: /setmoney ID TYPE(cash-bank) MEGHDAR")
		end
	else
		TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
	end
end)
