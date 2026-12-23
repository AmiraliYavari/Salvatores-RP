RegisterServerEvent('heli:forward.spotlight')
AddEventHandler('heli:forward.spotlight', function(state, players)
	local src = source
	if state then
		ESX.TriggerClientEvent('heli:forward.spotlight', players, src, state)
	else
		TriggerClientEvent('heli:forward.spotlight', -1, src, state)
	end
end)

RegisterServerEvent('heli:tracking.spotlight')
AddEventHandler('heli:tracking.spotlight', function(target_netID, target_plate, targetposx, targetposy, targetposz, players)
	local src = source
	ESX.TriggerClientEvent('heli:Tspotlight', players, src, target_netID, target_plate, targetposx, targetposy, targetposz)
end)

RegisterServerEvent('heli:tracking.spotlight.toggle')
AddEventHandler('heli:tracking.spotlight.toggle', function(players)
	local src = source
	ESX.TriggerClientEvent('heli:Tspotlight.toggle', players, src)
end)

RegisterServerEvent('heli:pause.tracking.spotlight')
AddEventHandler('heli:pause.tracking.spotlight', function(pause_Tspotlight, players)
	local src = source
	ESX.TriggerClientEvent('heli:pause.Tspotlight', players, src, pause_Tspotlight)
end)

RegisterServerEvent('heli:manual.spotlight')
AddEventHandler('heli:manual.spotlight', function(players)
	local src = source
	ESX.TriggerClientEvent('heli:Mspotlight', players, src)
end)

RegisterServerEvent('heli:manual.spotlight.toggle')
AddEventHandler('heli:manual.spotlight.toggle', function(players)
	local src = source
	ESX.TriggerClientEvent('heli:Mspotlight.toggle', players, src)
end)

RegisterServerEvent('heli:light.up')
AddEventHandler('heli:light.up', function(players)
	local src = source
	ESX.TriggerClientEvent('heli:light.up', players, src)
end)

RegisterServerEvent('heli:light.down')
AddEventHandler('heli:light.down', function(players)
	local src = source
	ESX.TriggerClientEvent('heli:light.down', players, src)
end)

RegisterServerEvent('heli:radius.up')
AddEventHandler('heli:radius.up', function(players)
	local src = source
	ESX.TriggerClientEvent('heli:radius.up', players, src)
end)

RegisterServerEvent('heli:radius.down')
AddEventHandler('heli:radius.down', function(players)
	local src = source
	ESX.TriggerClientEvent('heli:radius.down', players, src)
end)