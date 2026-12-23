local status           = {}
local IsBusy           = false
local IsBusy2          = false
local StopYechizi      = false

local function disablex()
	Citizen.CreateThread(function()
		TriggerEvent('handappstate', false)
		while IsBusy do
			Wait(100)
		end
		TriggerEvent('handappstate', true)
	end)
end

local function setbusy()
	IsBusy = true
	disablex()
	SetTimeout(5000, function()
		IsBusy = false
	end)
end

local function disablex2()
	Citizen.CreateThread(function()
		TriggerEvent('handappstate', false)
		while IsBusy2 do
			Wait(100)
		end
		TriggerEvent('handappstate', true)
	end)
end

local function setbusy2()
	IsBusy2 = true
	disablex2()
	SetTimeout(3000, function()
		IsBusy2 = false
	end)
end

local function dpemote(state)
	TriggerEvent("dpemote:enable", state)
end

local function disabledrag()
	TriggerServerEvent('citizen:disabledrag', status.dragedid)
end

local function undragself()
	if status.draged then
		dpemote(true)
		disabledrag()
		TriggerServerEvent("citizen:dragdata", false)
		status.draged = nil
		Wait(500)
		ClearPedSecondaryTask(PlayerPedId())
	end
end

local function cuffthread()
	Citizen.CreateThread(function()
		local playerPed
		local targetPed
		local attached = false
		while status.cuffed do
			Citizen.Wait(500)
			playerPed = PlayerPedId()
			if status.draged then
				targetPed = GetPlayerPed(GetPlayerFromServerId(status.dragedid))
				if not IsPedSittingInAnyVehicle(targetPed) then
					attached = true
					AttachEntityToEntity(playerPed, targetPed, 11816, -0.06, 0.65, 0.0, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
				else
					attached = false
					undragself()
					DetachEntity(playerPed, true, false)
					TaskPlayAnim(PlayerPedId(), 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
				end
			elseif attached then
				attached = false
				DetachEntity(playerPed, true, false)
				TaskPlayAnim(PlayerPedId(), 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
			end
		end
	end)
end


local function targetdeadcheck()
	Citizen.CreateThread(function()
		while status.draged do
			Citizen.Wait(0)
			local targetplayer = GetPlayerFromServerId(status.dragedid)
			if IsPlayerDead(targetplayer) then
				disabledrag()
				undragself()
			end
		end
	end)
end

local function handcuffthread()
	Citizen.CreateThread(function()
		while status.cuffed do
			Citizen.Wait(0)
			DisableControlAction(2, Keys['~'], true) -- HandsUP
			DisableControlAction(2, Keys['X'], true) -- HandsUP
			DisableControlAction(2, Keys['LEFTSHIFT'], true) -- HandsUP
			DisableControlAction(2, Keys['R'], true) -- Reload
			DisableControlAction(2, Keys['TOP'], true) -- Open phone (not needed?)
			DisableControlAction(2, Keys['SPACE'], true) -- Jump
			DisableControlAction(2, Keys['Q'], true) -- Cover
			DisableControlAction(2, Keys['TAB'], true) -- Select Weapon
			DisableControlAction(2, Keys['M'], true) -- Select Weapon
			DisableControlAction(2, Keys['F'], true) -- Also 'enter'?
			DisableControlAction(2, Keys['F1'], true) -- Disable phone
			DisableControlAction(2, Keys['F2'], true) -- Inventory
			DisableControlAction(2, Keys['F3'], true) -- Animations
			DisableControlAction(2, Keys['F5'], true)
			DisableControlAction(2, Keys['F6'], true)
			DisableControlAction(2, Keys['E'], true)
			DisableControlAction(2, Keys['L'], true)
			DisableControlAction(2, Keys['P'], true) -- Disable pause screen
			DisableControlAction(2, Keys['LEFTCTRL'], true) -- Disable going stealth
			DisableControlAction(2, 24, true)      -- Attack
			DisableControlAction(2, 257, true)     -- Attack 2
			DisableControlAction(2, 25, true)      -- Aim
			DisableControlAction(2, 263, true)     -- Melee Attack 1
			DisableControlAction(2, 59, true)      -- Disable steering in vehicle
			DisableControlAction(0, 47, true)      -- Disable weapon
			DisableControlAction(0, 264, true)     -- Disable melee
			DisableControlAction(0, 257, true)     -- Disable melee
			DisableControlAction(0, 140, true)     -- Disable melee
			DisableControlAction(0, 141, true)     -- Disable melee
			DisableControlAction(0, 142, true)     -- Disable melee
			DisableControlAction(0, 143, true)     -- Disable melee
			DisableControlAction(0, 75, true)      -- Disable exit vehicle
			DisableControlAction(27, 75, true)     -- Disable exit vehicle
			DisableControlAction(0, Keys['Q'], true)
			DisableControlAction(0, Keys['PAGEDOWN'], true)
			DisableControlAction(0, Keys['M'], true)
			DisableControlAction(0, Keys['U'], true)
			DisableControlAction(0, Keys['Y'], true)
			DisableControlAction(0, Keys['Z'], true)
			DisableControlAction(0, Keys['B'], true)
			if IsPedInAnyVehicle(PlayerPedId(), true) then
				SetCurrentPedWeapon(PlayerPedId(), GetHashKey("weapon_unarmed"), true)
			end
			if not IsEntityPlayingAnim(PlayerPedId(), "mp_arresting", "idle", 1) then
				TaskPlayAnim(PlayerPedId(), 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
			end
		end
	end)
end

local function uncuffself()
	if status.cuffed then
		dpemote(true)
		undragself()
		status.cuffed = nil
		ClearPedTasks(PlayerPedId())
		ESX.SetPlayerData('isCuff', false)
		ESX.SetPlayerState('Cuffed', false)
		TriggerServerEvent("citizen:changecuffdata", false)
	end
end

Citizen.CreateThread(function()
	repeat Wait(50) until ESX ~= nil

	while ESX.GetPlayerData().job == nil do
		Citizen.Wait(10)
	end
end)

RegisterNetEvent('citizen:putoutvehicle')
AddEventHandler('citizen:putoutvehicle', function()
	local playerPed = PlayerPedId()
	if not (IsPedSittingInAnyVehicle(playerPed)) then
		return
	end
	if not status.put then return end
	status.put = false
	local vehicle = GetVehiclePedIsIn(playerPed, false)
	TaskLeaveVehicle(playerPed, vehicle, 16)
	Wait(1000)
	if status.cuffed then
		TaskPlayAnim(PlayerPedId(), 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
	end

	if StopYechizi then
		TriggerEvent('animthread', true)
	end
end)

RegisterNetEvent('citizen:draging')
AddEventHandler('citizen:draging', function(state)
	status.draging = state
	if status.draging then
		loadAnimDict('switch@trevor@escorted_out')
		TaskPlayAnim(PlayerPedId(), 'switch@trevor@escorted_out', '001215_02_trvs_12_escorted_out_idle_guard2', 8.0, 1.0, -1, 49, 0, false, false, false)
		Citizen.CreateThread(function()
			dpemote(false)
			SetTimeout(1000, function()
				ResetPedMovementClipset(PlayerPedId(), 0)
			end)
			while status.draging do
				DisablePlayerFiring(PlayerId(), true)
				Wait(0)
				DisableControlAction(2, Keys['LEFTSHIFT'], true) -- HandsUP
				DisableControlAction(2, Keys['SPACE'], true) -- Jump
				DisableControlAction(2, Keys['X'], true) -- HandsUP
				DisableControlAction(0, 24, true)    -- Attack
				DisableControlAction(0, 257, true)   -- Attack 2
				DisableControlAction(0, 25, true)    -- Right click
				DisableControlAction(0, 47, true)    -- Disable weapon
				if not IsEntityPlayingAnim(PlayerPedId(), "switch@trevor@escorted_out", "001215_02_trvs_12_escorted_out_idle_guard2", 1) then
					TaskPlayAnim(PlayerPedId(), 'switch@trevor@escorted_out', '001215_02_trvs_12_escorted_out_idle_guard2', 8.0, 1.0, -1, 49, 0, false, false, false)
				end
				if IsPedInAnyVehicle(PlayerPedId(), true) then
					ClearPedSecondaryTask(PlayerPedId())
					status.draging = false
					status.dragingid = nil
				end
				if IsEntityDead(GetPlayerPed(GetPlayerFromServerId(status.dragingid))) then
					ClearPedSecondaryTask(PlayerPedId())
					status.draging = false
					status.dragingid = nil
				end

				if GetPlayerName(GetPlayerFromServerId(status.dragingid)) == "**Invalid**" or GetPlayerName(GetPlayerFromServerId(status.dragingid)) == nil then
					ClearPedSecondaryTask(PlayerPedId())
					status.draging = false
					status.dragingid = nil
				end
			end
			dpemote(true)
			DisablePlayerFiring(PlayerId(), false)
		end)
	else
		status.dragingid = nil
		StopAnimTask(PlayerPedId(), 'switch@trevor@escorted_out', '001215_02_trvs_12_escorted_out_idle_guard2', 1.0)
		Wait(500)
		ClearPedSecondaryTask(PlayerPedId())
	end
end)

RegisterNetEvent('citizen:drag')
AddEventHandler('citizen:drag', function(src)
	if not status.cuffed then
		return
	end
	if status.draged and status.dragedid ~= src then
		disabledrag()
	end
	status.draged = not status.draged
	if status.draged then
		status.dragedid = src
		targetdeadcheck()
	end
end)

RegisterNetEvent('citizen:disabledrag')
AddEventHandler('citizen:disabledrag', function()
	if status.draging then
		status.draging = false
		status.dragingid = nil
		Wait(500)
		ClearPedSecondaryTask(PlayerPedId())
	end
end)

RegisterNetEvent('citizen:doarrested')
AddEventHandler('citizen:doarrested', function()
	setbusy2()
	local ped = PlayerPedId()
	SetCurrentPedWeapon(ped, GetHashKey('WEAPON_UNARMED'), true)
	Citizen.Wait(250)
	loadAnimDict('mp_arrest_paired')
	TaskPlayAnim(ped, 'mp_arrest_paired', 'cop_p2_back_right', 8.0, -8, 3750, 2, 0, false, false, false)
	FreezeEntityPosition(ped, false)
end)

RegisterNetEvent('citizen:getarrested')
AddEventHandler('citizen:getarrested', function(playerheading, playercoords, playerlocation)
	setbusy()
	dpemote(false)
	if not status.cuffed then
		status.cuffed = true
		cuffthread()
		handcuffthread()
		ESX.UI.Menu.CloseAll()
		local PlayerPed = PlayerPedId()
		ESX.SetPlayerData('isCuff', true)
		ESX.SetPlayerState('Cuffed', true)
		SetCurrentPedWeapon(PlayerPed, GetHashKey('WEAPON_UNARMED'), true)
		if playerheading then
			local x, y, z = table.unpack(playercoords + playerlocation * 1.0)
			SetEntityCoords(PlayerPed, x, y, z)
			SetEntityHeading(PlayerPed, playerheading)
		end
		TriggerServerEvent('InteractSound_SV:PlayWithinDistance', 4.0, 'cuff', 1.0)
		Citizen.Wait(250)
		loadAnimDict('mp_arrest_paired')
		TaskPlayAnim(PlayerPed, 'mp_arrest_paired', 'crook_p2_back_right', 8.0, -8, 3750, 2, 0, false, false, false)
		Citizen.Wait(3760)
		loadAnimDict('mp_arresting')
		TaskPlayAnim(PlayerPed, 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
	end
end)

RegisterNetEvent('citizen:douncuffing')
AddEventHandler('citizen:douncuffing', function()
	setbusy2()
	local PlayerPed = PlayerPedId()
	SetCurrentPedWeapon(PlayerPed, GetHashKey('WEAPON_UNARMED'), true)
	Citizen.Wait(250)
	loadAnimDict('mp_arresting')
	TaskPlayAnim(PlayerPed, 'mp_arresting', 'a_uncuff', 8.0, -8, -1, 2, 0, false, false, false)
	Citizen.Wait(5500)
	ClearPedTasks(PlayerPed)
end)

RegisterNetEvent('citizen:getuncuffed')
AddEventHandler('citizen:getuncuffed', function(playerheading, playercoords, playerlocation)
	if status.cuffed then
		dpemote(true)
		undragself()
		local PlayerPed = PlayerPedId()
		local x, y, z = table.unpack(playercoords + playerlocation * 1.0)
		SetEntityCoords(PlayerPed, x, y, z)
		SetEntityHeading(PlayerPed, playerheading)
		Citizen.Wait(250)
		loadAnimDict('mp_arresting')
		TaskPlayAnim(PlayerPed, 'mp_arresting', 'b_uncuff', 8.0, -8, -1, 2, 0, false, false, false)
		Citizen.Wait(5500)
		status.cuffed = nil
		Wait(1000)
		ClearPedTasks(PlayerPed)
		ESX.SetPlayerData('isCuff', false)
		ESX.SetPlayerState('Cuffed', false)
	end
end)

RegisterNetEvent('citizen:putvehicle')
AddEventHandler('citizen:putvehicle', function()
	if status.cuffed then
		local playerPed = PlayerPedId()
		local coords    = GetEntityCoords(playerPed)
		if IsAnyVehicleNearPoint(coords.x, coords.y, coords.z, 5.0) then
			local vehicle = ESX.Game.GetClosestVehicle(coords)
			local roll = GetEntityRoll(vehicle)
			if DoesEntityExist(vehicle) and not (roll > 75.0 or roll < -75.0) then
				local maxSeats = GetVehicleMaxNumberOfPassengers(vehicle)
				local freeSeat = nil

				for i = maxSeats - 1, 0, -1 do
					if IsVehicleSeatFree(vehicle, i) then
						freeSeat = i
						break
					end
				end

				if freeSeat ~= nil and GetVehicleDoorLockStatus(vehicle) ~= 2 then
					if ESX.GetPlayerData().IsInjure then
						StopYechizi = true
						TriggerEvent('animthread', false)
					end
					TaskWarpPedIntoVehicle(playerPed, vehicle, freeSeat)
					disabledrag()
					status.draged = false
					status.put = true
					if ESX.GetPlayerData().IsInjure then
						Citizen.CreateThread(function()
							while status.put do
								Wait(1)
								DisableControlAction(2, Keys['~'], true) -- HandsUP
								DisableControlAction(2, Keys['X'], true) -- HandsUP
								DisableControlAction(2, Keys['LEFTSHIFT'], true) -- HandsUP
								DisableControlAction(2, Keys['R'], true) -- Reload
								DisableControlAction(2, Keys['TOP'], true) -- Open phone (not needed?)
								DisableControlAction(2, Keys['SPACE'], true) -- Jump
								DisableControlAction(2, Keys['Q'], true) -- Cover
								DisableControlAction(2, Keys['TAB'], true) -- Select Weapon
								DisableControlAction(2, Keys['M'], true) -- Select Weapon
								DisableControlAction(2, Keys['F'], true) -- Also 'enter'?
								DisableControlAction(2, Keys['F1'], true) -- Disable phone
								DisableControlAction(2, Keys['F2'], true) -- Inventory
								DisableControlAction(2, Keys['F3'], true) -- Animations
								DisableControlAction(2, Keys['F5'], true)
								DisableControlAction(2, Keys['F6'], true)
								DisableControlAction(2, Keys['E'], true)
								DisableControlAction(2, Keys['L'], true)
								DisableControlAction(2, Keys['P'], true) -- Disable pause screen
								DisableControlAction(2, Keys['LEFTCTRL'], true) -- Disable going stealth
								DisableControlAction(2, 24, true) -- Attack
								DisableControlAction(2, 257, true) -- Attack 2
								DisableControlAction(2, 25, true) -- Aim
								DisableControlAction(2, 263, true) -- Melee Attack 1
								DisableControlAction(2, 59, true) -- Disable steering in vehicle
								DisableControlAction(0, 47, true) -- Disable weapon
								DisableControlAction(0, 264, true) -- Disable melee
								DisableControlAction(0, 257, true) -- Disable melee
								DisableControlAction(0, 140, true) -- Disable melee
								DisableControlAction(0, 141, true) -- Disable melee
								DisableControlAction(0, 142, true) -- Disable melee
								DisableControlAction(0, 143, true) -- Disable melee
								DisableControlAction(0, 75, true) -- Disable exit vehicle
								DisableControlAction(27, 75, true) -- Disable exit vehicle
								DisableControlAction(0, Keys['Q'], true)
								DisableControlAction(0, Keys['PAGEDOWN'], true)
								DisableControlAction(0, Keys['M'], true)
								DisableControlAction(0, Keys['U'], true)
								DisableControlAction(0, Keys['Y'], true)
								DisableControlAction(0, Keys['Z'], true)
								DisableControlAction(0, Keys['B'], true)
								if IsPedInAnyVehicle(PlayerPedId(), true) then
									SetCurrentPedWeapon(PlayerPedId(), GetHashKey("weapon_unarmed"), true)
								end
								if not DoesEntityExist(vehicle) then
									if not status.put then return end
									status.put = false
									if StopYechizi then
										TriggerEvent('animthread', true)
									end
								end
							end
						end)
					end
					Wait(3000)
					TriggerEvent("seatbelt:beband")
				end
			end
		end
	end
end)

AddEventHandler('esx:onPlayerDeath', function(data)
	undragself()
	uncuffself()
end)

AddEventHandler('playerSpawned', function(spawn)
	Wait(1000)
	undragself()
	uncuffself()
end)

exports("cuffplayer", function()
	if IsBusy2 then return end
	if ESX.DoesHaveItem('handcuff', 1) then
		ESX.selectPlayerMenu(function(target)
			if target then
				local player = GetPlayerFromServerId(target)
				if ESX.GetPlayerState(target, 'acuff') or IsEntityPlayingAnim(GetPlayerPed(player), "missfra1mcs_2_crew_react", "handsup_standing_base", 3) or IsEntityPlayingAnim(GetPlayerPed(player), "missminuteman_1ig_2", "handsup_enter", 3) then
					ESX.TriggerServerCallback("citizen:GetPedStatus", function(cuff, isinjure, isdead)
						if not cuff then
							if not isinjure and not isdead then
								local ped = PlayerPedId()
								local targetped = GetPlayerPed(GetPlayerFromServerId(target))
								if GetVehiclePedIsIn(targetped, false) == 0 then
									local coords = GetEntityCoords(ped)
									local targetcoords = GetEntityCoords(targetped)
									local head = GetEntityHeading(ped)
									local location = GetEntityForwardVector(ped)
									if #(coords - targetcoords) < 5.0 then
										setbusy2()
										FreezeEntityPosition(ped, true)
										TriggerServerEvent('citizen:handcuff', target, head, coords, location)
										exports['s_utils']:me('Dast Fard Ro Dast Band Mizane', false)
									else
										ESX.ShowNotification('Fard Az Shoma Dour Ast')
									end
								else
									ESX.ShowNotification('Fard Mored Nazar Savar Mashin Ast')
								end
							else
								ESX.ShowNotification("Fard Morod Nazar Zakhmi Hast")
							end
						else
							ESX.ShowNotification("Shoma Nemitavanid Kasi Ra Ke Cuff Boode Ast Ra Cuff Konid")
						end
					end, target)
				else
					ESX.ShowNotification('Baraye Cuff Kardan Dastaye Fard Bayad Bala Bashad')
				end
			end
		end, 5)
	else
		ESX.ShowNotification('Shoma DastBand Nadarid', 'error')
	end
end)

exports("uncuffplayer", function()
	if IsBusy2 then return end
	if ESX.DoesHaveItem('handcuffkey', 1) then
		ESX.selectPlayerMenu(function(target)
			if target then
				ESX.TriggerServerCallback("citizen:GetPedStatus", function(cuff)
					if cuff then
						local ped = PlayerPedId()
						local targetped = GetPlayerPed(GetPlayerFromServerId(target))
						if GetVehiclePedIsIn(targetped, false) == 0 then
							local coords = GetEntityCoords(ped)
							local targetcoords = GetEntityCoords(targetped)
							local head = GetEntityHeading(ped)
							local location = GetEntityForwardVector(ped)
							if #(coords - targetcoords) < 5.0 then
								setbusy2()
								if status.draging then
									status.draging = false
									status.dragingid = nil
									Wait(300)
									ClearPedSecondaryTask(PlayerPedId())
								end
								ESX.TriggerServerEvent('citizen:uncuff', target, head, coords, location)
								exports['s_utils']:me('Dast Fard Ro Baz Mikone', false)
							else
								ESX.ShowNotification('Fard Az Shoma Dour Ast')
							end
						else
							ESX.ShowNotification('Fard Mored Nazar Savar Mashin Ast')
						end
					else
						ESX.ShowNotification('Dast Fard Mored Nazar Baz Ast')
					end
				end, target)
			end
		end, 5)
	else
		ESX.ShowNotification('Shoma Kilid DastBand Nadarid', 'error')
	end
end)

exports("dragplayer", function()
	if IsBusy2 then return end
	if status.dragingid then
		TriggerServerEvent('citizen:drag', status.dragingid)
		status.dragingid = nil
	else
		ESX.selectPlayerMenu(function(target)
			if not ESX.Game.PlayerExist(target) then return end
			ESX.TriggerServerCallback("citizen:GetPedStatus", function(cuff, isinjure, isdead, drag)
				if cuff then
					if drag then
						if target == status.dragingid then
							TriggerServerEvent('citizen:drag', target)
							status.dragingid = nil
						else
							ESX.ShowNotification('Fard Mored Nazar Drag Ast')
						end
					else
						local ped = PlayerPedId()
						local targetped = GetPlayerPed(GetPlayerFromServerId(target))
						if GetVehiclePedIsIn(targetped, false) == 0 then
							local coords = GetEntityCoords(ped)
							local targetcoords = GetEntityCoords(targetped)
							if #(coords - targetcoords) < 5.0 then
								setbusy2()
								TriggerServerEvent('citizen:drag', target)
								status.dragingid = target
							else
								ESX.ShowNotification('Fard Az Shoma Dour Ast')
							end
						else
							ESX.ShowNotification('Fard Mored Nazar Savar Mashin Ast')
						end
					end
				else
					ESX.ShowNotification('Dast Fard Mored Nazar Baz Ast')
				end
			end, target)
		end, 5)
	end
end)

exports("putinvehicle", function()
	if IsBusy2 then return end
	local target = status.dragingid
	local targetplayer = GetPlayerFromServerId(target)
	if GetVehiclePedIsIn(GetPlayerPed(targetplayer), false) ~= 0 then
		ESX.ShowNotification('Fard Mored Nazar Savar Mashin Ast')
	end
	ESX.TriggerServerCallback("citizen:GetPedStatus", function(cuff, isinjure, isdead, drag)
		if target then
			if cuff then
				if drag then
					local coords = GetEntityCoords(PlayerPedId())
					if IsAnyVehicleNearPoint(coords.x, coords.y, coords.z, 5.0) then
						local vehicle = ESX.Game.GetClosestVehicle(coords)
						if GetVehicleDoorLockStatus(vehicle) ~= 2 then
							TriggerServerEvent('citizen:putvehicle', target)
							status.draging = false
							status.dragingid = nil
							Wait(300)
							ClearPedSecondaryTask(PlayerPedId())
						else
							ESX.ShowNotification('Dar In Mashin Ghofl Ast')
						end
					else
						ESX.ShowNotification('Mashin Dar Kenar Shoma Nist')
					end
				else
					ESX.ShowNotification('Fard Mored Nazar Drag Nist')
				end
			end
		end
	end, target)
end)

exports("putoutvehicle", function(target)
	if IsBusy2 then return end
	ESX.selectPlayerMenu(function(target)
		if not ESX.Game.PlayerExist(target) then return end
		local targetplayer = GetPlayerFromServerId(target)
		if not IsPedSittingInAnyVehicle(GetPlayerPed(targetplayer)) then return end
		if GetVehicleDoorLockStatus(GetVehiclePedIsIn((GetPlayerPed(targetplayer)), false)) ~= 2 then
			TriggerServerEvent('citizen:putoutvehicle', target)
		else
			ESX.ShowNotification('Dar In Mashin Ghofl Ast')
		end
	end, 5, function(target)
		return IsPedInAnyVehicle(GetPlayerPed(GetPlayerFromServerId(target)), false)
	end)
end)

exports('uncuffself', uncuffself)

RegisterNetEvent('search')
AddEventHandler("search", function()
    ESX.selectPlayerMenu(function(src)
		local player = GetPlayerFromServerId(src)
        if not IsPedSittingInAnyVehicle(GetPlayerPed(player)) and not IsPedSittingInAnyVehicle(PlayerPedId()) then
			ESX.TriggerServerCallback("citizen:GetPedStatus", function(cuff, isinjure, isdead, drag)
                if IsEntityPlayingAnim(GetPlayerPed(player), "missfra1mcs_2_crew_react", "handsup_standing_base", 3) or IsEntityPlayingAnim(GetPlayerPed(player), "missminuteman_1ig_2", "handsup_enter", 3) or cuff or isinjure or isdead then
                    local isSearching = true
                    CreateThread(function()
                        while isSearching do
                            Wait(500)
                            if not DoesEntityExist(GetPlayerPed(player)) then
                                isSearching = false
                                break
                            end
                            local dist = ESX.GetDistance(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(player)))
                            if dist > 3.0 then
                                isSearching = false
                                TriggerEvent('codem-inventory:client:closeInventory')
								TriggerServerEvent('codem-inventory:server:ChangePlayerRobStatus', { playerid  = src })
                                break
                            end
                        end
                    end)
					TriggerServerEvent('codem-inventory:server:robplayer', src)
					exports['s_utils']:me('Shoro Be Gashtane Fard Mikone', false)
                else
                    ESX.ShowNotification("Dast Player Mored Nazar Paiin Ast")
                end
            end, src)
        end
    end, 2.0)
end)

RegisterNetEvent('s_jobs:idcard')
AddEventHandler("s_jobs:idcard", function()
    ESX.selectPlayerMenu(function(src)
        OpenIdentityCardMenu(src)
    end, 2.0)
end)

function OpenIdentityCardMenu(player)
    if ESX.PlayerData.job.name ~= nil and Shared[ESX.PlayerData.job.name] then
		exports['s_utils']:me('ID Card Fard Ro Check Mikone', false)
        ESX.TriggerServerCallback('esx:getOtherPlayerDataCard', function(data)
            local nameLabel = nil
            local jobLabel  = nil
            local sexLabel  = nil
            local citizenid = nil

            if data.job.grade_label ~= nil and data.job.grade_label ~= '' then
                jobLabel = 'Job: ' .. data.job.label .. ' - ' .. data.job.grade_label
            else
                jobLabel = 'Job: ' .. data.job.label
            end

            if data.name ~= nil then
                nameLabel = 'Name: ' .. data.name
            else
                nameLabel = 'Name: Unknown'
            end

            if data.sex ~= nil then
                sexLabel = 'Sex: ' .. data.sex
            else
                sexLabel = 'Sex: Unknown'
            end

            if data.identifier ~= nil then
                citizenid = 'Citizen ID: ' .. data.identifier
            else
                citizenid = 'Citizen ID: Unknown'
            end

            local elements = {
                { label = nameLabel, value = nil },
                { label = jobLabel,  value = nil },
                { label = sexLabel,  value = nil },
                { label = citizenid, value = nil },
            }

            ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'citizen_interaction',
                {
                    title    = 'ID Card',
                    align    = 'right',
                    elements = elements,
                }, function(data, menu)
                end, function(data, menu)
                    menu.close()
                end)
        end, player)
    else
        ESX.ShowNotification("Shoma Datresi Kafi Nadarid", 'error')
    end
end