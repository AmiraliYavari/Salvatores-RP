local ESX    = nil
local IsDead = false
local thread = false

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(0)
	end
end)

AddEventHandler('esx_basicneeds:resetStatus', function()
	TriggerEvent('esx_status:set', 'hunger', 500000)
	TriggerEvent('esx_status:set', 'thirst', 500000)
end)


RegisterCommand('lowme', function()
	if ESX.GetPlayerData().permission_level >= 17 then
		TriggerEvent('esx_status:set', 'hunger', 500)
		TriggerEvent('esx_status:set', 'thirst', 0)
	end
end, false)

RegisterNetEvent('esx_basicneeds:healPlayer')
AddEventHandler('esx_basicneeds:healPlayer', function()
	TriggerEvent('esx_status:set', 'hunger', 1000000)
	TriggerEvent('esx_status:set', 'thirst', 1000000)
	local playerPed = PlayerPedId()
	ESX.SetEntityHealth(playerPed, GetEntityMaxHealth(playerPed))
end)

AddEventHandler('esx:onPlayerDeath', function()
	IsDead = true
end)

AddEventHandler('playerSpawned', function()
	if IsDead then
		TriggerEvent('esx_basicneeds:resetStatus')
	end
	IsDead = false
end)

AddEventHandler('esx_status:loaded', function(status)

	TriggerEvent('esx_status:registerStatus', 'hunger', 1000000, '#CFAD0F', function(status)
		return true
	end, function(status)
		status.remove(500)
	end)
	TriggerEvent('esx_status:registerStatus', 'thirst', 1000000, '#0C98F1', function(status)
		return true
	end, function(status)
		status.remove(375)
	end)

	Citizen.CreateThread(function()
		while true do
			Citizen.Wait(1000)
			local playerPed  = PlayerPedId()
			local prevHealth = GetEntityHealth(playerPed)
			local health     = prevHealth

			TriggerEvent('esx_status:getStatus', 'hunger', function(status)
				if status.val == 0 then
					if prevHealth <= 150 then
						health = health - 5
					else
						health = health - 1
					end
				end
			end)

			TriggerEvent('esx_status:getStatus', 'thirst', function(status)
				if status.val == 0 then
					if prevHealth <= 150 then
						health = health - 5
					else
						health = health - 1
					end
				end
			end)

			if health ~= prevHealth then
				ESX.SetEntityHealth(playerPed, health)
				if not thread then
					thread = true
					Citizen.CreateThread(function()
						while thread do
							Wait(100)
							exports['rpemotes']:setWalkstyle('Drunk3')
						end
					end)
				end
			elseif thread then
				thread = false
				Wait(1000)
				ResetPedMovementClipset(PlayerPedId(), 0.0)
			end
		end
	end)
end)

function lowFoodFunc()
	local low = false
	if not ESX.isDead() then
		TriggerEvent('esx_status:getStatus', 'hunger', function(status)
			if status.val == 0 then
				low = true
			end
		end)

		TriggerEvent('esx_status:getStatus', 'thirst', function(status)
			if status.val == 0 then
				low = true
			end
		end)
		if low then
			Wait(200)
			SetPedToRagdoll(PlayerPedId(), 10000, 10000, 0, 0, 0, 0)
		end
	end
end

AddEventHandler('KeyDown:space', lowFoodFunc)
AddEventHandler('KeyDown:mouse_left', lowFoodFunc)
AddEventHandler('KeyDown:mouse_right', lowFoodFunc)
