---@diagnostic disable: undefined-global, undefined-field, param-type-mismatch, lowercase-global

local yeniProp, arac = nil, nil
local aracParcalamaAktif, islemDevamEdiyor, clientcooldown = false, false, configchopshop.startCoolDownPlayerJoinig
local kapiSayisi, islem = 0, 0
local parcalamaNokta = configchopshop.Coords
local arkaKapi = false

Citizen.CreateThread(function()
	while true do
		local time = 1000
		if aracParcalamaAktif then
			local playerPed = PlayerPedId()
			local playerKordinat = GetEntityCoords(playerPed)
			local mesafe = #(playerKordinat - vector3(aracParcaNokta[islem]["kordinat"]["x"], aracParcaNokta[islem]["kordinat"]["y"], aracParcaNokta[islem]["kordinat"]["z"]))
			if mesafe < 18 then
				time = 1
				DrawMarker(2, aracParcaNokta[islem]["kordinat"]["x"], aracParcaNokta[islem]["kordinat"]["y"], aracParcaNokta[islem]["kordinat"]["z"] - 0.5, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.3, 0.3, 0.3, 255, 0, 0, 100, false, true, 2, false, false, false, false)
				if mesafe < 2 and not islemDevamEdiyor then
					DrawText3D(aracParcaNokta[islem]["kordinat"]["x"], aracParcaNokta[islem]["kordinat"]["y"], aracParcaNokta[islem]["kordinat"]["z"] - 0.2, "~w~~g~[E]~w~ " .. aracParcaNokta[islem]["marker-label"])
					if IsControlJustPressed(1, 38) then
						islemDevamEdiyor = true
						SetEntityHeading(playerPed, aracParcaNokta[islem]["kordinat"]["h"])
						if aracParcaNokta[islem]["prop"] == "sil" and aracParcaNokta[islem]["prop"] ~= "son" then
							DeleteEntity(yeniProp)
							if aracParcaNokta[islem]["prop"] == "sil" then
								yeniProp = CreateObject(`prop_cs_cardbox_01`, aracParcaNokta[islem]["kordinat"]["x"], aracParcaNokta[islem]["kordinat"]["y"], aracParcaNokta[islem]["kordinat"]["z"], false, true)
								SetEntityCollision(yeniProp, false, false)
								PlaceObjectOnGroundProperly(yeniProp)
								if DoesEntityExist(yeniProp) then
									AttachEntityToEntity(yeniProp, playerPed, GetPedBoneIndex(playerPed, 28422), 0.0, -0.03, 0.0, 5.0, 0.0, 0.0, true, true, false, true, 1, true)
									ClearPedTasks(PlayerPedId())
								end
							end
						end

						if aracParcaNokta[islem]["animasyon"]["seneryo"] then
							TaskStartScenarioInPlace(playerPed, aracParcaNokta[islem]["animasyon"]["seneryo-anim"], 0,
								true)
						else
							RequestAnimDictScript(aracParcaNokta[islem]["animasyon"]["anim-disc"], function()
								TaskPlayAnim(playerPed, aracParcaNokta[islem]["animasyon"]["anim-disc"], aracParcaNokta[islem]["animasyon"]["anim-name"], 8.0, 8.0, -1, 33, 0, 0, 0, 0)
							end)
						end

						if aracParcaNokta[islem]["parca-native-no"] then
							SetVehicleDoorOpen(arac, aracParcaNokta[islem]["parca-native-no"], false, false)
						end

						TriggerEvent("mythic_progbar:client:progress", {
							name = aracParcaNokta[islem]["kod-isim"],
							duration = aracParcaNokta[islem]["time"],
							label = aracParcaNokta[islem]["progressbar-label"],
							useWhileDead = false,
							canCancel = false,
							controlDisables = {
								disableMovement = true,
								disableCarMovement = true,
								disableMouse = false,
								disableCombat = true,
							}
						}, function(status)
							if not status then
								ClearPedTasksImmediately(playerPed)
								if aracParcaNokta[islem]["prop"] ~= "sil" and aracParcaNokta[islem]["prop"] ~= "son" then
									yeniProp = CreateObject(GetHashKey(aracParcaNokta[islem]["prop"]), aracParcaNokta[islem]["kordinat"]["x"], aracParcaNokta[islem]["kordinat"]["y"], aracParcaNokta[islem]["kordinat"]["z"], false, true)
									SetEntityCollision(yeniProp, false, false)
									PlaceObjectOnGroundProperly(yeniProp)
									if DoesEntityExist(yeniProp) then
										AttachEntityToEntity(yeniProp, playerPed,
											GetPedBoneIndex(playerPed, aracParcaNokta[islem]["entity-attach"]["bone"]),
											aracParcaNokta[islem]["entity-attach"]["xPos"],
											aracParcaNokta[islem]["entity-attach"]["yPos"],
											aracParcaNokta[islem]["entity-attach"]["zPos"],
											aracParcaNokta[islem]["entity-attach"]["xRot"],
											aracParcaNokta[islem]["entity-attach"]["yRot"],
											aracParcaNokta[islem]["entity-attach"]["zRot"], true, true, false, true, 1,
											true)
										ClearPedTasks(PlayerPedId())
									end

									RequestAnimDictScript(aracParcaNokta[islem]["prop-anim"]["prop-dics"], function()
										TaskPlayAnim(playerPed, aracParcaNokta[islem]["prop-anim"]["prop-dics"], aracParcaNokta[islem]["prop-anim"]["prop-name"], 8.0, 8.0, -1, 50, 0, false, false, false)
									end)
								elseif aracParcaNokta[islem]["prop"] == "sil" then
									DeleteEntity(yeniProp)
								end

								if aracParcaNokta[islem]["parca-native-no"] then
									SetVehicleDoorBroken(arac, aracParcaNokta[islem]["parca-native-no"], true)
								end

								if islem == #aracParcaNokta then
									aracParcalamaAktif = false
									FinishedChopping()
								end
								islemDevamEdiyor = false
								islem = islem + 1
								if not arkaKapi and islem == 4 then
									islem = islem + 4
								end
							else
								islemDevamEdiyor = false
								ClearPedTasksImmediately(playerPed)
								if IsEntityAttachedToEntity(yeniProp, playerPed) then
									DeleteEntity(yeniProp)
									ClearPedSecondaryTask(playerPed)
								end
							end
						end)
					end
				end
			elseif aracParcalamaAktif then
				aracParcalamaAktif = false
				if IsEntityAttachedToEntity(yeniProp, playerPed) then
					DeleteEntity(yeniProp)
					ClearPedSecondaryTask(playerPed)
				end
				ESX.Game.DeleteVehicle(arac)
				ESX.ShowNotification("You Left The Zone!")
			end
		end
		Citizen.Wait(time)
	end
end)

Citizen.CreateThread(function()
	if configchopshop.ShowBlip then
		local blip = AddBlipForCoord(parcalamaNokta.x, parcalamaNokta.y, parcalamaNokta.z)
		SetBlipSprite(blip, 380)
		SetBlipScale(blip, 0.7)
		SetBlipColour(blip, 6)
		SetBlipAsShortRange(blip, true)
		BeginTextCommandSetBlipName('STRING')
		AddTextComponentSubstringPlayerName(configchopshop.BlipName)
		EndTextCommandSetBlipName(blip)
	end
end)

local Timer = 0
Citizen.CreateThread(function()
	while true do
		local time = 1000
		local playerPed = PlayerPedId()
		local playerKordinat = GetEntityCoords(playerPed)
		local mesafe = #(playerKordinat - vector3(parcalamaNokta.x, parcalamaNokta.y, parcalamaNokta.z))
		local vehicleName = string.lower(GetDisplayNameFromVehicleModel(GetEntityModel(GetVehiclePedIsIn(playerPed, false))))
		if not aracParcalamaAktif and mesafe then
			if IsPedSittingInAnyVehicle(PlayerPedId()) then
				if mesafe < 25.0 then
					time = 1
					DrawMarker(20, parcalamaNokta.x, parcalamaNokta.y, parcalamaNokta.z, 0, 0, 0, 0, 0, 0, 0.5, 0.5, 0.5, 255, 0, 0, 155, 0, 0, 2, 0, 0, 0, 0)
					if mesafe < 1.2 then
						DrawText3D(parcalamaNokta.x, parcalamaNokta.y, parcalamaNokta.z - 0.1, "~w~~g~[E]~w~ Chop The Vehicle")
						if IsControlJustPressed(0, 46) and not clientcooldown and GetGameTimer() - Timer > 3000 then
							if not ESX.jobs2[ESX.PlayerData.job.name] then
								local Price = exports['s_vehicleshop']:GetVehiclePrice(vehicleName)
								if not Price then
									DoChop = true
								elseif Price < 70000 then
									ESX.ShowNotification('Price Mashin Zir $70000 Ast')
									DoChop = false
								else
									DoChop = true
								end
								if DoChop then
									ESX.TriggerServerCallback('chopshop:server:isChopped', function(choped)
										if not choped then
											Timer = GetGameTimer()
											ESX.TriggerServerCallback('s_vehicles:server:OwnedCar', function(cf, cf2)
												if (not cf) and cf2 then
													StartChopThisCar()
												else
													ESX.ShowNotification(
														"Shoma Nemitavanid Mashin Khod Ya Gang Ra Chop Konid")
												end
											end, GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId(), false)))
										else
											ESX.ShowNotification("In Mashin Ghabel Chop Shodan Nist")
										end
									end, GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId(), false)))
								end
							else
								ESX.ShowNotification('Shoma On-Duty Nmitvanid In Kar Ra Anjam Dahid')
							end
						elseif IsControlJustPressed(0, 46) and clientcooldown then
							ESX.ShowNotification('Come Back Later')
						end
					end
				end
			end
		end
		Citizen.Wait(time)
	end
end)

Citizen.CreateThread(function()
	while true do
		if clientcooldown then
			Citizen.Wait(configchopshop.clientCooldown)
			clientcooldown = false
		end
		Citizen.Wait(1000)
	end
end)

local class = 0
function StartChopThisCar()
	local playerPed = PlayerPedId()
	arac = GetVehiclePedIsIn(playerPed, false)
	class = GetVehicleClass(arac)
	arkaKapi = false
	if class ~= 8 and not configchopshop.VehicleBlacklist[GetDisplayNameFromVehicleModel(GetEntityModel(arac))] then
		islem = 1

		for i = 0, 5 do
			if DoesVehicleHaveDoor(arac, i) then
				kapiSayisi = kapiSayisi + 1
				SetVehicleDoorOpen(arac, i, false, true)
			end
		end

		if kapiSayisi >= 4 then
			arkaKapi = true
		end

		SetEntityCoords(arac, parcalamaNokta.x, parcalamaNokta.y, parcalamaNokta.z)
		FreezeEntityPosition(arac, true)
		SetEntityHeading(arac, parcalamaNokta.w)
		-- SetEntityAsMissionEntity(arac, true, true)
		TaskLeaveVehicle(playerPed, arac, 256)
		SetVehicleDoorsLocked(arac, 2)
		aracParcalamaAktif = true
		clientcooldown = true
		-- ESX.TriggerServerEvent("tgiann-chopshop:setcd")
	else
		ESX.ShowNotification('You cannot do this with a motorcycle!')
	end
end

function FinishedChopping()
	aracParcalamaAktif = false
	local plate = ESX.GetPlate(arac)
	ESX.Game.DeleteVehicle(arac)
	ESX.TriggerServerEvent("tgiann-aracparcalama:esya-verme", plate)
end

function DrawText3D(x, y, z, text)
	SetTextScale(0.30, 0.30)
	SetTextFont(0)
	SetTextProportional(1)
	SetTextColour(255, 255, 255, 215)
	SetTextEntry("STRING")
	SetTextCentre(true)
	AddTextComponentString(text)
	SetDrawOrigin(x, y, z, 0)
	DrawText(0.0, 0.0)
	local factor = (string.len(text)) / 250
	DrawRect(0.0, 0.0 + 0.0125, 0.017 + factor, 0.03, 0, 0, 0, 75)
	ClearDrawOrigin()
end

function RequestAnimDictScript(animDict, cb)
	if not HasAnimDictLoaded(animDict) then
		RequestAnimDict(animDict)

		while not HasAnimDictLoaded(animDict) do
			Citizen.Wait(1)
		end
	end

	if cb ~= nil then
		cb()
	end
end
