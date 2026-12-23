ESX = nil
local Jobs = {}
local RegisteredSocieties = {}

TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)

MySQL.ready(function()
	local result = MySQL.Sync.fetchAll('SELECT * FROM jobs', {})

	for i = 1, #result, 1 do
		Jobs[result[i].name]          = result[i]
		Jobs[result[i].name].grades   = {}
		Jobs[result[i].name].division = {}
	end

	local result2 = MySQL.Sync.fetchAll('SELECT * FROM job_grades', {})

	for i = 1, #result2, 1 do
		Jobs[result2[i].job_name].grades[tostring(result2[i].grade)] = result2[i]
	end

	local result3 = MySQL.Sync.fetchAll('SELECT * FROM divisions', {})

	for i = 1, #result3, 1 do
		Jobs[result3[i].job_name].division[result3[i].division_name] = result3[i]
	end
end)

-- =========================================================
-- ==================== UTILS =================
-- =========================================================

local function normalize(m)
	if type(m) == 'string' then
		local ok, decoded = pcall(json.decode, m)
		if not ok then
			print("^1[esx_society] JSON Decode Failed:^0", m)
			return {}
		end
		return decoded
	end

	if type(m) == 'table' then
		return m
	end

	return {}
end

local function cleanpermissions(permlist, stash, key)
	local validlookup = {}

	for _, v in pairs(stash or {}) do
		if v[key] then
			validlookup[string.lower(v[key])] = true
		end
	end

	for i = #permlist, 1, -1 do
		if not validlookup[string.lower(permlist[i][key])] then
			table.remove(permlist, i)
		end
	end
end

local function getMaxGrade(jobName)
	if not Jobs[jobName] or not Jobs[jobName].grades then return 0 end

	local max = 0
	for grade, _ in pairs(Jobs[jobName].grades) do
		grade = tonumber(grade)
		if grade and grade > max then
			max = grade
		end
	end
	return max
end

local function hasAccess(jobName, grade, permission)
	if not Jobs[jobName] or not Jobs[jobName].grades or not Jobs[jobName].grades[tostring(grade)] then
		return false
	end

	local managment = normalize(Jobs[jobName].grades[tostring(grade)].managment)

	for _, v in ipairs(managment) do
		if v.model == permission and v.status == true then
			return true
		end
	end

	return false
end

ESX.RegisterServerCallback('esx_society:isBoss', function(source, cb, job)
	local xPlayer = ESX.GetPlayerFromId(source)

	if not xPlayer or xPlayer.job.name ~= job then
		cb(false, false)
		return
	end

	local isBoss = hasAccess(job, xPlayer.job.grade, 'boss')
	local isLastGrade = xPlayer.job.grade == getMaxGrade(job)

	cb(isBoss, isLastGrade)
end)

local function GetSociety(name)
	for i = 1, #RegisteredSocieties, 1 do
		if RegisteredSocieties[i].name == name then
			return RegisteredSocieties[i]
		end
	end
end

-- =========================================================
-- ==================== SOCIETY =================
-- =========================================================

AddEventHandler('esx_society:registerSociety', function(name, label, account, datastore, inventory, data)
	local found = false

	local society = {
		name      = name,
		label     = label,
		account   = account,
		datastore = datastore,
		inventory = inventory,
		data      = data,
	}

	for i = 1, #RegisteredSocieties, 1 do
		if RegisteredSocieties[i].name == name then
			found = true
			RegisteredSocieties[i] = society
			break
		end
	end

	if not found then
		table.insert(RegisteredSocieties, society)
	end
end)

AddEventHandler('esx_society:getSocieties', function(cb)
	cb(RegisteredSocieties)
end)

AddEventHandler('esx_society:getSociety', function(name, cb)
	cb(GetSociety(name))
end)


-- =========================================================
-- ==================== MONEY JOBS =================
-- =========================================================

RegisterServerEvent('esx_society:withdrawMoney')
AddEventHandler('esx_society:withdrawMoney', function(society, amount)
	local xPlayer = ESX.GetPlayerFromId(source)
	local society = GetSociety(society)
	amount = ESX.Math.Round(tonumber(amount))
	if xPlayer.job.name == society.name then
		if xPlayer.job.grade == getMaxGrade(xPlayer.job.name) or xPlayer.permission_level >= 17 then
			TriggerEvent('esx_addonaccount:getSharedAccount', society.account, function(account)
				if tonumber(amount) > tonumber(0) and tonumber(account.money) >= tonumber(amount) then
					account.removeMoney(tonumber(amount))
					xPlayer.addMoney(tonumber(amount))
					TriggerClientEvent('esx:showNotification', xPlayer.source, 'Shoma $' .. ESX.Math.GroupDigits(amount) .. ' Bardashtid')
					exports["DiscordLogs"]:CreateLog({
						category = ('withdraw_job_%s'):format(xPlayer.job.name),
						title = "Withdraw Money",
						color = "yellow",
						players = {
							{ id = source, role = "Player" },
							info = {
								{ name = "Amount", value = amount },
							},
						},
					})
				else
					TriggerClientEvent('esx:showNotification', xPlayer.source, 'Meghdar Nadorest Ast')
				end
			end)
		else
			print(('esx_society: %s attempted to call withdrawMoney!'):format(xPlayer.identifier))
		end
	else
		print(('esx_society: %s attempted to call withdrawMoney!'):format(xPlayer.identifier))
	end
end)

RegisterServerEvent('esx_society:depositMoney')
AddEventHandler('esx_society:depositMoney', function(society, amount)
	local xPlayer = ESX.GetPlayerFromId(source)
	print(json.encode(society))
	local society = GetSociety(society)
	amount = ESX.Math.Round(tonumber(amount))
	if xPlayer.job.name == society.name then
		if amount > 0 and xPlayer.money >= amount then
			TriggerEvent('esx_addonaccount:getSharedAccount', society.account, function(account)
				xPlayer.removeMoney(tonumber(amount))
				account.addMoney(tonumber(amount))
				TriggerClientEvent('esx:showNotification', xPlayer.source,
					'Shoma $' .. ESX.Math.GroupDigits(amount) .. ' Gozashtin')
				exports["DiscordLogs"]:CreateLog({
					category = ('deposit_job_%s'):format(xPlayer.job.name),
					title = "Deposit Money",
					color = "yellow",
					players = {
						{ id = source, role = "Player" },
						info = {
							{ name = "Amount", value = amount },
						},
					},
				})
			end)
		else
			TriggerClientEvent('esx:showNotification', xPlayer.source, 'Meghdar Namotabar Ast')
		end
	else
		print(('esx_society: %s attempted to call depositMoney!'):format(xPlayer.identifier))
	end
end)

ESX.RegisterServerCallback('esx_society:getSocietyMoney', function(source, cb, societyName)
	local society = GetSociety(societyName)
	if society then
		TriggerEvent('esx_addonaccount:getSharedAccount', society.account, function(account)
			cb(ESX.Math.Round(tonumber(account.money)))
		end)
	else
		cb(0)
	end
end)

-- =========================================================
-- ==================== EMPLOYEES =================
-- =========================================================

ESX.RegisterServerCallback('esx_society:getEmployees', function(source, cb, society)
	results = MySQL.Sync.fetchAll(
		'SELECT firstname, lastname, identifier, job, job_grade FROM users WHERE job = @job ORDER BY job_grade DESC',
		{ ['@job'] = society })
	local employees = {}
	for i = 1, #results, 1 do
		local firstname = results[i].firstname or 'Unknown'
        local lastname  = results[i].lastname or ''
		if Jobs[results[i].job].grades[tostring(results[i].job_grade)].name then
			table.insert(employees, {
				name       = firstname .. ' ' .. lastname,
				identifier = results[i].identifier,
				job        = {
					name        = results[i].job,
					label       = Jobs[results[i].job].label,
					grade       = results[i].job_grade,
					grade_name  = Jobs[results[i].job].grades[tostring(results[i].job_grade)].name,
					grade_label = Jobs[results[i].job].grades[tostring(results[i].job_grade)].label
				}
			})
		end
	end
	cb(employees)
end)

ESX.RegisterServerCallback('esx_society:getJob', function(source, cb, society)
	local job = json.decode(json.encode(Jobs[society]))
	local grades = {}
	local perm = {}

	for k, v in pairs(job.grades) do
		table.insert(grades, v)
	end

	table.sort(grades, function(a, b)
		return a.grade < b.grade
	end)

	job.grades = grades

	for _, grade in ipairs(job.grades) do
		grade.managment = normalize(grade.managment)
		perm[tostring(grade.grade)] = {}
		if grade.managment then
			for _, v in ipairs(grade.managment) do
				if v.model then
					perm[tostring(grade.grade)][v.model] = v.status
				end
			end
		end
	end
	cb(job, perm)
end)

ESX.RegisterServerCallback('esx_society:setJob', function(source, cb, identifier, job, grade, type)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then
		cb(false)
		return
	end
	if hasAccess(xPlayer.job.name, xPlayer.job.grade, 'boss') then
		local xTarget
		if type == 'hire' then
			xTarget = ESX.GetPlayerFromId(identifier)
		else
			xTarget = ESX.GetPlayerFromIdentifier(identifier)
		end
		if xTarget then
			if type == 'hire' then
				xTarget.setJob(job, grade)
				TriggerClientEvent('esx:showNotification', xTarget.source, 'Shoma Tavasot ' .. xPlayer.fullname .. ' Estekhdam ' .. xPlayer.job.label .. ' Shodid')
			elseif type == 'promote' then
				xTarget.setJob(job, grade)
				TriggerClientEvent('esx:showNotification', xTarget.source, 'Shoma Change Rank Shodid Be Rank ' .. xPlayer.job.grade_label)
			elseif type == 'fire' then
				xTarget.setJob('nojob', 0)
				TriggerClientEvent('esx:showNotification', xTarget.source,
					'Shoma Az ' .. xPlayer.job.label .. ' Ekhraj Shodid')
			end
			cb(true)
		else
			MySQL.Async.execute('UPDATE users SET job = @job, job_grade = @job_grade WHERE identifier = @identifier', {
				['@job']        = job,
				['@job_grade']  = grade,
				['@identifier'] = identifier
			}, function(rowsChanged)
				cb(true)
			end)
		end
		exports["DiscordLogs"]:CreateLog({
			category = ('action_job_%s'):format(xPlayer.job.name),
			title = "Action Job",
			action = ('SetJob %s'):format(xPlayer.job.label),
			color = "aqua",
			players = {
				{ id = source, role = "Player" },
			},
			info = {
				{ name = "Type", value = type },
				{ name = "Name", value = (xTarget and xTarget.fullname or 'Null') },
				{ name = "Identifier", value = (xTarget and xTarget.identifier or identifier) },
				{ name = "Job", value = job },
				{ name = "Grade", value = grade },
			},
		})
	else
		print(('esx_society: %s attempted to setJob'):format(xPlayer.identifier))
		cb(false)
	end
end)

ESX.RegisterServerCallback('esx_society:getOnlinePlayers', function(source, cb)
	local xPlayers = ESX.GetPlayers()
	local players  = {}

	for i = 1, #xPlayers, 1 do
		local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
		table.insert(players, {
			source     = xPlayer.source,
			identifier = xPlayer.identifier,
			name       = xPlayer.fullname,
			job        = xPlayer.job
		})
	end

	cb(players)
end)

ESX.RegisterServerCallback('esx_society:getGrades', function(source, cb, plate)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name and xPlayer.job.name ~= 'nojob' then
		cb(ESX.GetJob(xPlayer.job.name).grades)
	end
end)

ESX.RegisterServerCallback('esx_society:renameGrade', function(source, cb, grade, name)
	local _source, grade, name = source, grade, name
	local xPlayer = ESX.GetPlayerFromId(_source)

	if xPlayer.job.grade == getMaxGrade(xPlayer.job.name) then
		if ESX.SetJobGrade(xPlayer.job.name, grade, name) then
			local xPlayers = ESX.GetPlayers()
			for i = 1, #xPlayers, 1 do
				local Member = ESX.GetPlayerFromId(xPlayers[i])
				if Member.job.name == xPlayer.job.name and Member.job.grade == grade then
					Member.setJob(xPlayer.job.name, grade)
				end
			end
			cb(true)
		else
			cb(false)
			TriggerClientEvent('chatMessage', _source, "[SYSTEM]", { 255, 0, 0 },
				" ^0 Dar Avaz Kardan Esm Job Grade Shoma Moshkeli Pish Amad Be Owner Etelaa Dahid!")
		end
	else
		print(('esx_society: %s attempted to Rename Grade'):format(xPlayer.identifier))
		cb(false)
	end
end)

-- =========================================================
-- ==================== GET =================
-- =========================================================

-- GET DIVISION JOB

ESX.RegisterServerCallback('esx_society:getJobDivision', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	local divs = xPlayer.job.divisions or {}
	cb(divs)
end)

-- GET DIVISION

ESX.RegisterServerCallback('esx_society:getDivision', function(source, cb, identifier)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not hasAccess(xPlayer.job.name, xPlayer.job.grade, 'boss') then
		print(('esx_society: %s attempted to GetDivision'):format(xPlayer.identifier))
		return cb(nil)
	end

	local function DivisionList(alldiv, div)
		local lookup = {}
		for _, v in ipairs(div or {}) do
			lookup[v] = true
		end
		local result = {}
		for _, v in ipairs(alldiv) do
			result[#result + 1] = {
				name = v,
				state = lookup[v] == true
			}
		end
		return result
	end

	local xTarget = ESX.GetPlayerFromIdentifier(identifier)
	if xTarget then
		cb(DivisionList(xTarget.job.divisions, xTarget.divisions))
	else
		MySQL.Async.fetchScalar('SELECT divisions FROM users WHERE identifier = @identifier',
			{ ['@identifier'] = identifier },
			function(divisions)
				local decoded = divisions and json.decode(divisions) or {}
				cb(DivisionList(xPlayer.job.divisions, decoded))
			end
		)
	end
end)

-- GET JOB VEHICLE

ESX.RegisterServerCallback('esx_society:getJobvehicle', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then
		cb({})
		return
	end

	local job = xPlayer.job.name
	local jobData = Jobs[job]
	if not jobData then
		cb({})
		return
	end

	local vehicles = normalize(jobData.vehicles)
	local helis = normalize(jobData.heli)

	local result = {}

	for _, v in ipairs(vehicles) do
		result[#result + 1] = {
			label = v.label,
			data  = v.data,
			type  = 'car'
		}
	end

	for _, v in ipairs(helis) do
		result[#result + 1] = {
			label = v.label,
			data  = v.data,
			type  = 'heli'
		}
	end

	cb(result)
end)

-- GET JOB ITEM

ESX.RegisterServerCallback('esx_society:getJobItems', function(source, cb, job)
	local Inventory = exports['s_inventory']:GetStashItems('society_' .. job)
	cb(Inventory)
end)

-- GET JOB VEHICLE AND DIVISION

ESX.RegisterServerCallback('esx_society:getMyJobVehicle', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then return cb({}) end

	local jobName = xPlayer.job.name
	local jobGrade = tostring(xPlayer.job.grade)
	local job = Jobs[jobName]
	if not job or not job.grades[jobGrade] then return cb({}) end

	local gradeData = job.grades[jobGrade]
	local vehiclesMap = {}

	local function addvehicles(list, vType)
		for _, v in pairs(normalize(list)) do
			vehiclesMap[v.label] = { type = vType, label = v.label, data = normalize(v.data) }
		end
	end

	addvehicles(job.vehicles, 'car')
	addvehicles(job.heli, 'heli')

	local function filterallowed(list, vType)
		if not list then return end
		local allowed = {}
		for _, v in pairs(normalize(list)) do allowed[v.label] = true end
		for label, v in pairs(vehiclesMap) do
			if v.type == vType and not allowed[label] then vehiclesMap[label] = nil end
		end
	end

	filterallowed(gradeData.vehicles, 'car')
	filterallowed(gradeData.heli, 'heli')

	if job.division and xPlayer.divisions then
		for _, divName in ipairs(xPlayer.divisions) do
			local divData = job.division[divName]
			if divData then
				local function adddivisionvehicles(list, vType, baseList)
					for _, v in pairs(normalize(list)) do
						if v.status and not vehiclesMap[v.label] then
							local base
							for _, b in pairs(normalize(baseList)) do
								if b.label == v.label then
									base = b
									break
								end
							end
							base = base or { label = v.label, data = {} }
							vehiclesMap[v.label] = { type = vType, label = base.label, data = normalize(base.data) }
						end
					end
				end
				adddivisionvehicles(divData.vehicles, 'car', job.vehicles)
				adddivisionvehicles(divData.heli, 'heli', job.heli)
			end
		end
	end

	local result = {}
	for _, v in pairs(vehiclesMap) do table.insert(result, v) end

	cb(result)
end)

-- GET PERM GRADE AND DIVISION

ESX.RegisterServerCallback('esx_society:getItems', function(source, cb, rank, job)
	local item = Jobs[job].grades[tostring(rank)].items
	cb(normalize(item))
end)

ESX.RegisterServerCallback('esx_society:getdivItems', function(source, cb, name)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job     = xPlayer.job.name
	local item    = Jobs[job].division[name].items
	cb(normalize(item))
end)

ESX.RegisterServerCallback('esx_society:getmydivItems', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job     = xPlayer.job.name
	local divs    = xPlayer.divisions
	local items   = {}
	for _, v in ipairs(divs) do
		local item = normalize(Jobs[job].division[v].items)
		if item ~= nil or item ~= '' then
			table.insert(items, item)
		end
	end
	cb(items)
end)

ESX.RegisterServerCallback('esx_society:getVehicles', function(source, cb, rank, job)
	local veh = Jobs[job].grades[tostring(rank)].vehicles
	cb(normalize(veh))
end)

ESX.RegisterServerCallback('esx_society:getDivVehicles', function(source, cb, name)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job     = xPlayer.job.name
	local veh     = Jobs[job].division[name].vehicles
	cb(normalize(veh))
end)

ESX.RegisterServerCallback('esx_society:getmyDivVehicles', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job     = xPlayer.job.name
	local divs    = xPlayer.divisions
	local vehs    = {}
	for _, v in ipairs(divs) do
		local veh = normalize(Jobs[job].division[v].vehicles)
		if veh ~= nil or veh ~= '' then
			table.insert(vehs, veh)
		end
	end
	cb(vehs)
end)

ESX.RegisterServerCallback('esx_society:getHeli', function(source, cb, rank, job)
	local heli = Jobs[job].grades[tostring(rank)].heli
	cb(normalize(heli))
end)

ESX.RegisterServerCallback('esx_society:getDivHeli', function(source, cb, name)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job     = xPlayer.job.name
	local heli    = Jobs[job].division[name].heli
	cb(normalize(heli))
end)

ESX.RegisterServerCallback('esx_society:getmyDivHeli', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job     = xPlayer.job.name
	local divs    = xPlayer.divisions
	local vehs    = {}
	for _, v in ipairs(divs) do
		local veh = normalize(Jobs[job].division[v].heli)
		if veh ~= nil or veh ~= '' then
			table.insert(vehs, veh)
		end
	end
	cb(vehs)
end)

-- GET CLOTHES GRADE AND DIVISION

ESX.RegisterServerCallback('esx_society:getEmployeclothes', function(source, cb, rank, gender, job)
	local fskin = {}
	local mskin = {}
	fskin       = json.decode(Jobs[job].grades[tostring(rank)].skin_female)
	mskin       = json.decode(Jobs[job].grades[tostring(rank)].skin_male)

	if gender == 'male' then
		cb(mskin)
	elseif gender == 'female' then
		cb(fskin)
	end
end)

ESX.RegisterServerCallback('esx_society:getEmployeclothes2', function(source, cb, rank, gender, job)
	local fskin = {}
	local mskin = {}
	fskin       = json.decode(Jobs[job].grades[tostring(rank)].skin_female2)
	mskin       = json.decode(Jobs[job].grades[tostring(rank)].skin_male2)

	if gender == 'male' then
		cb(mskin)
	elseif gender == 'female' then
		cb(fskin)
	end
end)

ESX.RegisterServerCallback('esx_society:getdivisionclothes', function(source, cb, name, gender)
	local xP    = ESX.GetPlayerFromId(source)
	local job   = xP.job.name
	local fskin = {}
	local mskin = {}
	fskin       = json.decode(Jobs[job].division[name].skin_female)
	mskin       = json.decode(Jobs[job].division[name].skin_male)

	if gender == 'male' then
		cb(mskin)
	elseif gender == 'female' then
		cb(fskin)
	end
end)

ESX.RegisterServerCallback('esx_society:getmydivisionclothes', function(source, cb, gender)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local divs = xPlayer.divisions
		local jobn = xPlayer.job.name
		local skins = {}

		if not Jobs[jobn] or not Jobs[jobn].division then
			cb({})
			return
		end

		for _, v in ipairs(divs) do
			if Jobs[jobn].division[v] then
				if gender == 'male' then
					if json.decode(Jobs[jobn].division[v].skin_male) ~= nil then
						table.insert(skins, {
							name = v,
							outfit = json.decode(Jobs[jobn].division[v].skin_male)
						})
					end
				elseif gender == 'female' then
					if json.decode(Jobs[jobn].division[v].skin_female) ~= nil then
						table.insert(skins, {
							name = v,
							outfit = json.decode(Jobs[jobn].division[v].skin_female)
						})
					end
				end
			end
		end
		cb(skins)
	else
		cb({})
	end
end)

ESX.RegisterServerCallback('esx_society:getUniforms', function(source, cb, rank, job)
	local fskin = {}
	local mskin = {}
	fskin       = json.decode(Jobs[job].grades[tostring(rank)].skin_female)
	mskin       = json.decode(Jobs[job].grades[tostring(rank)].skin_male)
	if mskin == nil or mskin == '' or fskin == nil or fskin == '' then
		TriggerClientEvent('esx:showNotification', source, 'Please Set Garades Options in ~y~Boss Action')
	end

	cb(mskin, fskin)
end)

ESX.RegisterServerCallback('esx_skin:getPlayerSkin', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local result = MySQL.query.await("SELECT skin FROM users WHERE identifier = ?", { xPlayer.identifier })
		local user = result and result[1]
		local skin = nil
		local Job = xPlayer.job.name
		local Grade = xPlayer.job.grade

		local jobSkin = {
			skin_male = json.decode(Jobs[Job].grades[tostring(Grade)].skin_male),
			skin_female = json.decode(Jobs[Job].grades[tostring(Grade)].skin_female)
		}

		local NezamiSkin = {
			skin_male2 = json.decode(Jobs[Job].grades[tostring(Grade)].skin_male2),
			skin_female2 = json.decode(Jobs[Job].grades[tostring(Grade)].skin_female2)
		}

		if user and user.skin ~= nil then
			skin = json.decode(user.skin)
		end

		cb(skin, jobSkin, NezamiSkin)
	end
end)

-- GET PERM ACCESS

ESX.RegisterServerCallback('esx_society:checkAccess', function(source, cb, job)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then
		cb({})
		return
	end

	local grade = xPlayer.job.grade
	local access = {}

	local managment = normalize(Jobs[job] and Jobs[job].grades[tostring(grade)] and
		Jobs[job].grades[tostring(grade)].managment)

	for _, v in ipairs(managment) do
		if v.model and v.status == true then
			access[v.model] = true
		end
	end

	cb(access)
end)

-- =========================================================
-- ==================== SET ACCESS =================
-- =========================================================

-- SET ACCESS GRADE

RegisterNetEvent('esx_society:setAccess', function(job, grade, permission, state)
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	if not xPlayer then return end

	if xPlayer.job.name ~= job or xPlayer.job.grade ~= getMaxGrade(job) then
		print(('esx_society: %s attempted to setAccess'):format(xPlayer.identifier))
		return
	end

	grade = tostring(grade)

	if not Jobs[job] or not Jobs[job].grades or not Jobs[job].grades[grade] then
		return
	end

	local managment = normalize(Jobs[job].grades[grade].managment)
	local found = false

	for _, v in ipairs(managment) do
		if v.model == permission then
			v.status = state
			found = true
			break
		end
	end

	if not found then
		table.insert(managment, {
			model = permission,
			status = state
		})
	end

	Jobs[job].grades[grade].managment = managment

	MySQL.update('UPDATE job_grades SET managment = ? WHERE job_name = ? AND grade = ?', {
		json.encode(managment),
		job,
		grade
	})

	print(('[ACCESS] %s updated %s:%s -> %s'):format(src, job, permission, tostring(state)))
end)

-- SET LEBAS GRADE AND DIVISION
RegisterServerEvent('esx_society:setUniform')
AddEventHandler('esx_society:setUniform', function(job, rank, gender, model)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then
		return
	end
	if hasAccess(job, xPlayer.job.grade, 'clothingManagement') then
		if gender == 'male' then
			MySQL.Async.execute(
				'UPDATE job_grades SET skin_male = @skin_male WHERE job_name = @job_name AND grade = @grade', {
					['@skin_male'] = json.encode(model),
					['@job_name']  = job,
					['@grade']     = rank
				}, function(rowsChanged)
					Jobs[job].grades[tostring(rank)].skin_male = json.encode(model)
				end)
		elseif gender == 'female' then
			MySQL.Async.execute(
				'UPDATE job_grades SET skin_female = @skin_female WHERE job_name = @job_name AND grade = @grade', {
					['@skin_female'] = json.encode(model),
					['@job_name']    = job,
					['@grade']       = rank
				}, function(rowsChanged)
					Jobs[job].grades[tostring(rank)].skin_female = json.encode(model)
				end)
		end
	else
		print(('esx_society: %s attempted to setJobUniform'):format(xPlayer.identifier))
	end
end)

RegisterServerEvent('esx_society:setUniform2')
AddEventHandler('esx_society:setUniform2', function(job, rank, gender, model)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then
		return
	end
	if hasAccess(job, xPlayer.job.grade, 'clothingManagement') then
		if gender == 'male' then
			MySQL.Async.execute(
				'UPDATE job_grades SET skin_male2 = @skin_male WHERE job_name = @job_name AND grade = @grade', {
					['@skin_male'] = json.encode(model),
					['@job_name']  = job,
					['@grade']     = rank
				}, function(rowsChanged)
					Jobs[job].grades[tostring(rank)].skin_male2 = json.encode(model)
				end)
		elseif gender == 'female' then
			MySQL.Async.execute(
				'UPDATE job_grades SET skin_female2 = @skin_female WHERE job_name = @job_name AND grade = @grade', {
					['@skin_female'] = json.encode(model),
					['@job_name']    = job,
					['@grade']       = rank
				}, function(rowsChanged)
					Jobs[job].grades[tostring(rank)].skin_female2 = json.encode(model)
				end)
		end
	else
		print(('esx_society: %s attempted to setJobUniform2'):format(xPlayer.identifier))
	end
end)

RegisterServerEvent('esx_society:setdivUniform')
AddEventHandler('esx_society:setdivUniform', function(job, name, gender, model)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then
		return
	end
	if hasAccess(job, xPlayer.job.grade, 'divisionManagement') then
		if gender == 'male' then
			MySQL.Async.execute(
				'UPDATE divisions SET skin_male = @skin_male WHERE job_name = @job_name AND division_name = @division_name',
				{
					['@skin_male']     = json.encode(model),
					['@job_name']      = job,
					['@division_name'] = name
				}, function(rowsChanged)
					Jobs[job].division[name].skin_male = json.encode(model)
				end)
		elseif gender == 'female' then
			MySQL.Async.execute(
				'UPDATE divisions SET skin_female = @skin_female WHERE job_name = @job_name AND division_name = @division_name',
				{
					['@skin_female']   = json.encode(model),
					['@job_name']      = job,
					['@division_name'] = name
				}, function(rowsChanged)
					Jobs[job].division[name].skin_female = json.encode(model)
				end)
		end
	else
		print(('esx_society: %s attempted to setDivUniform'):format(xPlayer.identifier))
	end
end)

-- SET PERM ITEM GRADE AND DIVISION

RegisterServerEvent('esx_society:setSocietyItemPerm')
AddEventHandler('esx_society:setSocietyItemPerm', function(job, rank, status, name)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then return end
	if not hasAccess(job, xPlayer.job.grade, 'inventoryManagement') then return end
	if not Jobs[job].grades[tostring(rank)] then
		TriggerClientEvent('esx:showNotification', source, ' Grade Morod Nazard Peyda Nashod')
		return
	end
	local stashItems = exports['s_inventory']:GetStashItems('society_' .. job)
	local Items = normalize(Jobs[job].grades[tostring(rank)].items)

	cleanpermissions(Items, normalize(stashItems), 'name')

	if status then
		local found = false
		for _, v in ipairs(Items) do
			if v.name == name then
				v.status = true
				found = true
				break
			end
		end

		if not found then
			table.insert(Items, { name = name, status = true })
		end
	else
		for i = #Items, 1, -1 do
			if Items[i].name == name then
				table.remove(Items, i)
			end
		end
	end

	Jobs[job].grades[tostring(rank)].items = Items

	MySQL.Async.execute('UPDATE job_grades SET items = @items WHERE job_name = @job_name AND grade = @grade', {
		['@items']    = json.encode(Items),
		['@job_name'] = job,
		['@grade']    = rank
	}, function(rowsChanged)
	end)
end)

RegisterServerEvent('esx_society:setSocietydivItemPerm')
AddEventHandler('esx_society:setSocietydivItemPerm', function(job, name, status, nameitem)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then return end
	if not hasAccess(job, xPlayer.job.grade, 'divisionManagement') then return end
	if not Jobs[job].division[name] then
		TriggerClientEvent('esx:showNotification', source, ' Division Morod Nazar Peyda Nashod')
		return
	end
	local stashItems = exports['s_inventory']:GetStashItems('society_' .. job)
	local Items = normalize(Jobs[job].division[name].items)

	cleanpermissions(Items, normalize(stashItems), 'name')

	if status then
		local found = false
		for _, v in ipairs(Items) do
			if v.name == nameitem then
				v.status = true
				found = true
				break
			end
		end

		if not found then
			table.insert(Items, { name = nameitem, status = true })
		end
	else
		for i = #Items, 1, -1 do
			if Items[i].name == nameitem then
				table.remove(Items, i)
			end
		end
	end

	Jobs[job].division[name].items = Items

	MySQL.Async.execute(
		'UPDATE divisions SET items = @items WHERE job_name = @job_name AND division_name = @division_name', {
			['@items']         = json.encode(Items),
			['@job_name']      = job,
			['@division_name'] = name
		}, function(rowsChanged)
		end)
end)

-- SET VEH AND HELI PERM GRADE AND DIVISION

RegisterServerEvent('esx_society:setSocietyVehPerm')
AddEventHandler('esx_society:setSocietyVehPerm', function(job, rank, label, status)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then return end
	if not hasAccess(job, xPlayer.job.grade, 'vehiclesManagement') then return end
	if not Jobs[job].grades[tostring(rank)] then
		TriggerClientEvent('esx:showNotification', source, ' Grade Morod Nazard Peyda Nashod')
		return
	end
	local vehicles = normalize(Jobs[job].grades[tostring(rank)].vehicles)

	cleanpermissions(vehicles, normalize(Jobs[job].vehicles), 'label')

	if status then
		local found = false
		for _, v in ipairs(vehicles) do
			if v.label == label then
				v.status = true
				found = true
				break
			end
		end

		if not found then
			table.insert(vehicles, { label = label, status = true })
		end
	else
		for i = #vehicles, 1, -1 do
			if vehicles[i].label == label then
				table.remove(vehicles, i)
			end
		end
	end

	Jobs[job].grades[tostring(rank)].vehicles = vehicles

	MySQL.Async.execute('UPDATE job_grades SET vehicles = @vehicles WHERE job_name = @job AND grade = @grade', {
		['@vehicles'] = json.encode(vehicles),
		['@job'] = job,
		['@grade'] = rank
	})
end)

RegisterServerEvent('esx_society:setSocietyHeliPerm')
AddEventHandler('esx_society:setSocietyHeliPerm', function(job, rank, label, status)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then return end
	if not hasAccess(job, xPlayer.job.grade, 'heliManagement') then return end
	if not Jobs[job].grades[tostring(rank)] then
		TriggerClientEvent('esx:showNotification', source, ' Grade Morod Nazard Peyda Nashod')
		return
	end
	local heli = normalize(Jobs[job].grades[tostring(rank)].heli)

	cleanpermissions(heli, normalize(Jobs[job].heli), 'label')

	if status then
		local found = false
		for _, v in ipairs(heli) do
			if v.label == label then
				v.status = true
				found = true
				break
			end
		end

		if not found then
			table.insert(heli, { label = label, status = true })
		end
	else
		for i = #heli, 1, -1 do
			if heli[i].label == label then
				table.remove(heli, i)
			end
		end
	end

	Jobs[job].grades[tostring(rank)].heli = heli

	MySQL.Async.execute('UPDATE job_grades SET heli = @heli WHERE job_name = @job AND grade = @grade', {
		['@heli'] = json.encode(heli),
		['@job'] = job,
		['@grade'] = rank
	})
end)


RegisterServerEvent('esx_society:setSocietyDivVehPerm')
AddEventHandler('esx_society:setSocietyDivVehPerm', function(job, name, label, status)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then return end
	if not hasAccess(job, xPlayer.job.grade, 'divisionManagement') then return end
	if not Jobs[job].division[name] then
		TriggerClientEvent('esx:showNotification', source, ' Division Morod Nazar Peyda Nashod')
		return
	end
	local vehicles = normalize(Jobs[job].division[name].vehicles)

	cleanpermissions(vehicles, normalize(Jobs[job].vehicles), 'label')

	if status then
		local found = false
		for _, v in ipairs(vehicles) do
			if v.label == label then
				v.status = true
				found = true
				break
			end
		end

		if not found then
			table.insert(vehicles, { label = label, status = true })
		end
	else
		for i = #vehicles, 1, -1 do
			if vehicles[i].label == label then
				table.remove(vehicles, i)
			end
		end
	end

	Jobs[job].division[name].vehicles = vehicles

	MySQL.Async.execute(
		'UPDATE divisions SET vehicles = @vehicles WHERE job_name = @job AND division_name = @division_name', {
			['@vehicles'] = json.encode(vehicles),
			['@job'] = job,
			['@division_name'] = name
		})
end)


RegisterServerEvent('esx_society:setSocietyDivHeliPerm')
AddEventHandler('esx_society:setSocietyDivHeliPerm', function(job, name, label, status)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then return end
	if not hasAccess(job, xPlayer.job.grade, 'divisionManagement') then return end
	if not Jobs[job].division[name] then
		TriggerClientEvent('esx:showNotification', source, ' Division Morod Nazar Peyda Nashod')
		return
	end
	local heli = normalize(Jobs[job].division[name].heli)

	cleanpermissions(heli, normalize(Jobs[job].heli), 'label')

	if status then
		local found = false
		for _, v in ipairs(heli) do
			if v.label == label then
				v.status = true
				found = true
				break
			end
		end

		if not found then
			table.insert(heli, { label = label, status = true })
		end
	else
		for i = #heli, 1, -1 do
			if heli[i].label == label then
				table.remove(heli, i)
			end
		end
	end

	Jobs[job].division[name].heli = heli

	MySQL.Async.execute('UPDATE divisions SET heli = @heli WHERE job_name = @job AND division_name = @division_name', {
		['@heli'] = json.encode(heli),
		['@job'] = job,
		['@division_name'] = name
	})
end)

-- ADD OR REMOVE DIVISION

ESX.RegisterServerCallback('esx_society:addDivision', function(source, cb, name)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job = xPlayer.job.name
	if xPlayer.job.grade == getMaxGrade(xPlayer.job.name) then
		if ESX.AddDivision(job, name) then
			Jobs[job].division[name] = {}
			cb(true)
			exports["DiscordLogs"]:CreateLog({
				category = ('action_job_%s'):format(xPlayer.job.name),
				title = "Action Job",
				action = ('Create Division %s'):format(xPlayer.job.label),
				color = "aqua",
				players = {
					{ id = source, role = "Player" },
				},
				info = {
					{ name = "Name", value = name },
				},
			})
		else
			cb(false)
		end
	else
		print(('esx_society: %s attempted to add division'):format(xPlayer.identifier))
		cb(false)
	end
end)

ESX.RegisterServerCallback('esx_society:removeDivision', function(source, cb, name)
	local xPlayer = ESX.GetPlayerFromId(source)
	local job = xPlayer.job.name
	if xPlayer.job.grade == getMaxGrade(xPlayer.job.name) then
		if ESX.RemoveDivision(job, name) then
			local xPlayers = ESX.GetPlayers()
			for i, v in ipairs(xPlayers) do
				local xP = ESX.GetPlayerFromId(v)
				if xP.job.name == job then
					local division = xP.divisions
					for k2, v2 in ipairs(division) do
						if v2 == name then
							xP.removeDivision(name)
						end
					end
				end
			end
			cb(true)
			exports["DiscordLogs"]:CreateLog({
				category = ('action_job_%s'):format(job),
				title = "Action Job",
				action = ('Delete Division %s'):format(xPlayer.job.label),
				color = "aqua",
				players = {
					{ id = source, role = "Player" },
				},
				info = {
					{ name = "Name", value = name },
				},
			})
		else
			cb(false)
		end
	else
		print(('esx_society: %s attempted to remove division'):format(xPlayer.identifier))
		cb(false)
	end
end)

-- SET SALARY

ESX.RegisterServerCallback('esx_society:setJobSalary', function(source, cb, job, grade, salary)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer or xPlayer.job.name ~= job then
		cb(false)
		return
	end
	if xPlayer.permission_level >= 17 then
		if salary <= Config.MaxSalary then
			MySQL.Async.execute('UPDATE job_grades SET salary = @salary WHERE job_name = @job_name AND grade = @grade', {
				['@salary']   = salary,
				['@job_name'] = job,
				['@grade']    = grade
			}, function()
				Jobs[job].grades[tostring(grade)].salary = salary
				local xPlayers = ESX.GetPlayers()
				for i = 1, #xPlayers, 1 do
					local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
					if xPlayer.job.name == job and xPlayer.job.grade == grade then
						xPlayer.setJob(job, grade)
					end
				end
				cb(true)
			end)
		else
			print(('esx_society: %s attempted to setJobSalary over config limit!'):format(xPlayer.identifier))
			cb(false)
		end
	else
		print(('esx_society: %s attempted to setJobSalary'):format(xPlayer.identifier))
		cb(false)
	end
end)

-- ADD AND DELETE JOB CAR

RegisterServerEvent('esx_society:addcarjob')
AddEventHandler('esx_society:addcarjob', function(datacar, label, vehType)
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	if not xPlayer then return end

	if xPlayer.permission_level < 17 then
		return
	end

	if type(label) ~= 'string' or label:len() < 3 then
		TriggerClientEvent('esx:showNotification', src, 'Label NaDorost Ast!')
		return
	end

	if vehType ~= 'car' and vehType ~= 'heli' then
		TriggerClientEvent('esx:showNotification', src, 'Type NaDorost Ast!')
		return
	end

	local job = xPlayer.job.name
	local list = {}

	if vehType == 'car' then
		list = normalize(Jobs[job].vehicles)
	else
		list = normalize(Jobs[job].heli)
	end

	for _, v in ipairs(list) do
		if v.label:lower() == label:lower() then
			TriggerClientEvent('esx:showNotification', src, 'In Label Az Ghabl Vojud Darad!')
			return
		end
	end

	table.insert(list, { label = label, data = datacar })

	if vehType == 'car' then
		Jobs[job].vehicles = json.encode(list)
	else
		Jobs[job].heli = json.encode(list)
	end

	local column = vehType == 'car' and 'vehicles' or 'heli'
	MySQL.Async.execute('UPDATE jobs SET `' .. column .. '` = @data WHERE name = @job', {
		['@data'] = json.encode(list),
		['@job'] = job
	}, function()
		TriggerClientEvent('esx:showNotification', src, (vehType == 'car' and 'Mashin' or 'Heli') .. ' Ba Movafaghiyat Ezafe Shod!')
	end)
end)

RegisterServerEvent('esx_society:DeleteCar')
AddEventHandler('esx_society:DeleteCar', function(vehType, label)
	local src = source
	local xPlayer = ESX.GetPlayerFromId(src)
	if not xPlayer then return end

	if xPlayer.permission_level < 17 then
		return
	end

	local job = xPlayer.job.name
	local list = {}

	if vehType == 'car' then
		list = normalize(Jobs[job].vehicles)
	elseif vehType == 'heli' then
		list = normalize(Jobs[job].heli)
	else
		TriggerClientEvent('esx:showNotification', src, 'Type NaDorost Ast!')
		return
	end

	local indexToRemove
	for i, v in ipairs(list) do
		if v.label:lower() == label:lower() then
			indexToRemove = i
			break
		end
	end

	if not indexToRemove then
		TriggerClientEvent('esx:showNotification', src, 'Item Yaft Nashod!')
		return
	end

	local removedItem = table.remove(list, indexToRemove)

	if vehType == 'car' then
		Jobs[job].vehicles = json.encode(list)
	else
		Jobs[job].heli = json.encode(list)
	end

	local column = vehType == 'car' and 'vehicles' or 'heli'
	MySQL.Async.execute('UPDATE jobs SET `' .. column .. '` = @data WHERE name = @job', {
		['@data'] = json.encode(list),
		['@job'] = job
	}, function()
		TriggerClientEvent('esx:showNotification', src, (vehType == 'car' and 'Mashin ' or 'Heli ') .. removedItem.label .. ' Ba Movafaghiyat Hazf Shod!')
	end)
end)

-- =========================================================
-- ==================== COMMANDS =================
-- =========================================================

RegisterCommand('addcarjob', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then return end
	if xPlayer.permission_level < 17 then
		return
	end
	TriggerClientEvent('society:addCarJob', source)
end)

RegisterCommand('delcarjob', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then return end

	if xPlayer.permission_level < 17 then
		return
	end

	local job = xPlayer.job.name
	local carData = normalize(Jobs[job].vehicles)
	local heliData = normalize(Jobs[job].heli)
	TriggerClientEvent('society:DeleteCarJob', source, { cars = carData, helis = heliData })
end)

RegisterCommand('edivision', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local allowed = false
		for _, job in ipairs(Config.divjobs) do
			if xPlayer.job.name == job and hasAccess(xPlayer.job.name, xPlayer.job.grade, 'boss') then
				allowed = true
				break
			end
		end
		if allowed then
			local target = tonumber(args[1])
			local divisionname = args[2]
			if target and divisionname then
				local xTarget = ESX.GetPlayerFromId(target)
				if xTarget then
					local valid = false
					for _, v in ipairs(xTarget.job.divisions or {}) do
						if v == divisionname then
							valid = true
							break
						end
					end
					if valid then
						local div = {}
						for _, v in ipairs(xTarget.divisions or {}) do
							div[v] = true
						end
						if div[divisionname] then
							xTarget.removeDivision(divisionname)
							TriggerClientEvent('chatMessage', xTarget.source, "[SYSTEM]", { 255, 0, 0 }, "Division ^1" .. divisionname .. " ^0Az Shoma Gerefte Shod")
							TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Division ^1" .. divisionname .. " ^0Az Player Gerefte Shod")
							exports["DiscordLogs"]:CreateLog({
								category = ('action_job_%s'):format(xPlayer.job.name),
								title = "Action Job",
								action = ('Remove Division %s'):format(xPlayer.job.label),
								color = "aqua",
								players = {
									{ id = source,   role = "Player" },
									{ id = target, role = "Target" },
								},
								info = {
									{ name = "Name", value = divisionname },
								},
							})
						else
							xTarget.addDivision(divisionname)
							TriggerClientEvent('chatMessage', xTarget.source, "[SYSTEM]", { 255, 0, 0 }, "Division ^2" .. divisionname .. " ^0Be Shoma Dade Shod")
							TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Division ^2" .. divisionname .. " ^0Be Player Dade Shod")
							exports["DiscordLogs"]:CreateLog({
								category = ('action_job_%s'):format(xPlayer.job.name),
								title = "Action Job",
								action = ('Add Division %s'):format(xPlayer.job.label),
								color = "aqua",
								players = {
									{ id = source,   role = "Player" },
									{ id = target, role = "Target" },
								},
								info = {
									{ name = "Name", value = divisionname },
								},
							})
						end
					else
						TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "In Division Baraye Job Shoma Vojood Nadarad")
					end
				else
					TriggerClientEvent('esx:showNotification', source, 'Player Mored Nazar Peyda Nashod')
				end
			else
				TriggerClientEvent('esx:showNotification', source, 'Estefade Sahih: /edivision [ID] [DivisionName]')
			end
		else
			TriggerClientEvent('esx:showNotification', source, 'Shoma Dastresi Estefade Az In Command Ra Nadarid')
		end
	end
end, false)

-- =========================================================
-- ==================== EXPORTS =================
-- =========================================================

exports('GetMaxGrade', getMaxGrade)
