ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local spawnedVehicles = {}

RegisterServerEvent('s_jobs:saveVehicle')
AddEventHandler('s_jobs:saveVehicle', function(plate, netid)
	spawnedVehicles[plate] = {
		netid = netid,
		owner = source
	}
end)

ESX.RegisterServerCallback('s_jobs:getSavedVehicle', function(source, cb, plate)
	local vehicleData = spawnedVehicles[plate]

	if not vehicleData then
		cb(nil, false)
		return
	end

	TriggerClientEvent('s_jobs:checkVehicleDriver', source, plate, function(haveDriver)
		cb(vehicleData, haveDriver)
	end)
end)
