local fishing = false
local tOut = 0
local memeh = false

local spam = false
local canFishing = 0
RegisterNetEvent('fishing:start', function()
	if spam then return ESX.ShowNotification('Spam Nakonid') end
	spam = true
	Citizen.SetTimeout(5000, function()
		spam = false
	end)

	if not fishing then
		local coords = GetEntityCoords(PlayerPedId())
		local inwater, waterheight = GetWaterHeight(
			ESX.Math.Round(coords.x, 1),
			ESX.Math.Round(coords.y, 1),
			ESX.Math.Round(coords.z, 1)
		)
		if inwater == 1 then
			if IsPedSwimmingUnderWater(PlayerPedId()) or IsPedSwimming(PlayerPedId()) then
				return ESX.ShowNotification("Shoma Nemitavanid Dar In Halat Mahigir Konid")
			end
			if IsPedInAnyVehicle(PlayerPedId(), true) then
				return ESX.ShowNotification("Shoma Nemitavanid Dar Mashin Mahigir Konid")
			end
			fishing = true
			TaskStartScenarioInPlace(PlayerPedId(), 'WORLD_HUMAN_STAND_FISHING', looped2, true)
			tOut = ESX.SetTimeout(20000, function()
				memeh = true
				Citizen.CreateThread(function()
					local time = 2
					ESX.showTextUI('[E] Jahat Bardasht Mahi ' .. time .. 's')
					function low()
						if time > 0 and memeh and fishing then
							time = time - 1
							if time > 0 then
								ESX.showTextUI('[E] Jahat Bardasht Mahi ' .. time .. 's')
							end
						else
							return
						end
						Citizen.SetTimeout(1000, low)
					end

					Citizen.SetTimeout(1000, low)
				end)
				Citizen.Wait(4000)
				if memeh then
					memeh = false
					endHandler()
				end
			end)
			TriggerEvent("mythic_progbar:client:progress", {
				name = "fishing",
				duration = 25000,
				label = "Dar Hale Mahi Giri",
				useWhileDead = false,
				canCancel = false,
				controlDisables = {
					disableMovement = true,
					disableCarMovement = true,
					disableMouse = false,
					disableCombat = true,
				}
			}, endHandler)
		else
			ESX.ShowNotification("Shoma Dar Nazdiki Ab Nistid")
		end
	end
end)

function removeFishingRod()
	for k, v in pairs(ESX.Game.GetObjects()) do
		if DoesEntityExist(v) then
			local model = GetEntityModel(v)
			if model == `prop_fishing_rod_01` or model == `prop_fishing_rod_02` then
				ESX.Game.DeleteObject(v)
			end
		end
	end
end

function endHandler()
	fishing = false
	memeh = false
	removeFishingRod()
	ClearPedTasksImmediately(PlayerPedId())
	TriggerEvent('mythic_progbar:client:cancel')
	ESX.ClearTimeout(tOut)
	ESX.hideTextUI()
	Citizen.Wait(1500)
	ESX.hideTextUI()
end

AddEventHandler('KeyDown:e', function()
	if fishing then
        if memeh then
            endHandler()
            if canFishing <= 0 then
                local success = lib.skillCheck({ 'easy', 'medium', 'medium' }, { '1', '2', '3' })
                if not success then
                    canFishing = 0
                    return
                end
                canFishing = 5
            end
            canFishing = canFishing - 1
            ESX.TriggerServerEvent('fishing:done')
        else
            endHandler()
        end
	else
		if ESX.DoesHaveItem('fishingrod', 1) then
			local coords = GetEntityCoords(PlayerPedId())
			local inwater, waterheight = GetWaterHeight(
				ESX.Math.Round(coords.x, 1),
				ESX.Math.Round(coords.y, 1),
				ESX.Math.Round(coords.z, 1)
			)
			if inwater then
				if IsPedSwimmingUnderWater(PlayerPedId()) or IsPedSwimming(PlayerPedId()) then return end
				if IsPedInAnyVehicle(PlayerPedId(), true) then return end
				TriggerEvent('fishing:start')
			end
		end
	end
end)
