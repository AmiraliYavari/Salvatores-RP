function LoadUser(identifier, source, DiscordNotRequired)
	local Source = source
	db.retrieveUser(identifier, function(user, isJson)
		if user then
			if isJson then
				user = json.decode(user)
			end
			user.protectedInventory = {}
			if user.inventory then
				user.inventory = json.decode(user.inventory)
			else
				user.inventory = {}
			end

			for slot, data in pairs(user.inventory) do
				local item = ESX.Items[data.name]
				if item then
					table.insert(user.protectedInventory, {
						name        = data.name,
						count       = data.amount,
						label       = item.label,
						weight      = item.weight,
						description = item.description,
						shouldClose = item.shouldClose,
						type        = item.type,
						unique      = item.unique,
						useable     = item.useable,
						info        = data.info or {},
						slot        = tonumber(slot),
						image       = item.image,
						ammotype    = item.ammotype
					})
					if data.name == 'carkey' and data.info.carplate then
						local plate = data.info.carplate
						TriggerClientEvent('s_carlock:updateKeys', Source, true, plate)
					end
				end
			end

			if not user.permission_level then
				user.permission_level = 0
			end

			if not user.group then
				user.group = "user"
			end

			if not user.job then
				user.job = "nojob"
				user.job_grade = 0
			end

			if (user.license and user.license ~= "") and (DiscordNotRequired or (user.discord and user.discord ~= "")) or login[GetIds(Source)[1]] then
				ESX.Players[source] = CreatePlayer(Source,
					user.identifier,
					user.license,
					user.discord,
					user.permium,
					user.firstname,
					user.lastname,
					user.money,
					user.bank,
					user.permission_level,
					user.group,
					user.position,
					user.protectedInventory,
					user.loadout,
					user.gender,
					user.gang,
					user.gang_grade,
					user.job,
					user.job_grade,
					user.status,
					user.divisions,
					user.stress,
					user.fightban,
					user.level
				)

				TriggerClientEvent('esx:playerLoaded', Source, {
					identifier       = ESX.Players[Source].identifier,
					discord          = ESX.Players[Source].discord,
					source           = Source,
					permission_level = ESX.Players[Source].permission_level,
					inventory        = ESX.Players[Source].inventory,
					job              = ESX.Players[Source].job,
					gang             = ESX.Players[Source].gang,
					loadout          = ESX.Players[Source].loadout,
					lastPosition     = ESX.Players[Source].coords,
					money            = ESX.Players[Source].money,
					bank             = ESX.Players[Source].bank,
					status           = ESX.Players[Source].status,
					firstName        = ESX.Players[Source].firstName,
					lastName         = ESX.Players[Source].lastName,
					fullname         = ESX.Players[Source].fullname,
					dead             = user.is_dead,
					group            = ESX.Players[Source].group,
					stress           = ESX.Players[Source].stress,
					permium          = ESX.Players[Source].permium,
					fightban         = ESX.Players[Source].fightban,
					level            = ESX.Players[Source].level,
					gender           = ESX.Players[Source].gender,
				})

				TriggerEvent('esx:playerLoaded', Source, ESX.Players[Source])

				local new = 'Khayer'
				if not user.firstname or not user.lastname then
					TriggerClientEvent("s_loading:showRegister", Source, true)
					TriggerEvent('esx:addnewplayercar', Source)
					new = 'Bale'
				else
					TriggerClientEvent("s_loading:showRegister", Source, false)
				end
				exports["DiscordLogs"]:CreateLog({
					category = "connect",
					title = "Connect Player To Server",
					color = "green",
					players = {
						{ id = Source, role = "Player" },
					},
					info = {
						{ name = "Ic Name",    value = tostring(ESX.Players[source].fullname or "Unknown") },
						{ name = "Cash Money", value = tostring(ESX.Players[source].money or 0) },
						{ name = "Bank Money", value = tostring(ESX.Players[source].bank or 0) },
						{ name = "Job", value = tostring(ESX.Players[source].job.name or "None") },
				        { name = "Gang", value = tostring(ESX.Players[source].gang.name or "None") },
						{ name = "Permission", value = tostring(ESX.Players[source].permission_level or "None") },
						{ name = "New Player", value = new },
					},
				})

				local suggestions = {}
				for k, v in pairs(commandSuggestions) do
					table.insert(suggestions, {
						name = settings.defaultSettings.commandDelimeter .. k,
						help = v.help or "",
						params = v.params or {}
					})
				end
				TriggerClientEvent('chat:addSuggestions', Source, suggestions)

				if ESX.Players[source].permission_level > 0 then
					local suggestions2 = {}
					for k, v in pairs(AdminCommandsSuggestions) do
						table.insert(suggestions2, {
							name = settings.defaultSettings.commandDelimeter .. k,
							help = v.help or "",
							params = v.params or {}
						})
					end
					TriggerClientEvent('chat:addSuggestions', Source, suggestions2)
				end
			else
				local license, discord

				for k, v in ipairs(GetPlayerIdentifiers(Source)) do
					if string.sub(v, 1, string.len("license:")) == "license:" then
						license = v
					end
					if string.sub(v, 1, string.len("discord:")) == "discord:" then
						discord = v
					end
				end


				if license or discord then
					db.updateUser(user.identifier, { license = license, discord = discord }, function()
						if license and not discord then
							LoadUser(user.identifier, Source, true)
						else
							LoadUser(user.identifier, Source, false)
						end
					end)
				else
					LoadUser(user.identifier, Source, true)
				end
			end
		else
			local license, discord
			for k, v in ipairs(GetPlayerIdentifiers(Source)) do
				if string.sub(v, 1, string.len("license:")) == "license:" then
					license = v
				end
				if string.sub(v, 1, string.len("discord:")) == "discord:" then
					discord = v
				end
			end
			db.createUser(identifier, license, discord, function()
				LoadUser(identifier, Source, true)
			end)
		end
	end)
end

ESX.getPlayerFromId = function(id)
	return ESX.Players[tonumber(id)]
end

ESX.GetPlayerFromId = ESX.getPlayerFromId

AddEventHandler('es:getPlayers', function(cb)
	cb(ESX.Players)
end)

AddEventHandler("es:setPlayerDataId", function(user, k, v, cb)
	db.updateUser(user, { [k] = v }, function(d)
		cb(true)
	end)
end)

AddEventHandler("es:getPlayerFromId", function(user, cb)
	if (ESX.Players) then
		if (ESX.Players[user]) then
			cb(ESX.Players[user])
		else
			cb(nil)
		end
	else
		cb(nil)
	end
end)

AddEventHandler("es:getPlayerFromIdentifier", function(identifier, cb)
	db.retrieveUser(identifier, function(user)
		cb(user)
	end)
end)

RegisterServerEvent("es:newName")
AddEventHandler("es:newName", function(token, fname, lname)
	if not ESX.isValidToken(token) then return end
	ESX.Players[source].set("firstName", fname)
	ESX.Players[source].set("lastName", lname)
	ESX.Players[source].set("fullname", fname .. ' ' .. lname)
	TriggerClientEvent('esx:newName', source, fname, lname)
end)
