ESX = nil
local IsAnimated = false

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(0)
	end
end)

RegisterNetEvent('esx_customItems:useArmor')
AddEventHandler('esx_customItems:useArmor', function(armor)
	TriggerEvent("mythic_progbar:client:progress", {
		name = "armor_putin",
		duration = 5000,
		label = "Dar Hale Poshidan Armor",
		useWhileDead = false,
		canCancel = true,
		controlDisables = {
			disableMovement = true,
			disableCarMovement = true,
			disableMouse = false,
			disableCombat = true,
		},
		animation = {
			animDict = "rcmfanatic3",
			anim = "kneel_idle_a",
		},
		prop = {
			model = "prop_bodyarmour_03",
		}
	}, function(status)
		if not status then
			ClearPedTasksImmediately(PlayerPedId())
			SetPedArmour(PlayerPedId(), armor or 50)
			ESX.ShowNotification("Shoma Ba Movafaghiat Armor Use Kardid")
		elseif status then
			ClearPedTasksImmediately(PlayerPedId())
		end
	end)
end)

RegisterNetEvent('esx_customItems:onEat')
AddEventHandler('esx_customItems:onEat', function(data)
	Wait(500)
	if ESX.isDeadOrCuff() then return end
	if data then
		if not IsAnimated then
			IsAnimated = true
			local playerPed = PlayerPedId()
			exports['essentialmode']:disableallControl(true)
			TriggerEvent("dpemote:enable", false)
			TriggerEvent("dpclothingAbuse", true)
			Citizen.CreateThread(function()
				local props = {}
				local function attach()
					local coords = GetEntityCoords(playerPed)
					local propList = data.prop

					if data.prop.model then
						propList = { data.prop }
					end

					for _, v in ipairs(propList) do
						ESX.Game.SpawnObject(v.model, {
							x = coords.x,
							y = coords.y,
							z = coords.z + 0.2
						}, function(obj)
							local boneId = v.bone or 18905
							AttachEntityToEntity(obj, playerPed, GetPedBoneIndex(playerPed, boneId), v.pos.x, v.pos.y, v.pos.z, v.rot.x, v.rot.y, v.rot.z, true, true, false, true, 1, true)
							table.insert(props, obj)
						end)
					end
				end

				ESX.Streaming.RequestAnimDict(data.anim.dict, function()
					attach()
					TaskPlayAnim(playerPed, data.anim.dict, data.anim.clip, 8.0, -8, -1, 49, 0, 0, 0, 0)
					Citizen.Wait(data.time)
					IsAnimated = false
					ClearPedSecondaryTask(playerPed)
					for _, obj in ipairs(props) do
						DeleteObject(obj)
					end
					exports['essentialmode']:disableallControl(false)
					TriggerEvent("dpemote:enable", true)
					TriggerEvent("dpclothingAbuse", false)
				end)
			end)
		end
	else
		print("Item Config Peyda Nashod")
	end
end)

RegisterNetEvent('esx_customItems:OnSmokeCigarett')
AddEventHandler('esx_customItems:OnSmokeCigarett', function()
	local ped = PlayerPedId()
	if IsPedInAnyVehicle(ped, false) then
		return
	end
	TaskStartScenarioInPlace(ped, 'WORLD_HUMAN_SMOKING', 0, true)
	local heal = GetEntityHealth(ped)
	ESX.SetEntityHealth(ped, heal - 10)
end)

RegisterNetEvent('esx_customItems:useLockPickl')
AddEventHandler('esx_customItems:useLockPickl', function()
	if ESX.DoesHaveItem('lockpick', 1) then
		if not exports['s_utils']:Checkncz() then
			ESX.selectVehicleMenu(function(vehicle)
				if not vehicle or not DoesEntityExist(vehicle) then
					ESX.ShowNotification("Hich Mashini Nazdik Shoma Nist")
					return
				end
				if GetVehicleDoorLockStatus(vehicle) == 2 then
					TriggerServerEvent('esx_customItems:remove', "lockpick")
					local NetId = NetworkGetNetworkIdFromEntity(vehicle)
					local challenge = false
					challenge = ESX.playMiniGame('whack_flash', {
						total_hits = 5,
						max_misses = 2,
						flash_duration = 680
					})
					if challenge then
						ExecuteCommand("e picklock")
						TriggerEvent("mythic_progbar:client:progress", {
							name = "useLockPickl",
							duration = 30000,
							label = "Dar Hal Baaz Kardan Mashin",
							useWhileDead = false,
							canCancel = false,
							controlDisables = {
								disableMovement = true,
								disableCarMovement = true,
								disableMouse = false,
								disableCombat = true,
							},
						})
						Wait(30000)
						exports['rpemotes']:EmoteCancel()
						exports['s_utils']:UnlockVehicle(vehicle)
						ESX.ShowNotification("Dar Mashin Baz Shod", 'success')
					end
				else
					ESX.ShowNotification("Dar Mashin Morod Nazar Baz Ast")
				end
			end, 2.5)
		else
			ESX.ShowNotification("Shoma Nemitavanid Dar In Makan Dozdi Konid")
		end
	else
		ESX.ShowNotification("Shoma Be LockPick Niyaz Darid")
	end
end)

-- GhayeghBadi
local inTh = false
local jobSpam = false
function GhayeghBadi(job, prop)
    if inTh then return end
    if job and jobSpam then return ESX.ShowNotification('Shoma Har 10 Daghighe Mitavanid 1 Gahyegh Estefade Konid') end
    local coords = GetEntityCoords(PlayerPedId())
    local inwater, waterheight = GetWaterHeight(
        ESX.Math.Round(coords.x, 1),
        ESX.Math.Round(coords.y, 1),
        ESX.Math.Round(coords.z, 1)
    )
    if inwater == 1 then
        if not IsPedInAnyVehicle(PlayerPedId()) then
            inTh = true
            TriggerEvent("mythic_progbar:client:progress", {
                name = "bad",
                duration = math.random(20000, 30000),
                label = "Dar Hal Bad Kardan Ghayegh",
                useWhileDead = false,
                canCancel = true,
                controlDisables = {
                    disableMovement = true,
                    disableCarMovement = true,
                    disableMouse = false,
                    disableCombat = true,
                },
                animation = {
                    task = "CODE_HUMAN_MEDIC_TEND_TO_DEAD",
                },
            }, function(status)
                if not status then
                    jobSpam = true
                    Citizen.SetTimeout(10 * 60 * 1000, function()
                        jobSpam = false
                    end)
                    ClearPedTasksImmediately(GetPlayerPed(-1))
                    if ESX.DoesHaveItem('ghayegh_badi', 1) or job then
                        local coords = GetEntityCoords(PlayerPedId())
                        ESX.Game.SpawnVehicle('dinghy2', coords, GetEntityHeading(PlayerPedId()), function(vehicle)
                            TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
                            TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), GetVehicleNumberPlateText(vehicle))
                            if prop then
                                ESX.Game.SetVehicleProperties(vehicle, prop)
                            end
                            Citizen.CreateThread(function()
                                Citizen.Wait(2000)
                                ESX.SetVehicleFuel(vehicle, 100.0)
                            end)
                            -- if not job then
                            --     Wait(1000)
                            --     ESX.Game.DeleteEntity(vehicle, true, 5 * 60 * 1000)
                            --     Citizen.CreateThread(function()
                            --         local darsad = 100
                            --         ESX.showTextUI('Boat health : ' .. darsad .. '%')
                            --         while true do
                            --             Citizen.Wait(3000)
                            --             if darsad > 0 then
                            --                 darsad = darsad - 1
                            --                 local color = 'lightgreen'
                            --                 if darsad > 60 and darsad < 80 then
                            --                     color = 'lightblue'
                            --                 elseif darsad > 30 and darsad <= 60 then
                            --                     color = 'lightred'
                            --                 elseif darsad <= 30 then
                            --                     color = 'lightgrey'
                            --                 end
                            --                 ESX.showTextUI('Boat health : ' .. darsad .. '%')
                            --             else
                            --                 ESX.hideTextUI()
                            --                 break
                            --             end
                            --         end
                            --     end)
                            -- end
                        end)
                        -- TriggerServerEvent('items:remove', 'ghayegh_badi', 1)
                    end
                elseif status then
                    ClearPedTasksImmediately(GetPlayerPed(-1))
                end
                inTh = false
            end)
        end
    else
        ESX.ShowNotification('Shoma Dar Nazdiki Ab Nistid')
    end
end
exports('GhayeghBadi', GhayeghBadi)

-- Hookah
local hookah = {
	model = `sun_hookah_1`,
	shelangModel = `sun_hookah_2`,
	moasels = {
		tbc_apple = 10,
		tbc_orange = 10,
		tbc_grape = 10,
	},
	smookingTime = 5000,
}

local currentHookah = nil
local moasel = nil
local smoking = false
local function destroyHookah()
    if currentHookah then
        ESX.Game.DeleteObject(currentHookah)
        currentHookah = nil
    end
end

local function createHookah()
    if not currentHookah then
        local coords = exports['s_Jobs']:rayCastPut(hookah.model, 5)
        if coords then
            ESX.Game.SpawnObject(hookah.model, coords, function(object)
                currentHookah = object
                while DoesEntityExist(currentHookah) do
                    Wait(1000)
                    if #(GetEntityCoords(currentHookah) - GetEntityCoords(PlayerPedId())) > 150 then
                        destroyHookah()
                    end
                end
            end)
        end
    end
end

RegisterNetEvent('use:hookah', function()
    if not currentHookah then
        createHookah()
    end
end)

RegisterNetEvent('codem-inventory:client:removeitemtoclientInventory', function(slot, amount)
    Wait(500)
    if not ESX.DoesHaveItem('hookah', 1) then
        destroyHookah()
    end
end)

local function playHookahAnim()
	local ped = PlayerPedId()
	local PlayerCoords = GetEntityCoords(ped)
    local boneIndex = GetPedBoneIndex(ped, 24818)
    local object = ESX.Game.SpawnObject(hookah.shelangModel, vec(PlayerCoords.x + 0.5, PlayerCoords.y + 0.1, PlayerCoords.z + 0.4), nil, true)
    AttachEntityToEntity(object, ped, boneIndex, -0.43, 0.68, 0.18, 0.0, 90.0, 90.0, true, true, false, true, 1, true)
    ESX.Streaming.RequestAnimDict('anim@heists@humane_labs@finale@keycards')
	TaskPlayAnim(ped, 'anim@heists@humane_labs@finale@keycards', 'ped_a_enter_loop', 8.00, -8.00, hookah.smookingTime, 49, 0.00, false, false, false)
    SetTimeout(hookah.smookingTime, function()
        ESX.Game.DeleteObject(object)
        StopAnimTask(PlayerPedId(), 'anim@heists@humane_labs@finale@keycards', 'ped_a_enter_loop', 1.0)
        smoking = false
    end)
end

local hookahEffect = {}
local function activeHookahEffect()
    if hookahEffect.active then
        hookahEffect.value += 0.01
    else
        hookahEffect.active = true
        hookahEffect.value = 0.01
        CreateThread(function()
            while hookahEffect.active do
                ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', hookahEffect.value)
                Wait(1500)
            end
            StopGameplayCamShaking(true)
        end)
        SetTimeout(3 * 60000, function()
            hookahEffect = {}
        end)
    end
end

local armoredHelmetActive = false
local function onSelect(object)
    object = object.entity
    if moasel and moasel > 0 then
        if not smoking then
            moasel -= 1
            smoking = true
            ESX.EntityFaceEntity(PlayerPedId(), object)
            activeHookahEffect()
            TriggerServerEvent('hookah:smoke', ESX.Game.GetPlayersToSend(15.0))
            playHookahAnim()
        end
    else
        local options = {}
        for k, v in pairs(hookah.moasels) do
            if ESX.DoesHaveItem(k, 1) then
                table.insert(options, {label = (ESX.GetItem(k).label or ''), values = k, args = k, icon = ('nui://s_inventory/html/itemimages/%s.png'):format(k)})
            end
        end
        if #options == 0 then
            table.insert(options, {label = 'Shoma Tanbaku Nadarid'})
        end
        lib.registerMenu({
            id = 'useMoasel',
            title = 'Tanbaku',
            options = options
        }, function(selected, scrollIndex, args)
            if args then
                ESX.TriggerServerCallback('esx:removeItem', function(removed)
                    if removed then
                        ESX.EntityFaceEntity(PlayerPedId(), object)
                        Wait(100)
						ExecuteCommand('e mechanic')
                        moasel = hookah.moasels[args]
                        ESX.chatMessage('Tanbaku Estefade Shod')
						Wait(10000)
						exports['rpemotes']:EmoteCancel()
                    end
                end, args, 1)
            end
        end)
        lib.showMenu('useMoasel')
    end
end

CreateThread(function()
    exports['ox_target']:addModel({
        hookah.model,
    },{
        {
            label = 'کشیدن',
            canInteract = function()
                return moasel and moasel > 0
            end,
            onSelect = onSelect
        },{
            label = 'چاغ کردن',
            canInteract = function()
                return not (moasel and moasel > 0)
            end,
            onSelect = onSelect
        }
        ,{
            label = 'برداشتن',
            canInteract = function(entity)
                return entity == currentHookah
            end,
            onSelect = function(entity)
                destroyHookah()
            end
        }
    })
end)

RegisterNetEvent('hookah:smoke_cl', function(player)
    if ESX.Game.DoesPlayerExist(player) then
        local ped = GetPlayerPed(GetPlayerFromServerId(player))
        local smoke = UseParticleFxAsset('core')
        local part = StartParticleFxLoopedOnEntityBone('exp_grd_bzgas_smoke', ped, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, GetPedBoneIndex(ped, 20279), 5.0, 0.0, 0.0, 0.0)
        exports['xsound']:PlayUrl('hookah'.. 1, './sounds/hookah.ogg', 0.1)
        Wait(5000)
        StopParticleFxLooped(smoke, 1)
        Wait(7000)
        RemoveParticleFxFromEntity(ped)
    end
end)

--------------
local kos = false

function Masti(strength, durationMinutes)
	local drunkTypes = {
		"move_m@drunk@slightlydrunk",
		"move_m@drunk@moderatedrunk",
		"move_m@drunk@verydrunk"
	}
	local playerPed = PlayerPedId()
	local drunkAnim = drunkTypes[strength] or drunkTypes[2]
	RequestAnimSet(drunkAnim)
	while not HasAnimSetLoaded(drunkAnim) do
		Citizen.Wait(0)
	end
	DoScreenFadeOut(1000)
	Citizen.Wait(1000)
	SetTimecycleModifier("Drunk")
	SetPedMotionBlur(playerPed, true)
	SetPedIsDrunk(playerPed, true)
	ShakeGameplayCam("DRUNK_SHAKE", strength * 0.5)
	DoScreenFadeIn(1000)
	local duration = durationMinutes * 60000
	local timer = GetGameTimer() + duration
	while GetGameTimer() < timer do
		Citizen.Wait(1000)
		if math.random(1, 100) < 20 then
			AnimpostfxPlay("DrugsDrivingOut", 3000, false)
		end
		SetPedMovementClipset(playerPed, drunkAnim, true)
		kos = true
	end
	ClearTimecycleModifier()
	ResetPedMovementClipset(playerPed, 0)
	SetPedMotionBlur(playerPed, false)
	SetPedIsDrunk(playerPed, false)
	ShakeGameplayCam("DRUNK_SHAKE", 0.0)
	kos = false
end

RegisterNetEvent('esx_customItems:UseAlcohol')
AddEventHandler('esx_customItems:UseAlcohol', function(type, time)
	Citizen.Wait(10000)
	Masti(type, time)
	-- TriggerServerEvent('weaponry:server:remove:stress', 30)
end)

function ragdollkos()
	if not ESX.isDead() then
		if kos then
			Wait(200)
			SetPedToRagdoll(PlayerPedId(), 5000, 5000, 0, 0, 0, 0)
		end
	end
end

AddEventHandler('KeyDown:space', ragdollkos)

local fov_max = 70.0
local fov_min = 5.0    -- max zoom level (smaller fov is more zoom)
local zoomspeed = 10.0 -- camera zoom speed
local speed_lr = 8.0   -- speed by which the camera pans left-right
local speed_ud = 8.0   -- speed by which the camera pans up-down
local binoculars = false
local fov = (fov_max + fov_min) * 0.5
local Keys = {
	["BACKSPACE"] = 177,
	["X"] = 73,
}
local storeBinoclarKey = Keys["BACKSPACE"]

RegisterNetEvent('binoculars:Activate')
AddEventHandler('binoculars:Activate', function()
	if not ESX.isCuff() and not ESX.isDead() then
		binoculars = not binoculars
		Citizen.CreateThread(function()
			while binoculars do
				Citizen.Wait(10)
				local lPed = GetPlayerPed(-1)
				if binoculars and not (IsPedSittingInAnyVehicle(lPed)) then
					Citizen.CreateThread(function()
						TaskStartScenarioInPlace(GetPlayerPed(-1), "WORLD_HUMAN_BINOCULARS", 0, 1)
						PlayAmbientSpeech1(GetPlayerPed(-1), "GENERIC_CURSE_MED", "SPEECH_PARAMS_FORCE")
					end)

					Wait(2000)


					local scaleform = RequestScaleformMovie("BINOCULARS")

					while not HasScaleformMovieLoaded(scaleform) do
						Citizen.Wait(10)
					end

					local lPed = GetPlayerPed(-1)
					local vehicle = GetVehiclePedIsIn(lPed)
					local cam = CreateCam("DEFAULT_SCRIPTED_FLY_CAMERA", true)

					AttachCamToEntity(cam, lPed, 0.0, 0.0, 1.0, true)
					SetCamRot(cam, 0.0, 0.0, GetEntityHeading(lPed))
					SetCamFov(cam, fov)
					RenderScriptCams(true, false, 0, 1, 0)
					PushScaleformMovieFunction(scaleform, "SET_CAM_LOGO")
					PushScaleformMovieFunctionParameterInt(0)
					PopScaleformMovieFunctionVoid()

					while binoculars and not IsEntityDead(lPed) and (GetVehiclePedIsIn(lPed) == vehicle) and true and not ESX.isCuff() and not ESX.isDead() do
						if IsControlJustPressed(0, storeBinoclarKey) or IsControlJustPressed(0, Keys['X']) then
							PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
							ClearPedTasks(GetPlayerPed(-1))
							binoculars = false
						end

						local zoomvalue = (1.0 / (fov_max - fov_min)) * (fov - fov_min)
						CheckInputRotation(cam, zoomvalue)
						TriggerEvent('s_hud:show/hide', 'hide')
						DisplayRadar(false)
						HandleZoom(cam)
						HideHUDThisFrame()
						DrawScaleformMovieFullscreen(scaleform, 255, 255, 255, 255)
						Citizen.Wait(1)
					end

					binoculars = false
					TriggerEvent('s_hud:show/hide', 'show')
					DisplayRadar(true)
					fov = (fov_max + fov_min) * 0.5
					RenderScriptCams(false, false, 0, 1, 0)
					SetScaleformMovieAsNoLongerNeeded(scaleform)
					DestroyCam(cam, false)
					SetNightvision(false)
					SetSeethrough(false)
				end
			end
		end)
	end
end)

function HideHUDThisFrame()
	HideHelpTextThisFrame()
	-- HideHudAndRadarThisFrame()
	HideHudComponentThisFrame(1) -- Wanted Stars
	HideHudComponentThisFrame(2) -- Weapon icon
	HideHudComponentThisFrame(3) -- Cash
	HideHudComponentThisFrame(4) -- MP CASH
	HideHudComponentThisFrame(6)
	HideHudComponentThisFrame(7)
	HideHudComponentThisFrame(8)
	HideHudComponentThisFrame(9)
	HideHudComponentThisFrame(13) -- Cash Change
	HideHudComponentThisFrame(11) -- Floating Help Text
	HideHudComponentThisFrame(12) -- more floating help text
	HideHudComponentThisFrame(15) -- Subtitle Text
	HideHudComponentThisFrame(18) -- Game Stream
	HideHudComponentThisFrame(19) -- weapon wheel
end

function CheckInputRotation(cam, zoomvalue)
	local rightAxisX = GetDisabledControlNormal(0, 220)
	local rightAxisY = GetDisabledControlNormal(0, 221)
	local rotation = GetCamRot(cam, 2)
	if rightAxisX ~= 0.0 or rightAxisY ~= 0.0 then
		new_z = rotation.z + rightAxisX * -1.0 * (speed_ud) * (zoomvalue + 0.1)
		new_x = math.max(math.min(20.0, rotation.x + rightAxisY * -1.0 * (speed_lr) * (zoomvalue + 0.1)), -89.5)
		SetCamRot(cam, new_x, 0.0, new_z, 2)
	end
end

function HandleZoom(cam)
	local lPed = GetPlayerPed(-1)
	if not (IsPedSittingInAnyVehicle(lPed)) then
		if IsControlJustPressed(0, 241) then -- Scrollup
			fov = math.max(fov - zoomspeed, fov_min)
		end
		if IsControlJustPressed(0, 242) then
			fov = math.min(fov + zoomspeed, fov_max) -- ScrollDown
		end
		local current_fov = GetCamFov(cam)
		if math.abs(fov - current_fov) < 0.1 then
			fov = current_fov
		end
		SetCamFov(cam, current_fov + (fov - current_fov) * 0.05)
	else
		if IsControlJustPressed(0, 17) then -- Scrollup
			fov = math.max(fov - zoomspeed, fov_min)
		end
		if IsControlJustPressed(0, 16) then
			fov = math.min(fov + zoomspeed, fov_max) -- ScrollDown
		end
		local current_fov = GetCamFov(cam)
		if math.abs(fov - current_fov) < 0.1 then -- the difference is too small, just set the value directly to avoid unneeded updates to FOV of order 10^-5
			fov = current_fov
		end
		SetCamFov(cam, current_fov + (fov - current_fov) * 0.05) -- Smoothing of camera zoom
	end
end
