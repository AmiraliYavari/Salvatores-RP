inEvent, isInjure, isDead, extraTimeUsed, signalSended, timer, deathId, isAnimPlayed, isCarry = false, false, false,
	false, false, 0, nil, false, false
medicPauseAnim = false

AddEventHandler('event', function(state)
	inEvent = state
end)

AddEventHandler('playerSpawned', function()
	exports.spawnmanager:setAutoSpawn(false) -- Keep it disabled
end)

AddEventHandler('medic:animthread', function(state)
	isCarry = state
	medicPauseAnim = state
end)

AddEventHandler('s_loading:Loaded', function()
	ESX.TriggerServerCallback('esx_ambulancejob:getDeathStatus', function(isDead)
		if isDead then
			-- ESX.ShowNotification('Shoma Akharin Bar Ke DC Dadid, Morde Boodid!')
			Wait(1500)
			ESX.SetEntityHealth(PlayerPedId(), 0)
		end
	end)
end)

local function DrawGenericTextThisFrame(text)
	SetTextFont(4)
	SetTextScale(0.45, 0.45)
	SetTextColour(185, 185, 185, 255)
	SetTextDropshadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
	BeginTextCommandDisplayText('STRING')
	AddTextComponentSubstringPlayerName(text)
	EndTextCommandDisplayText(0.435, 0.805)
end

local function DrawGenericTextThisFrame2(text)
	SetTextFont(4)
	SetTextScale(0.0, 0.5)
	SetTextColour(255, 255, 255, 255)
	SetTextDropshadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
	SetTextCentre(true)
	SetTextEntry("STRING")
	AddTextComponentString(text)
	DrawText(0.5, 0.75)
end

local function disableControlActionThread()
	CreateThread(function()
		while isInjure or isDead do
			Wait(0)
			if isInjure then
				if not signalSended then
					DrawGenericTextThisFrame('Press [~b~G~s~] To Send Distress Signal')
				end
			elseif isDead then
				DisableAllControlActions(0)
				EnableControlAction(0, Keys['G'], true)
				EnableControlAction(0, Keys['T'], true)
				EnableControlAction(0, Keys['E'], true)
			end
			if timer and ESX.Math.Round((timer.time - GetGameTimer()) / 1000) > 0 then
				if timer.type == 1 then
					DrawGenericTextThisFrame2(('You Will Bleed Out in ~b~%s ~w~Seconds'):format(ESX.Math.Round((timer.time - GetGameTimer()) /
					1000)))
				elseif timer.type == 2 then
					DrawGenericTextThisFrame2(('Respawn Available in ~b~%s ~w~Seconds'):format(ESX.Math.Round((timer.time - GetGameTimer()) /
					1000)))
				end
			end
		end
	end)
end

local function Finish()
	local tripped = false
	repeat
		Wait(0)
		if (GetCutsceneTotalDuration() - GetCutsceneTime() <= 250) then
			DoScreenFadeOut(250)
			tripped = true
		end
	until not IsCutscenePlaying()
	if (not tripped) then
		DoScreenFadeOut(100)
		Wait(150)
	end
	return
end

local function CreateCutscene(coords)
	StartCutsceneAtCoords(coords, 0)
	DoScreenFadeIn(250)
end

function PlayCutscene(cut, coords)
	while not HasThisCutsceneLoaded(cut) do
		RequestCutsceneWithPlaybackList(cut, 29, 8)
		Wait(0)
	end
	CreateCutscene(coords)
	Finish()
	RemoveCutscene()
	DoScreenFadeIn(500)
end

local function StartFereshte()
	SetCutsceneTriggerArea(0.0, 0.0, 0.0, 0.0, 121.6249, 0.0);
	local x = AddNavmeshBlockingObject(-1314.997, -1721.084, 1.1493, 100.0, 100.0, 100.0, 0.0, false, 7)
	SetPedNonCreationArea(-1324.736, -1756.909, -10.0, -1299.695, -1688.181, 10.0)
	SetOverrideWeather('CLEARING')
	SetTransitionTimecycleModifier("Kifflom", 1.0)
	NetworkOverrideClockTime(18, 0, 0)
	N_0xfb680d403909dc70(1, PlayerId() + 32)
	SetRainLevel(0.0)
	PlayCutscene('MP_INT_MCS_18_A2', vector3(-1314.997, -1721.084, 1.1493))
	ClearTimecycleModifier()
	ClearPedNonCreationArea()
	RemoveNavmeshBlockingObject(x)
end

local function startDeathAnimThread()
	local ped = PlayerPedId()
	local coords, heading = GetEntityCoords(ped), GetEntityHeading(ped)
	SetEntityCoordsNoOffset(ped, coords, false, false, false, true)
	NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, heading, true, false)
	ESX.SetEntityHealth(ped, 150)
	SetPlayerInvincible(ped, false)
	SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
	CreateThread(function()
		ESX.Streaming.RequestAnimDict(Shared.ambulance.config.anim.injure.dict, function()
			while isInjure do
				if not medicPauseAnim then
					isAnimPlayed = true
					TaskPlayAnim(ped, Shared.ambulance.config.anim.injure.dict, Shared.ambulance.config.anim.injure.name,
						8.0, 0, -1, 1, 1.0, false, false, false)
				elseif medicPauseAnim and isAnimPlayed then
					isAnimPlayed = false
					ClearPedTasksImmediately(ped)
				end
				Wait(10)
			end
			ClearPedTasks(ped)
		end)
	end)
end

local function updateStates(dontUpdateState)
    ESX.SetPlayerData('IsInjure', isInjure)
    ESX.SetPlayerState('isInjure', isInjure)
    ESX.SetPlayerData('IsDead', isDead)
    ESX.SetPlayerState('isDead', isDead)
	if not dontUpdateState then
		TriggerServerEvent('medic:setDeathState', isInjure, isDead)
	end
end

local function respawn(coords, fullHP, fullFood, dontUpdateState, byMedic)
	StopScreenEffect('DeathFailOut')
	DoScreenFadeOut(500)
	-- TriggerServerEvent('police:setSCState', false)
	Wait(700)
	local ped = PlayerPedId()
	if not coords then
		coords, heading = GetEntityCoords(ped), GetEntityHeading(ped)
	end
	isDead = false
	isInjure = false
	deathId = nil
	updateStates(dontUpdateState)
	dpemtoes(true)
	exports['essentialmode']:disablecontrol('x')
	SetPedArmour(ped, 0)
	SetEntityCoordsNoOffset(ped, coords, false, false, false, true)
	NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, coords.w or heading, true, false)
	SetPlayerInvincible(ped, false)
	ClearPedBloodDamage(ped)
	SetPedDiesInWater(ped, true)
	-- if not fullHP then
	-- 	ESX.SetEntityHealth(ped, 150)
	-- else
		ESX.SetEntityHealth(ped, GetEntityMaxHealth(ped))
	-- end
	if fullFood then
		TriggerEvent('esx_status:set', 'hunger', 1000000)
		TriggerEvent('esx_status:set', 'thirst', 1000000)
	end
	DoScreenFadeIn(500)
	if byMedic then
		lib.progressCircle({
			duration = 5000,
			position = 'bottom',
			useWhileDead = false,
			canCancel = false,
			disable = {
				car = true,
				move = true,
				combat = true,
			},
		})
	end
end

local function removeItem()
	if isDead then
		ESX.TriggerServerCallback('medic:removeItem', function()
			ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin, jobSkin)
				if skin.sex == 0 then
					TriggerEvent('skinchanger:loadClothes', skin, Shared.ambulance.config.AfterDeathClothe.skin_male)
				else
					TriggerEvent('skinchanger:loadClothes', skin, Shared.ambulance.config.AfterDeathClothe.skin_female)
				end
			end)
			local respawnLocation = nil
			for k, v in pairs(Shared.ambulance.config.RespawnPoint) do
				local distance = #(GetEntityCoords(PlayerPedId()) - v.xyz)
				if not respawnLocation or distance < respawnLocation.distance then
					respawnLocation = { distance = distance, v = v }
				end
			end
			respawn(respawnLocation.v)
		end)
	end
end

local function deathThread(data, kill)
	ESX.UI.Menu.CloseAll()
	if IsPauseMenuActive() then
		SetPauseMenuActive(false)
	end
	TriggerEvent('esx_status:set', 'hunger', 500000)
	TriggerEvent('esx_status:set', 'thirst', 500000)
	isCarry, medicPauseAnim = false, false
	if not isInjure and not isDead then
		extraTimeUsed, signalSended = false, false
		isInjure = true
		deathId = data.deathId
		dpemtoes(false)
		exports['essentialmode']:disablecontrol('x', true)
		StartScreenEffect('DeathFailOut', 0, true)
		SetPedDiesInWater(PlayerPedId(), false)
		disableControlActionThread()
		startDeathAnimThread()
		timer = {
			type = 1,
			time = GetGameTimer() + Shared.ambulance.config.newLifeTimer,
		}
		SetTimeout(Shared.ambulance.config.newLifeTimer, function()
			if isInjure and deathId == data.deathId then
				if extraTimeUsed then
					SetTimeout(Shared.ambulance.config.extraTimeAdd, function()
						if isInjure and deathId == data.deathId then
							deathThread(data, true)
						end
					end)
				else
					deathThread(data, true)
				end
			end
		end)
	elseif not isDead then
		if data then
			deathId = data.deathId
		end
		isDead = true
		if kill then
			ESX.SetEntityHealth(PlayerPedId(), 0)
		end
		isInjure = false
		extraTimeUsed, signalSended = false, false
		timer = {
			type = 2,
			time = GetGameTimer() + Shared.ambulance.config.respawnTimer,
		}
		SetTimeout(Shared.ambulance.config.respawnTimer, function()
			if isDead and deathId == data.deathId then
				DoScreenFadeOut(1000)
				Wait(1000)
				removeItem()
				Wait(2000)
				StartFereshte()
			end
		end)
	end
	updateStates()
end

AddEventHandler('esx:onPlayerDeath', function(data)
	if not inEvent then
		Wait(1500)
		deathThread(data)
	end
end)

AddEventHandler('KeyDown:g', function()
	if isInjure and not signalSended then
		signalSended = true
		TriggerServerEvent('request_medicjob:addreq')
		SetTimeout(5 * 60 * 1000, function()
			if isInjure and signalSended then
				signalSended = false
			end
		end)
	end
end)

RegisterNetEvent('medic:revive', function(force, ...)
	if isInjure or isDead or force then
		respawn(...)
		TriggerServerEvent('request_medicjob:creqs')
	end
end)

RegisterNetEvent('medic:forceNewLife', function()
	if isDead then
		removeItem()
	end
end)

RegisterNetEvent('medic:heal')
AddEventHandler('medic:heal', function(healType, quiet)
	local playerPed = PlayerPedId()
	local maxHealth = GetEntityMaxHealth(playerPed)

	if healType == 'small' then
		local health = GetEntityHealth(playerPed)
		local newHealth = math.min(maxHealth, math.floor(health + maxHealth / 8))
		ESX.SetEntityHealth(playerPed, newHealth)
	elseif healType == 'big' then
		ESX.SetEntityHealth(playerPed, maxHealth)
	end

	if not quiet then
		ESX.ShowNotification('Shoma Heal Shodid')
	end
end)

RegisterCommand('extratime', function()
	if isInjure and not extraTimeUsed then
		extraTimeUsed = true
		timer.time = timer.time + Shared.ambulance.config.extraTimeAdd
	end
end, false)

RegisterNetEvent('medic:useItem', function(itemName)
	ESX.UI.Menu.CloseAll()

	if itemName == 'medikit' then
		local lib, anim = 'anim@heists@narcotics@funding@gang_idle', 'gang_chatting_idle01' -- TODO better animations
		local playerPed = PlayerPedId()

		ESX.Streaming.RequestAnimDict(lib, function()
			TaskPlayAnim(playerPed, lib, anim, 8.0, -8.0, -1, 0, 0, false, false, false)

			Citizen.Wait(500)
			while IsEntityPlayingAnim(playerPed, lib, anim, 3) do
				Citizen.Wait(0)
				DisableAllControlActions(0)
			end

			TriggerEvent('medic:heal', 'big', true)
		end)
	elseif itemName == 'bandage' then
		local lib, anim = 'anim@heists@narcotics@funding@gang_idle', 'gang_chatting_idle01' -- TODO better animations
		local playerPed = PlayerPedId()

		ESX.Streaming.RequestAnimDict(lib, function()
			TaskPlayAnim(playerPed, lib, anim, 8.0, -8.0, -1, 0, 0, false, false, false)

			Citizen.Wait(500)
			while IsEntityPlayingAnim(playerPed, lib, anim, 3) do
				Citizen.Wait(0)
				DisableAllControlActions(0)
			end

			TriggerEvent('medic:heal', 'small', true)
		end)
	end
end)
