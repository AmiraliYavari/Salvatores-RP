ESX.Trace = function(str)
	if Config.EnableDebug then
		print('ESX> ' .. str)
	end
end

ESX.TriggerClientEvent = function(eventName, playerIds, ...)
    if type(playerIds) == "number" then
        TriggerClientEvent(eventName, playerIds, ...)
        return
    end

    local payload = msgpack.pack_args(...)
    local payloadLength = #payload
    for i = 1, #playerIds do
        TriggerClientEventInternal(eventName, playerIds[i], payload, payloadLength)
    end
end

local antiSpam = {}
ESX.checkCooldown = function(source, key, time)
    local Key = source .. "_" .. key
    if antiSpam[Key] then
        return false
    end
    antiSpam[Key] = true
    ESX.SetTimeout(time, function()
        antiSpam[Key] = nil
    end)
    return true
end

ESX.AdminAlarm = function(msg)
	local xPlayers = ESX.GetExtendedPlayers('admin2', 12, true)
	ESX.TriggerClientEvent('chat:addMessage', xPlayers, {
	    templateId = 'loga',
	    args = { '^1[SYSTEM]:', msg }
	})
end

local function checkTable(key, val, xPlayer, xPlayers, minimal, group)
	for valIndex = 1, #val do
		local value = val[valIndex]
        if group then
            if not xPlayers[value] then
                xPlayers[value] = {}
            end
        end
		local match = false
		if key == "job" and xPlayer.job.name == value then
			match = true
		elseif key == "gang" and xPlayer.gang.name == value then
			match = true
		elseif key == "admin" and xPlayer.permission_level >= val and xPlayer.get('aduty') then
			match = true
		elseif key == "admin2" and xPlayer.permission_level >= val then
			match = true
		elseif xPlayer.get then
			if xPlayer.get(key) == value then
				match = true
			end
		elseif xPlayer[key] == value then
			match = true
		end

		if match then
            if group then
                xPlayers[value][#xPlayers[value] + 1] = (minimal and xPlayer.source or xPlayer)
            else
                xPlayers[#xPlayers + 1] = (minimal and xPlayer.source or xPlayer)
            end
		end
	end
end

ESX.GetExtendedPlayers = function(key, val, minimal, group)
	if not key then
		if not minimal then
			return ESX.Table.ToArray(ESX.Players)
		end
		local xPlayers = {}
		local index = 1
		for src, _ in pairs(ESX.Players) do
			xPlayers[index] = src
			index = index + 1
		end
		return xPlayers
	end

	local xPlayers = {}
	if type(val) == "table" then
		for _, xPlayer in pairs(ESX.Players) do
			checkTable(key, val, xPlayer, xPlayers, minimal, group)
		end
		return xPlayers
	end

	for _, xPlayer in pairs(ESX.Players) do
		local match = false
		if key == "job" and xPlayer.job.name == val then
			match = true
		elseif key == "gang" and xPlayer.gang.name == val then
			match = true
		elseif key == "admin" and xPlayer.permission_level >= val and xPlayer.get('aduty') then
			match = true
		elseif key == "admin2" and xPlayer.permission_level >= val then
			match = true
		elseif xPlayer.get then
			if xPlayer.get(key) == val then
				match = true
			end
		elseif xPlayer[key] == val then
			match = true
		end

		if match then
			xPlayers[#xPlayers + 1] = (minimal and xPlayer.source or xPlayer)
		end
	end
	return xPlayers
end

ESX.GetPlayersInRadius = function(coords, radius)
	local nearbyPlayers = {}

	for _, player in ipairs(GetPlayers()) do
		local id = tonumber(player)
		local Ped = GetPlayerPed(id)
		if Ped then
			local pedcoords = GetEntityCoords(Ped)
			local dist = #(pedcoords - coords)
			if dist <= radius then
				table.insert(nearbyPlayers, id)
			end
		end
	end

	return nearbyPlayers
end

ESX.RegisterServerCallback('sex:requestLoadKos', function(source, cb)
    local token = ESX.GetRandomString(32)
    ESX.TokensTrigger[token] = true
    cb(token)
end)

ESX.isValidToken = function(token)
	if ESX.TokensTrigger[token] then
        ESX.TokensTrigger[token] = nil
        return true
    end
    return false
end

ESX.SetPermission = function(identifier, perm)
    local rows = MySQL.update.await('UPDATE users SET permission_level = ? WHERE identifier = ?', { perm, identifier })
    return rows and rows > 0
end

-- ESX.SavePlayer = function(Source, cb)
-- 	local asyncTasks = {}
-- 	if not ESX.Players[Source] then
-- 		return
-- 	end
-- 	exports['s_inventory']:SaveInventory(Source)
-- 	table.insert(asyncTasks, function(cb)
-- 		MySQL.update('UPDATE users SET `money` = @money, `bank` = @bank, `position` = @position, `loadout` = @loadout WHERE identifier = @identifier',
-- 			{
-- 				['@money']      = ESX.Players[Source].money,
-- 				['@bank']       = ESX.Players[Source].bank,
-- 				['@position']   = json.encode(ESX.Players[Source].coords),
-- 				['@loadout']    = json.encode(ESX.Players[Source].loadout),
-- 				['@identifier'] = ESX.Players[Source].identifier
-- 			}, function(rowsChanged)
-- 				cb()
-- 			end)
-- 	end)
-- 	Async.parallel(asyncTasks, function(results)
-- 		if cb ~= nil then
-- 			cb()
-- 		end
-- 	end)
-- end

-- ESX.SavePlayers = function(cb)
-- 	local asyncTasks = {}
-- 	local xPlayers   = ESX.GetPlayers()
-- 	for i = 1, #xPlayers, 1 do
-- 		table.insert(asyncTasks, function(cb)
-- 			ESX.SavePlayer(xPlayers[i], cb)
-- 		end)
-- 	end
-- 	Async.parallelLimit(asyncTasks, 1, function(results)
-- 		RconPrint('[SAVED] All Players' .. "\n")
-- 		if cb ~= nil then
-- 			cb()
-- 		end
-- 	end)
-- end

-- ESX.StartDBSync = function()
-- 	function saveData()
-- 		ESX.SavePlayers()
-- 		SetTimeout(15 * 60 * 1000, saveData)
-- 	end
-- 	SetTimeout(15 * 60 * 1000, saveData)
-- end
-- ESX.StartDBSync()

ESX.GetPlayers = function()
	local sources = {}
	for k, v in pairs(ESX.Players) do
		table.insert(sources, k)
	end
	return sources
end

ESX.GetSteamID = function(src)
	for k, v in ipairs(GetPlayerIdentifiers(src)) do
		if string.sub(v, 1, string.len("steam:")) == "steam:" then
			return v
		end
	end
	return false
end

ESX.GetDiscordID = function(src)
	for k, v in ipairs(GetPlayerIdentifiers(src)) do
		if string.sub(v, 1, string.len("discord:")) == "discord:" then
			return v
		end
	end
	return false
end

ESX.GetPlayerFromIdentifier = function(identifier)
	for k, v in pairs(ESX.Players) do
		if v.identifier == identifier then
			return v
		end
	end
end

ESX.GetPlayerFromPlate = function(Plate)
	local result = MySQL.query.await('SELECT * FROM `owned_vehicles` WHERE `plate` = "' .. Plate .. '"', {})
	local owner
	if result[1] then
		owner = result[1].owner
	else
		return nil, nil
	end
	local xPlayer = ESX.GetPlayerFromIdentifier(owner)
	if xPlayer then
		return xPlayer.identifier, true
	else
		return owner, false
	end
end

ESX.RegisterUsableItem = function(item, cb)
	ESX.UsableItemsCallbacks[item] = cb
end

ESX.UseItem = function(source, itemName, itemData)
	if not ESX.UsableItemsCallbacks[itemName] then
		print('Item Braye Use Select Nashode', itemName)
		return
	end
	ESX.UsableItemsCallbacks[itemName](source, itemData)
end

ESX.GetItemLabel = function(item)
	if ESX.Items[item] ~= nil then
		return ESX.Items[item].label
	end
end

ESX.CanCarryItem = function(source, item, count)
	return exports['s_inventory']:CanCarryItem(source, item, count)
end

ESX.GeneratePlate = function()
    local tries = 0
    while tries < 20 do
        tries = tries + 1
        local plate = ESX.GetRandomString(8)
        local result = MySQL.scalar.await('SELECT plate FROM owned_vehicles WHERE plate = ?',{ plate })
        if not result then
            return plate
        end
        Wait(0)
    end
    print('[System] Plate Generator Fallback Triggered')
    return ESX.GetRandomString(8)
end

ESX.DoesSteamHexExist = function(identifier)
    local result = MySQL.scalar.await('SELECT COUNT(*) FROM users WHERE identifier = ?', { identifier })
    return result and result > 0
end

ESX.DoesJobExist = function(job, grade)
	if job and grade then
		if ESX.Jobs[job] and ESX.Jobs[job].grades[grade] then
			return true
		end
	end
	return false
end

ESX.DoesDivisionExist = function(job, division)
	local divisions = ESX.Jobs[job].divisions
	local exist = false
	for _, v in ipairs(divisions) do
		if v == division then
			exist = true
		end
	end
	return exist
end

ESX.GetJobDivisions = function(job)
	return ESX.Jobs[job].divisions
end

ESX.AddDivision = function(job, division)
	if not ESX.DoesDivisionExist(job, division) then
		MySQL.update('INSERT INTO divisions (division_name, job_name) VALUES (@division_name, @job_name)', {
			['@division_name'] = division,
			['@job_name']      = job,
		}, function(rowsChanged)
			local divisions = ESX.Jobs[job].divisions or {}
			table.insert(divisions, division)
			ESX.Jobs[job].divisions = divisions
		end)
		return true
	end
	return false
end

ESX.RemoveDivision = function(job, division)
	if ESX.DoesDivisionExist(job, division) then
		MySQL.update('DELETE FROM divisions WHERE division_name = @division_name AND job_name = @job_name;', {
			['@division_name'] = division,
			['@job_name']      = job,
		}, function(rowsChanged)
			local divisions = ESX.Jobs[job].divisions or {}

			for i, v in ipairs(divisions) do
				if v == division then
					table.remove(divisions, i)
				end
			end
			ESX.Jobs[job].divisions = divisions
		end)

		return true
	end

	return false
end

ESX.DoesGangExist = function(gang, grade)
	grade = tonumber(grade)
	if gang and grade then
		if ESX.Gangs[gang] and ESX.Gangs[gang].grades[grade] then
			return true
		end
	end
	return false
end

ESX.GetGang = function(gang)
	if ESX.DoesGangExist(gang, 1) then
		return ESX.Gangs[gang]
	else
		return nil
	end
end

ESX.GetGangs = function()
	return ESX.Gangs
end

ESX.SetGangGrade = function(gang, grade, name)
	if ESX.DoesGangExist(gang, grade) then
		ESX.Gangs[gang].grades[grade].label = name
		MySQL.query.await('UPDATE gang_grades SET label = @name WHERE grade = @grade AND gang_name = @gang', {
			['@name'] = name,
			['@grade'] = grade,
			['@gang'] = gang
		})
		return true
	else
		return nil
	end
end

ESX.GetJob = function(job)
	if ESX.DoesJobExist(job, 1) then
		return ESX.Jobs[job]
	else
		return nil
	end
end

ESX.GetJobs = function()
	return ESX.Jobs
end

ESX.SetJobGrade = function(job, grade, name)
	if ESX.DoesJobExist(job, grade) then
		ESX.Jobs[job].grades[grade].label = name
		MySQL.query.await('UPDATE job_grades SET label = @name WHERE grade = @grade AND job_name = @job', {
			['@name'] = name,
			['@grade'] = grade,
			['@job'] = job
		})
		return true
	else
		return nil
	end
end