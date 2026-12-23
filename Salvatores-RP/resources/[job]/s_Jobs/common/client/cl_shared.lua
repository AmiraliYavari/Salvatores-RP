ESX = nil
Keys = {
	["ESC"] = 322,
	["F1"] = 288,
	["F2"] = 289,
	["F3"] = 170,
	["F5"] = 166,
	["F6"] = 167,
	["F7"] = 168,
	["F8"] = 169,
	["F9"] = 56,
	["F10"] = 57,
	["~"] = 243,
	["1"] = 157,
	["2"] = 158,
	["3"] = 160,
	["4"] = 164,
	["5"] = 165,
	["6"] = 159,
	["7"] = 161,
	["8"] = 162,
	["9"] = 163,
	["-"] = 84,
	["="] = 83,
	["BACKSPACE"] = 177,
	["TAB"] = 37,
	["Q"] = 44,
	["W"] = 32,
	["E"] = 38,
	["R"] = 45,
	["T"] = 245,
	["Y"] = 246,
	["U"] = 303,
	["P"] = 199,
	["["] = 39,
	["]"] = 40,
	["ENTER"] = 18,
	["CAPS"] = 137,
	["A"] = 34,
	["S"] = 8,
	["D"] = 9,
	["F"] = 23,
	["G"] = 47,
	["H"] = 74,
	["K"] = 311,
	["L"] = 182,
	["LEFTSHIFT"] = 21,
	["Z"] = 20,
	["X"] = 73,
	["C"] = 26,
	["V"] = 0,
	["B"] = 29,
	["N"] = 249,
	["M"] = 244,
	[","] = 82,
	["."] = 81,
	["LEFTCTRL"] = 36,
	["LEFTALT"] = 19,
	["SPACE"] = 22,
	["RIGHTCTRL"] = 70,
	["HOME"] = 213,
	["PAGEUP"] = 10,
	["PAGEDOWN"] = 11,
	["DELETE"] = 178,
	["LEFT"] = 174,
	["RIGHT"] = 175,
	["TOP"] = 27,
	["DOWN"] = 173,
	["NENTER"] = 201,
	["N4"] = 108,
	["N5"] = 60,
	["N6"] = 107,
	["N+"] = 96,
	["N-"] = 97,
	["N7"] = 117,
	["N8"] = 61,
	["N9"] = 118

}

playerLoaded = false

Citizen.CreateThread(function()
	TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
	repeat Wait(0) until ESX ~= nil
	repeat Wait(0) until ESX.GetPlayerData().job ~= nil
	ESX.PlayerData = ESX.GetPlayerData()
	playerLoaded = true
	while not lib do Wait(100) end
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setGang')
AddEventHandler('esx:setGang', function(gang)
	ESX.PlayerData.gang = gang
end)

function loadAnimDict(dictname)
	if not HasAnimDictLoaded(dictname) then
		RequestAnimDict(dictname)
		while not HasAnimDictLoaded(dictname) do
			Citizen.Wait(1)
		end
	end
end

function LoadModel(model)
	RequestModel(model)
	while not HasModelLoaded(model) do
		Citizen.Wait(10)
	end
end

function ensureAnimDict(animDict)
	if not HasAnimDictLoaded(animDict) then
		RequestAnimDict(animDict)
		while not HasAnimDictLoaded(animDict) do
			Wait(0)
		end
	end
	return animDict
end

function setVehicleMaxMods(vehicle, plate)
	local plate = plate:gsub('-', '')
	local props = {
		modEngine       = 3,
		modBrakes       = 2,
		modArmor        = 4,
		modTransmission = 2,
		modSuspension   = GetNumVehicleMods(vehicle, 15) - 1,
		modTurbo        = true,
		plate           = plate,
	}

	ESX.Game.SetVehicleProperties(vehicle, props)
	SetVehicleDirtLevel(vehicle, 0.0)
end

function DrawSub(msg, time)
	ClearPrints()
	BeginTextCommandPrint('STRING')
	AddTextComponentSubstringPlayerName(msg)
	EndTextCommandPrint(time, true)
end

function GetAuthorizedJobVehicles(type)
    local vehicles = ESX.AwaitServerCallback('esx_society:getMyJobVehicle')
    local _vehicles = {}
    if vehicles then
        for _, v in pairs(vehicles) do
            if v.type == type then
                table.insert(_vehicles, v)
            end
        end
    end
    return _vehicles
end

function getPlayerSkin()
	local skin, jobSkin, nezami = ESX.AwaitServerCallback('esx_skin:getPlayerSkin')
	return skin, jobSkin, nezami
end

function deleteVehicle()
	if ESX.isVehicleDriver() then
		ESX.Game.DeleteVehicle(ESX.isVehicleDriver())
	else
		ESX.ShowNotification('Savar Mashini Nistid')
	end
end

function dpemtoes(state)
	TriggerEvent('dpemote:enable', state)
end

function openLicenseMenu()
	ESX.UI.Menu.CloseAll()
	exports['s_utils']:openLicenseMenu()
end