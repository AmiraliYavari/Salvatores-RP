local isTaz = false

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1000)
		if IsPedBeingStunned(GetPlayerPed(-1)) then
			SetPedToRagdoll(GetPlayerPed(-1), 5000, 5000, 0, 0, 0, 0)
			DisableActionTZ()
		end

		if IsPedBeingStunned(GetPlayerPed(-1)) and not isTaz then
			isTaz = true
			SetTimecycleModifier("REDMIST_blend")
			ShakeGameplayCam("FAMILY5_DRUG_TRIP_SHAKE", 1.0)
			ESX.SetPlayerState('acuff', true)
		elseif not IsPedBeingStunned(GetPlayerPed(-1)) and isTaz then
			isTaz = false
			Wait(5000)
			if ESX.GetPlayerData().HandCuffed == 1 then
				RequestAnimDict("mp_arresting")
				while not HasAnimDictLoaded("mp_arresting") do
					Citizen.Wait(1)
				end
				TaskPlayAnim(GetPlayerPed(-1), 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
			end
			SetTimecycleModifier("hud_def_desat_Trevor")
            ESX.SetPlayerState('acuff', false)
			Wait(10000)
			SetTimecycleModifier("")
			SetTransitionTimecycleModifier("")
			StopGameplayCamShaking()
		end
	end
end)


AddEventHandler('esx:onPlayerDeath', function(data)
	DisableActionTZ()
end)

function DisableActionTZ()
	TriggerEvent("mythic_progbar:client:cancel")
end
