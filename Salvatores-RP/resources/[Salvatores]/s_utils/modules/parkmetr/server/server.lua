ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local ParkedVehicles = {}

ESX.RegisterServerCallback('ParkMeter:CheckUsed', function(source, cb, key)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
        local identifier = xPlayer.identifier 
		if ParkedVehicles[identifier] and ParkedVehicles[identifier][key] then
			local data = ParkedVehicles[identifier][key]
			cb({
				plate = data.plate,
				prop = data.prop,
				damages = data.damages
			})
		else
			cb(false)
		end
	else
		cb(false)
	end
end)

RegisterServerEvent('ParkMeter:Set')
AddEventHandler('ParkMeter:Set', function(key, plate, prop, damages)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
        local identifier = xPlayer.identifier 
		if not ParkedVehicles[identifier] then
			ParkedVehicles[identifier] = {}
		end
		if prop == nil then
			if ParkedVehicles[identifier][key] then
				ParkedVehicles[identifier][key] = nil
			end
		else
			ParkedVehicles[identifier][key] = {
				plate = plate,
				prop = prop,
				damages = damages
			}
		end
	end
end)
