local carrying = false

local function loadAnim(dict)
	while not HasAnimDictLoaded(dict) do
		RequestAnimDict(dict)
		Citizen.Wait(5)
	end
end

RegisterCommand('carry', function(source, args, user)
	if not carrying then
		if args[1] then
			if tonumber(args[1]) then
				local target = tonumber(args[1])
				if GetPlayerName(GetPlayerFromServerId(target)) ~= "**Invalid**" then
					if GetPlayerName(PlayerId()) ~= GetPlayerName(GetPlayerFromServerId(target)) then
						local coords = GetEntityCoords(PlayerPedId())
						local tcoords = GetEntityCoords(GetPlayerPed(GetPlayerFromServerId(target)))
						if GetDistanceBetweenCoords(coords, tcoords, true) < 3 then
							TriggerServerEvent('carry:sendRequest', target)
						else
							TriggerEvent('chatMessage', "[SYSTEM] : ", { 255, 0, 0 },
								"^0Player Mored Nazar Nazdik Shoma Nist")
						end
					else
						TriggerEvent('chatMessage', "[SYSTEM] : ", { 255, 0, 0 },
							"^0Shoma Nmitavanid Khodetan Ra Carry Konid")
					end
				else
					TriggerEvent('chatMessage', "[SYSTEM] : ", { 255, 0, 0 }, "^0ID Vared Shode Eshtebah Ast")
				end
			else
				TriggerEvent('chatMessage', "[SYSTEM] : ", { 255, 0, 0 },
					"^0Shoma Dar Ghesmat ID Fagat Mitavanid Adad Vared Konid")
			end
		else
			TriggerEvent('chatMessage', "[SYSTEM] : ", { 255, 0, 0 }, "^0Shoma Dar Ghesmat ID Chizi Vared Nakardid")
		end
	else
		TriggerEvent('chatMessage', "[SYSTEM] : ", { 255, 0, 0 }, "^0Shoma Dar Hal Hazer Carry Darid")
	end
end, false)

local function AskAbout(requestID)
	ESX.UI.Menu.Open('question', GetCurrentResourceName(), 'carry',
		{
			title    = 'Darkhast Carry',
			align    = 'center',
			question = "Yek Shakhs Darkhast Carry Shoma Ra Darad! Aya Ghabool Mikonid?",
			elements = {
				{ label = 'Bale',  value = 'yes' },
				{ label = 'Kheyr', value = 'no' },
			}
		}, function(data, menu)
			if data.current.value == "yes" then
				TriggerServerEvent("carry:AcceptCarry", requestID)
				menu.close()
			elseif data.current.value == "no" then
				TriggerServerEvent("carry:DeclineCarry", requestID)
				menu.close()
			end
		end)
end

RegisterNetEvent("carry:AskToCarry")
AddEventHandler("carry:AskToCarry", function(requestID)
	AskAbout(requestID)
end)

RegisterNetEvent('carry:syncTarget')
AddEventHandler('carry:syncTarget', function(target)
	local playerPed = PlayerPedId()
	local targetPed = GetPlayerPed(GetPlayerFromServerId(target))
	carrying = true
	if ESX.GetPlayerData().IsDead == false and ESX.GetPlayerData().IsInjure == true then
		TriggerEvent('medic:animthread', true)
	end
	TriggerEvent('esx:showNotification', 'Press E To Stop Carry')
	AttachEntityToEntity(PlayerPedId(), targetPed, 1, -0.68, -0.2, 0.94, 180.0, 180.0, 60.0, 1, 1, 0, 1, 0, 1)
	while carrying do
		DisableControlAction(1, 19, true)
		DisableControlAction(0, 34, true)
		DisableControlAction(0, 9, true)
		DisableControlAction(0, 288, true)
		DisableControlAction(0, 289, true)
		DisableControlAction(0, 170, true)
		DisableControlAction(0, 73, true)
		DisableControlAction(0, 79, true)
		DisableControlAction(0, 305, true)
		DisableControlAction(0, 82, true)
		DisableControlAction(0, 182, true)
		DisableControlAction(0, 32, true)
		DisableControlAction(0, 8, true)
		DisableControlAction(2, 31, true)
		DisableControlAction(2, 32, true)
		DisableControlAction(1, 33, true)
		DisableControlAction(1, 34, true)
		DisableControlAction(1, 35, true)
		DisableControlAction(1, 21, true)
		DisableControlAction(1, 22, true)
		DisableControlAction(1, 23, true)
		DisableControlAction(1, 24, true)
		DisableControlAction(1, 25, true)
		DisableControlAction(1, 106, true) -- VehicleMouseControlOverride
		DisableControlAction(1, 140, true) --Disables Melee Actions
		DisableControlAction(1, 141, true) --Disables Melee Actions
		DisableControlAction(1, 142, true) --Disables Melee Actions
		DisableControlAction(1, 37, true) --Disables INPUT_SELECT_WEAPON (tab) Actions
		DisablePlayerFiring(playerPed, true) -- Disable weapon firing
		if not IsEntityPlayingAnim(playerPed, "amb@world_human_bum_slumped@male@laying_on_left_side@base", "base", 3) then
			loadAnim("amb@world_human_bum_slumped@male@laying_on_left_side@base")
			TaskPlayAnim(playerPed, "amb@world_human_bum_slumped@male@laying_on_left_side@base", "base", 8.0, 8.0, -1, 1,
				999.0, 0, 0, 0)
		end
		if IsControlJustPressed(0, 38) then
			carrying = false
			ClearPedTasks(PlayerPedId())
			DetachEntity(PlayerPedId(), true, false)
			TriggerServerEvent("carry:stop", target)
		end
		Wait(1)
	end
end)


RegisterNetEvent('carry:syncMe')
AddEventHandler('carry:syncMe', function(id)
	local playerPed = PlayerPedId()
	TriggerEvent('esx:showNotification', 'Press E to release carry.')
	carrying = true
	while carrying do
		if not IsEntityPlayingAnim(playerPed, "missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 3) then
			loadAnim("missfinale_c2mcs_1")
			TaskPlayAnim(playerPed, "missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 1.0, 1.0, -1, 50, 0, 0, 0, 0)
		end
		if IsControlJustPressed(0, 38) then
			carrying = false
			ClearPedSecondaryTask(PlayerPedId())
			DetachEntity(PlayerPedId(), true, false)
			TriggerServerEvent("carry:stop", id)
		end
		Wait(1)
	end
end)

RegisterNetEvent('carry:stop')
AddEventHandler('carry:stop', function()
	carrying = false
	ClearPedTasks(PlayerPedId())
	DetachEntity(PlayerPedId(), true, false)
	TriggerEvent("medic:animthread", false)
end)
