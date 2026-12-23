ESX = nil
local Used = false
Citizen.CreateThread(function()
	local OBJ = nil
	while OBJ == nil do
		TriggerEvent('esx:getSharedObject', function(obj) OBJ = obj end)
		Citizen.Wait(50)
	end

	while OBJ.GetPlayerData().job == nil or OBJ.GetPlayerData().gang == nil do
		Citizen.Wait(50)
	end

	ESX = OBJ
	ESX.PlayerData = ESX.GetPlayerData()
	ESX.SetPlayerState('gang', ESX.PlayerData.gang.name ~= 'nogang' and ESX.PlayerData.gang.name or nil)
	ESX.SetPlayerState('job', ESX.PlayerData.job.name ~= 'nojob' and ESX.PlayerData.job.name or nil)
	ESX.SetPlayerState('fullname', ESX.PlayerData.fullname)
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
	ESX.SetPlayerState('job', ESX.PlayerData.job.name ~= 'nojob' and ESX.PlayerData.job.name or nil)
end)

RegisterNetEvent('esx:setGang')
AddEventHandler('esx:setGang', function(gang)
	ESX.PlayerData.gang = gang
	ESX.SetPlayerState('gang', ESX.PlayerData.gang.name ~= 'nogang' and ESX.PlayerData.gang.name or nil)
end)

RegisterNetEvent('esx:newName')
AddEventHandler('esx:newName', function(f, l)
	ESX.SetPlayerState('fullname', f .. ' ' .. l)
end)

RegisterNetEvent('esx:playerLoaded', function(xPlayer)
	SL.identifier = xPlayer.identifier
	if SL.admin == nil then
		SL.admin = xPlayer.permission_level ~= 0
	end
	SL.permission = xPlayer.permission_level
	Used = false
end)

RegisterCommand('reloadphone', function()
	if Used then
		TriggerEvent('chatMessage', "[SYSTEM]", { 255, 0, 0 }, "Faghat Yek Bar Mitoni Az In Command Estfande Koni")
		return
	end
	exports["lb-phone"]:ReloadPhone()
	Used = true
end, false)

RegisterCommand("pfix", function()
	local playerPed = PlayerPedId()
	local nearbyObjects = GetGamePool("CObject")
	local prop = nil

	for _, object in ipairs(nearbyObjects) do
		if DoesEntityExist(object) then
			local attachedEntity = GetEntityAttachedTo(object)
			if attachedEntity == playerPed then
				prop = object
				break
			end
		end
	end

	if prop then
		DetachEntity(prop, true, true)
		DeleteEntity(prop)
		print("Prop Delete Shod")
	else
		print("Prop Peyda Nashdod")
	end
end, false)
