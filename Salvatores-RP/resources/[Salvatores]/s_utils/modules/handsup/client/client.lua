local handsUp = false
local dict = "missminuteman_1ig_2"


Citizen.CreateThread(function()
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Citizen.Wait(100)
    end
end)

AddEventHandler("onKeyDown", function(key)
	if key == 'x' then
		local playerPed = PlayerPedId()
		if IsPedOnFoot(playerPed) and not ESX.isDeadOrCuff() then
			if not handsUp then
				TaskPlayAnim(playerPed, dict, "handsup_enter", 8.0, 8.0, -1, 50, 0, false, false, false)
				handsUp = true
				SetCurrentPedWeapon(playerPed, GetHashKey("WEAPON_UNARMED"), true)
			else
				ClearPedTasks(playerPed)
				handsUp = false
			end
		end
	end
end)