RegisterServerEvent("lvc_TogDfltSrnMuted_s")
AddEventHandler("lvc_TogDfltSrnMuted_s", function(toggle, players)
	local src = source
	ESX.TriggerClientEvent("lvc_TogDfltSrnMuted_c", players, src, toggle)
end)

RegisterServerEvent("lvc_SetLxSirenState_s")
AddEventHandler("lvc_SetLxSirenState_s", function(newstate, players)
	local src = source
	ESX.TriggerClientEvent("lvc_SetLxSirenState_c", players, src, newstate)
end)

RegisterServerEvent("lvc_TogPwrcallState_s")
AddEventHandler("lvc_TogPwrcallState_s", function(toggle, players)
	local src = source
	ESX.TriggerClientEvent("lvc_TogPwrcallState_c", players, src, toggle)
end)

RegisterServerEvent("lvc_SetAirManuState_s")
AddEventHandler("lvc_SetAirManuState_s", function(newstate, players)
	local src = source
	ESX.TriggerClientEvent("lvc_SetAirManuState_c", players, src, newstate)
end)

RegisterServerEvent("lvc_TogIndicState_s")
AddEventHandler("lvc_TogIndicState_s", function(newstate, players)
	local src = source
	ESX.TriggerClientEvent("lvc_TogIndicState_c", players, src, newstate)
end)