ESX                      = {}
ESX.Players              = {}
ESX.UsableItemsCallbacks = {}
ESX.Items                = {}
ESX.TokensTrigger        = {}
ESX.LastPlayerData       = {}
ESX.Pickups              = {}
ESX.PickupId             = 0
ESX.Jobs                 = {}
ESX.Gangs                = {}

AddEventHandler('esx:getSharedObject', function(cb)
	cb(ESX)
end)

function getSharedObject()
	return ESX
end
exports('getSharedObject', getSharedObject)


function ItemList()
	local itemlist = exports['s_inventory']:GetItemList()

	for name, data in pairs(itemlist) do
		ESX.Items[name] = {
			name        = data.name,
			label       = data.label,
			weight      = data.weight,
			description = data.description,
			shouldClose = data.shouldClose,
			type        = data.type,
			unique      = data.unique,
			usable      = data.useable,
			image       = data.image,
			ammotype    = data.ammotype
		}
	end
end

MySQL.ready(function()
	ItemList()

	local result = MySQL.query.await('SELECT * FROM jobs', {})

	for i = 1, #result do
		ESX.Jobs[result[i].name] = result[i]
		ESX.Jobs[result[i].name].grades = {}
		ESX.Jobs[result[i].name].divisions = {}
	end

	local result2 = MySQL.query.await('SELECT * FROM job_grades', {})

	for i = 1, #result2 do
		if ESX.Jobs[result2[i].job_name] then
			ESX.Jobs[result2[i].job_name].grades[tonumber(result2[i].grade)] = result2[i]
		else
			print(('[System]: invalid job "%s" from table job_grades ignored!'):format(result2[i].job_name))
		end
	end

	for k, v in pairs(ESX.Jobs) do
		if next(v.grades) == nil then
			ESX.Jobs[v.name] = nil
			print(('[System]: ignoring job "%s" due to missing job grades!'):format(v.name))
		end
	end

	local users = MySQL.query.await('SELECT identifier, job, job_grade FROM users', {})
	for i = 1, #users do
		local job = ESX.Jobs[users[i].job]
		if not job or not job.grades[tonumber(users[i].job_grade)] then
		    print(json.encode(job), users[i].job_grade)
			print(('[System]: user "%s" had invalid job/grade. Setting to nojob 0.'):format(users[i].identifier))
			MySQL.update('UPDATE users SET job = @job, job_grade = @grade WHERE identifier = @identifier', {
				['@job'] = 'nojob',
				['@grade'] = 0,
				['@identifier'] = users[i].identifier
			})
		end
	end

	MySQL.query('SELECT * FROM divisions', {}, function(division)
		for k3, v3 in pairs(division) do
			table.insert(ESX.Jobs[v3.job_name].divisions, v3.division_name)
		end
	end)

	local gang = MySQL.query.await('SELECT * FROM gangs', {})
	local gangsdata = MySQL.query.await('SELECT * FROM gangs_data', {})


	for i = 1, #gang do
		ESX.Gangs[gang[i].name]        = gang[i]
		ESX.Gangs[gang[i].name].grades = {}
	end


	for i = 1, #gangsdata do
		ESX.Gangs[gangsdata[i].gang_name].rank = gangsdata[i].rank or 0
	end


	local gang2 = MySQL.query.await('SELECT * FROM gang_grades', {})

	for i = 1, #gang2 do
		if ESX.Gangs[gang2[i].gang_name] then
			ESX.Gangs[gang2[i].gang_name].grades[tonumber(gang2[i].grade)] = gang2[i]
		else
			print(('[System]: invalid gang "%s" from table gang_grades ignored!'):format(gang2[i].gang_name))
		end
	end

	for k, v in pairs(ESX.Gangs) do
		if next(v.grades) == nil then
			ESX.Gangs[v.name] = nil
			print(('[System]: ignoring gang "%s" due to missing gang grades!'):format(v.name))
		end
	end
end)

-- AddEventHandler('SL-Gang:SetGangs', function(alldata)
-- 	alldata['nogang'] = { name = 'nogang', label = 'Nogang' }
-- 	alldata['nogang'].grades = {}
-- 	alldata['nogang'].grades[0] = { gang_name = 'nogang', grade = 0, name = 'nogang', label = 'Nogang', clothes = {}, access = {} }
-- 	ESX.Gangs = alldata
-- end)

AddEventHandler('SL-Gang:SetGangs', function(name, label, ranks)
	if label then
		ESX.Gangs[name] = { name = name, label = label }
		ESX.Gangs[name].grades = ranks
	else
		ESX.Gangs[name] = nil
	end
end)