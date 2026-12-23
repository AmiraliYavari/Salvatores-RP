local PlayersWorking = {}
ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local function Work(source, item)

	SetTimeout(item[1].time, function()

		if PlayersWorking[source] == true then

			local xPlayer = ESX.GetPlayerFromId(source)
			if xPlayer == nil then
				return
			end

			for i=1, #item, 1 do
				local itemQtty = 0
				if item[i].name ~= _U('delivery') then
					itemQtty = exports['s_inventory']:GetItemsTotalAmount(source, item[i].db_name)
				end

				local requiredItemQtty = 0
				if item[1].requires ~= "nothing" then
					requiredItemQtty = exports['s_inventory']:GetItemsTotalAmount(source, item[1].requires)
				end

				if item[i].name ~= _U('delivery') and itemQtty >= item[i].max then
					TriggerClientEvent('esx:showNotification', source, _U('max_limit', item[i].name))
				elseif item[i].requires ~= "nothing" and requiredItemQtty <= 0 then
					TriggerClientEvent('esx:showNotification', source, _U('not_enough', item[1].requires_name))
				else
					if item[i].name ~= _U('delivery') then
						if item[i].drop == 100 then
							xPlayer.addInventoryItem(item[i].db_name, item[i].add)
						else
							local chanceToDrop = math.random(100)
							if chanceToDrop <= item[i].drop then
								xPlayer.addInventoryItem(item[i].db_name, item[i].add)
							end
						end
					else
						xPlayer.addMoney(item[i].price)
					end
				end
			end

			if item[1].requires ~= "nothing" then
				local itemToRemoveQtty = xPlayer.getInventoryItem(item[1].requires).count
				if itemToRemoveQtty > 0 then
					xPlayer.removeInventoryItem(item[1].requires, item[1].remove)
				end
			end
			Work(source, item)
		end
	end)
end

RegisterServerEvent('esx_jobs:startWork')
AddEventHandler('esx_jobs:startWork', function(job, item)
	if not PlayersWorking[source] then
		PlayersWorking[source] = true
		Work(source, item)
	end
end)

RegisterServerEvent('esx_jobs:stopWork')
AddEventHandler('esx_jobs:stopWork', function()
	PlayersWorking[source] = false
end)

AddEventHandler('miniJobs:cautionss', function(cautionType, cautionAmount)
	local xPlayer = ESX.GetPlayerFromId(source)
	if cautionType == "take" then
		xPlayer.removeBank(cautionAmount)
		TriggerClientEvent('esx:showNotification', source, _U('bank_deposit_taken', ESX.Math.GroupDigits(cautionAmount)))
	elseif cautionType == "give_back" then
		if cautionAmount > 1 then
			print(('esx_jobs: %s is using cheat engine!'):format(xPlayer.identifier))
			return
		end
		local toGive = ESX.Math.Round(cautionAmount)
		xPlayer.addBank(toGive)
		TriggerClientEvent('esx:showNotification', source, _U('bank_deposit_returned', ESX.Math.GroupDigits(toGive)))
	end
end)

ESX.RegisterServerCallback('s_helper:getJobsList', function(source, cb)
    local jobs = {}
    local clothe = {}
    local result = MySQL.query.await('SELECT * FROM jobs WHERE whitelisted = 0')
    for _, job in pairs(result) do
        local jobName = job.name
        table.insert(jobs, {
            name = jobName,
            label = job.label
        })
        local gradeData = MySQL.single.await('SELECT skin_male, skin_female FROM job_grades WHERE job_name = @job AND grade = 0', {
            ['@job'] = jobName
        })
        if gradeData then
            clothe[jobName] = {
                skin_male = json.decode(gradeData.skin_male or '{}'),
                skin_female = json.decode(gradeData.skin_female or '{}')
            }
        end
    end
    cb(jobs, clothe)
end)
