Config = {}

-- Client Trigger to open is TriggerEvent("s_vehicleshop:open", ID_OF_VEHICLESHOP)

-- █▀ █▀▄ ▄▀▄ █▄ ▄█ ██▀ █   █ ▄▀▄ █▀▄ █▄▀
-- █▀ █▀▄ █▀█ █ ▀ █ █▄▄ ▀▄▀▄▀ ▀▄▀ █▀▄ █ █

Config.Core = "ESX" -- "ESX" or "QB-Core"
Config.CoreDefine = nil
-- ESX: "esx:getSharedObject"
-- QBCore: ""
-- Or your custom trigger event also you can set nil to core define by exports["es_extended"]:getSharedObject

Config.CoreExport = function()
	return exports['essentialmode']:getSharedObject()
end

-- @PlayerLoaded for ESX: "esx:playerLoaded"
-- @PlayerLoaded for QB-Core: "QBCore:Client:OnPlayerLoaded"
Config.PlayerLoaded = 'esx:playerLoaded' -- its a trigger to load players tattoos

-- @JobUpdated for ESX: "esx:setJob"
-- @JobUpdated for QB-Core: "QBCore:Client:OnJobUpdate"
Config.JobUpdated = 'esx:setJob' -- its a trigger to check players job

Config.UseVehicleColorsRGB = false

Config.UseFadeWithSpawn = true
Config.SoundsEffects = false -- if you want to sound effects by clicks set true

Config.Hud = {
	Enable = function()
		DisplayRadar(true)
		TriggerEvent('s_hud:show/hide', 'show')
	end,
	Disable = function()
		DisplayRadar(false)
		TriggerEvent('s_hud:show/hide', 'hide')
	end
}

Config.Notification = function(message, time, type)
	if type == "success" then
		TriggerEvent('esx:showNotification', message)
	elseif type == "error" then
		TriggerEvent('esx:showNotification', message)
	end
end

Config.UseTarget = true
Config.TargetResource = 'ox_target'
Config.Target = function(id, data)
	if Config.TargetResource == 'ox_target' then
		exports[Config.TargetResource]:addBoxZone({
			coords = data.coords,
			size = vec(2.0, 2.0, 4.3),
			debug = false,
			useZ = true,
			rotation = data.targetSystemRotation,
			distance = 1.0,
			options = {
				{
					name = 'vehicleshop-' .. id,
					icon = data.icon,
					label = data.name,
					onSelect = function()
						TriggerEvent("s_vehicleshop:open", id)
					end
				}
			}
		})
	end
end

Config.UseRoutingBucketsInShowRoom = true
Config.UseRoutingBucketsOnTestDrive = true

Config.GiveKeysBuy = function(veh, plate, model)
	TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(veh)), plate)
	exports['s_fuel']:SetFuel(veh, 100)
end

Config.GiveKeysTestDrive = function(veh, plate, model)
	TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(veh)), plate)
	exports['s_fuel']:SetFuel(veh, 100)
end

Config.TestDrive = {
	displayTimer = true,                                             -- this option runs DrawText3D over the vehicle with a countdown timer to the end of the test drive.
	time = 30,                                                       -- in seconds
	coords = vector4(-844.727417, -3370.847168, 13.944486, 328.274658), -- coords of spawn the vehicle
	maxDistance = 1000,                                              -- maximum distance from coords
}

Config.VehicleShops = {
	[1] = {
		blip = { sprite = 225, scale = 0.65, color = 30, display = 4 },
		categories = { 'super', 'sedans', 'compacts', 'coupes', 'motor', 'muscle', 'suv', 'offroad', 'sports', 'sportscl', 'van' }, -- if you adding new categories, you need add also .svg file at the same name for @s_vehicleshop/html/icons/
		testDrive = true,
		testDrivePrice = 500,
		type = 'car',
		icon = 'fa-solid fa-car',
		name = "خرید ماشین",
		-- requiredJob = 'police',
		-- requiredJobGrade = { 5 }, -- number: 1 or table: { 1, 2 }
		targetSystemRotation = -25.0,
		coords = vec3(-56.956993, -1098.529541, 26.629110),
		pcoords = vec3(-57.742031, -1097.302368, 26.422356),
		carCoords = vector4(-43.846542, -1098.417480, 25.35, 97.654861),
		camCoord = vector3(-50.025360, -1101.044556, 27.422356),
		buyCoords = vector4(-47.525890, -1077.147583, 26.760517, 72.551369),
		vehicles = Vehicles[1]
	},
	[2] = {
		blip = { sprite = 225, scale = 0.65, color = 30, display = 4 },
		categories = { 'super', 'sedans', 'compacts', 'coupes', 'motor', 'muscle', 'suv', 'offroad', 'sports', 'sportscl', 'van' }, -- if you adding new categories, you need add also .svg file at the same name for @s_vehicleshop/html/icons/
		testDrive = true,
		testDrivePrice = 100,
		type = 'car',
		icon = 'fa-solid fa-car',
		name = "خرید ماشین",
		requiredJob = 'cardealer',
		requiredJobGrade = { 3, 4 }, -- number: 1 or table: { 1, 2 }
		targetSystemRotation = -25.0,
		coords = vec3(-806.352783, -207.268311, 37.058022),
		pcoords = vec3(-807.33, -207.75, 37.25),
		carCoords = vec4(-772.71, -229.78, 36.2, 209.39),
		camCoord = vec4(-772.28, -238.97, 38.24, 13.50),
		buyCoords = vec4(-772.71, -229.78, 36.85, 209.39),
		vehicles = Vehicles[2]
	},
}

Config.Translate = {
	['notify.you_bought'] = "You bought %s for %s$.",
	['notify.enought_money'] = "You dont have money for %s.",
	['notify.you_bought_test'] = "You bought test drive for %s$.",
	['notify.enought_money_for_test'] = "Shoma Poul Kafi Braye Test Drive Ra Nadarid",
	['3dtext.time_remaining'] = "%s seconds remaining",
	['3dtext.open'] = "Press [E] to open",
}

function GetVehiclePrice(Model)
	if not Model then return nil end
	for shopId, shopVehicles in pairs(Vehicles) do
		if shopVehicles[Model] then
			return shopVehicles[Model].price
		end
	end
	return nil
end

function GetVehicle(Model)
	if not Model then return nil end
	for shopId, shopVehicles in pairs(Vehicles) do
		if shopVehicles[Model] then
			return shopVehicles[Model]
		end
	end
	return nil
end

exports("GetVehiclePrice", GetVehiclePrice)
exports("GetVehicle", GetVehicle)
