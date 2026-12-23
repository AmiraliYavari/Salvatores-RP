ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)


AddEventHandler('onResourceStart', function(resourceName)
	if GetCurrentResourceName() ~= resourceName then return end
    local jobs = {
        { name = 'weazel',     label = 'Weazel' },
        { name = 'taxi',       label = 'Taxi' },
        { name = 'ambulance',  label = 'Ambulance' },
        { name = 'mechanic',   label = 'Mechanic' },
        { name = 'police',     label = 'Police' },
        { name = 'mt',         label = 'Metropolitan' },
        { name = 'justice',    label = 'Justice' },
        { name = 'fbi',        label = 'Fbi' },
        { name = 'government', label = 'Government' },
        { name = 'army',       label = 'Army' },
        { name = 'sheriff',    label = 'Sheriff' },
        -- Club
        { name = 'cardealer',  label = 'Car Dealer' },
        { name = 'tuners',     label = 'Tuners' },
        { name = 'cerberus',   label = 'Cerberus' },
        { name = 'oclub',      label = 'Ocean Club' },
        { name = 'catcafe',    label = 'Cat Cafe' },
        { name = 'bahamas',    label = 'Bahamas' },
        { name = 'bmachine',   label = 'Bean Machine' },
        { name = 'casino',     label = 'Casino' },
        { name = 'hookah',     label = 'Hookah' },
        { name = 'lost',       label = 'Lost' },
        { name = 'tequilala',  label = 'Tequilala' },
        { name = 'vanilla',    label = 'Vanilla' },
        { name = 'mexico',     label = 'Mexico Club' },
        { name = 'secret',     label = 'Secret Club' },
    }
	for _, job in pairs(jobs) do
		TriggerEvent('esx_society:registerSociety', job.name, job.label, 'society_' .. job.name, 'society_' .. job.name, 'society_' .. job.name, { type = 'public' })
	end
end)

RegisterServerEvent('s_jobs:removeItem')
AddEventHandler('s_jobs:removeItem', function(itemName, count, notify)
	local xPlayer = ESX.GetPlayerFromId(source)
	xPlayer.removeInventoryItem(itemName, count)
	if notify then
		TriggerClientEvent('esx:showNotification', source, 'You Used a ' .. ESX.GetItemLabel(itemName) .. ' item')
	end
end)

ESX.RegisterServerCallback('s_jobs:hasItem', function(source, cb, targetPlayerId, itemName, itemCount)
	local xPlayer = ESX.GetPlayerFromId(targetPlayerId)
	if not xPlayer then
		cb(false)
		return
	end
	local Item = xPlayer.getInventoryItem(itemName)
	itemCount = itemCount or 1
	if Item.count >= itemCount then
		cb(true)
		return
	end
	cb(false)
end)

-- ESX.RegisterServerCallback('s_jobs:countNearbyJob', function(source, cb, coords, radius, jobName)
-- 	local Count = 0
-- 	for _, playerId in ipairs(ESX.GetPlayers()) do
-- 		if tonumber(playerId) ~= source then
-- 			local target = ESX.GetPlayerFromId(playerId)
-- 			if target.job.name == jobName then
-- 				local ped = GetPlayerPed(playerId)
-- 				local targetCoords = GetEntityCoords(ped)
-- 				if #(targetCoords - coords) < radius then
-- 					Count = Count + 1
-- 				end
-- 			end
-- 		end
-- 	end
-- 	cb(Count)
-- end)

ESX.RegisterServerCallback('s_jobs:getVehicleInfos', function(source, cb, plate)
	MySQL.query('SELECT * FROM owned_vehicles WHERE plate = @plate', {
		['@plate'] = plate
	}, function(result)
		local retrivedInfo = {
			plate = plate
		}
		if result[1] then
			MySQL.Async.fetchAll('SELECT firstname, lastname FROM users WHERE identifier = @identifier', {
				['@identifier'] = result[1].owner
			}, function(result2)
				if result2[1] then
					retrivedInfo.owner = result2[1].firstname .. ' ' .. result2[1].lastname
				else
					retrivedInfo.owner = 'Unknown'
				end
				cb(retrivedInfo)
			end)
		else
			cb(retrivedInfo)
		end
	end)
end)
