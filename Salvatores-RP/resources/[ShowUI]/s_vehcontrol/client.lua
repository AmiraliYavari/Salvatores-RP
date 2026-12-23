local isInVehControl = false
local windowState1 = true
local windowState2 = true
local windowState3 = true
local windowState4 = true


ESX = nil
Citizen.CreateThread(
	function()
		while ESX == nil do
			TriggerEvent(
				"esx:getSharedObject",
				function(obj)
					ESX = obj
				end
			)
			Citizen.Wait(0)
		end
	end
)

AddEventHandler('onKeyDown', function(key)
	if key == 'home' then
		if IsPedInAnyVehicle(PlayerPedId(), false) then
			openVehControl()
		end
	end
end)

-----------------------------------------------------------------------------
-- NUI OPEN/CLOSE FUNCTIONS
-----------------------------------------------------------------------------

function openVehControl()
	isInVehControl = true
	SetNuiFocus(true, true)
	SendNUIMessage({
		type = "openGeneral"
	})
end

function closeVehControl()
	isInVehControl = false
	SetNuiFocus(false, false)
	SendNUIMessage({
		type = "closeAll"
	})
end

RegisterNUICallback('NUIFocusOff', function()
	isInVehControl = false
	SetNuiFocus(false, false)
	SendNUIMessage({
		type = "closeAll"
	})
end)

-----------------------------------------------------------------------------
-- NUI CALLBACKS
-----------------------------------------------------------------------------

RegisterNUICallback('ignition', function()
	EngineControl()
end)

RegisterNUICallback('interiorLight', function()
	InteriorLightControl()
end)

RegisterNUICallback('doors', function(data, cb)
	DoorControl(data.door)
end)

RegisterNUICallback('seatchange', function(data, cb)
	SeatControl(data.seat)
end)

RegisterNUICallback('windows', function(data, cb)
	WindowControl(data.window, data.door)
end)

-----------------------------------------------------------------------------
-- ACTION FUNCTIONS
-----------------------------------------------------------------------------

function EngineControl()
	if not ESX.checkCooldown('EngineControl', 5000) then return end
	local playerPed = PlayerPedId()
	local vehicle = GetVehiclePedIsIn(playerPed, false)

	if vehicle ~= 0 and vehicle ~= nil then
		if GetPedInVehicleSeat(vehicle, -1) == playerPed then
			local engineOn = GetIsVehicleEngineRunning(vehicle)
			SetVehicleEngineOn(vehicle, not engineOn, false, true)
		end
	end
end

function InteriorLightControl()
	if not ESX.checkCooldown('InteriorLightControl', 2000) then return end
	local playerPed = PlayerPedId()
	if (IsPedSittingInAnyVehicle(playerPed)) then
		local vehicle = GetVehiclePedIsIn(playerPed, false)
		if IsVehicleInteriorLightOn(vehicle) then
			SetVehicleInteriorlight(vehicle, false)
		else
			SetVehicleInteriorlight(vehicle, true)
		end
	end
end

function DoorControl(door)
	if not ESX.checkCooldown('DoorControl', 2000) then return end
	local playerPed = PlayerPedId()

	if IsPedSittingInAnyVehicle(playerPed) then
		local vehicle = GetVehiclePedIsIn(playerPed, false)
		local playerseat = nil

		for i = -1, 2 do
			if GetPedInVehicleSeat(vehicle, i) == playerPed then
				playerseat = i
				break
			end
		end

		if playerseat == nil then return end

		local seattodoor = {
			[-1] = { 0, 1, 2, 3, 4, 5, 6 },
			[0]  = { 1 },
			[1]  = { 2 },
			[2]  = { 3 },
		}

		local canControl = false

		if playerseat == -1 then
			canControl = true
		elseif seattodoor[playerseat] then
			for _, d in ipairs(seattodoor[playerseat]) do
				if d == door then
					canControl = true
					break
				end
			end
		end

		if canControl then
			if door == 6 and IsVehicleAConvertible(vehicle, false) then
				local roofState = GetConvertibleRoofState(vehicle)
				if roofState == 0 or roofState == 3 or roofState == 5 then
					LowerConvertibleRoof(vehicle, false)
				elseif roofState == 2 or roofState == 1 or roofState == 6 then
					RaiseConvertibleRoof(vehicle, false)
				end
			else
				if GetVehicleDoorAngleRatio(vehicle, door) > 0.0 then
					SetVehicleDoorShut(vehicle, door, false)
				else
					SetVehicleDoorOpen(vehicle, door, false)
				end
			end
		end
	end
end

function SeatControl(seat)
	if true then return end
	local playerPed = PlayerPedId()
	if (IsPedSittingInAnyVehicle(playerPed)) then
		local vehicle = GetVehiclePedIsIn(playerPed, false)
		if IsVehicleSeatFree(vehicle, seat) then
			SetPedIntoVehicle(PlayerPedId(), vehicle, seat)
		end
	end
end

local WindowStates = {
	[0] = true,
	[1] = true,
	[2] = true,
	[3] = true,
}

function WindowControl(window)
	if not ESX.checkCooldown('WindowControl', 2000) then return end
	local playerPed = PlayerPedId()

	if IsPedSittingInAnyVehicle(playerPed) then
		local vehicle = GetVehiclePedIsIn(playerPed, false)
		local playerseat = nil

		for i = -1, 2 do
			if GetPedInVehicleSeat(vehicle, i) == playerPed then
				playerseat = i
				break
			end
		end

		if playerseat == nil then return end
		local seattowindow = {
			[-1] = { 0, 1, 2, 3 },
			[0]  = { 1 },
			[1]  = { 2 },
			[2]  = { 3 },
		}

		local canControl = false
		if seattowindow[playerseat] then
			for _, w in ipairs(seattowindow[playerseat]) do
				if w == window then
					canControl = true
					break
				end
			end
		end
		if canControl and DoesVehicleHaveDoor(vehicle, window) then
			if WindowStates[window] then
				RollDownWindow(vehicle, window)
				WindowStates[window] = false
			else
				RollUpWindow(vehicle, window)
				WindowStates[window] = true
			end
		end
	end
end

-----------------------------------------------------------------------------
-- VEHICLE COMMANDS
-----------------------------------------------------------------------------
if UseCommands then
	-- ENGINE
	TriggerEvent('chat:addSuggestion', '/engine', 'Start/Stop Engine')

	RegisterCommand("engine", function(source, args, rawCommand)
		EngineControl()
	end, false)

	-- DOORS
	TriggerEvent('chat:addSuggestion', '/door', 'Open/Close Vehicle Door', {
		{ name = "ID", help = "1) Driver, 2) Passenger, 3) Driver Side Rear, 4) Passenger Side Rear" }
	})

	RegisterCommand("door", function(source, args, rawCommand)
		local doorID = tonumber(args[1])
		if doorID ~= nil then
			if doorID == 1 then
				DoorControl(0)
			elseif doorID == 2 then
				DoorControl(1)
			elseif doorID == 3 then
				DoorControl(2)
			elseif doorID == 4 then
				DoorControl(3)
			end
		else
			TriggerEvent("chatMessage", "Usage: ", { 255, 0, 0 }, "/door [door id]")
		end
	end, false)

	-- SEAT
	TriggerEvent('chat:addSuggestion', '/seat', 'Move to a seat', {
		{ name = "ID", help = "1) Driver, 2) Passenger, 3) Driver Side Rear, 4) Passenger Side Rear" }
	})

	RegisterCommand("seat", function(source, args, rawCommand)
		local seatID = tonumber(args[1])
		if seatID ~= nil then
			if seatID == 1 then
				SeatControl(-1)
			elseif seatID == 2 then
				SeatControl(0)
			elseif seatID == 3 then
				SeatControl(1)
			elseif seatID == 4 then
				SeatControl(2)
			end
		else
			TriggerEvent("chatMessage", "Usage: ", { 255, 0, 0 }, "/seat [seat id]")
		end
	end, false)

	-- WINDOWS
	TriggerEvent('chat:addSuggestion', '/window', 'Roll Up/Down Window', {
		{ name = "ID", help = "1) Driver, 2) Passenger, 3) Driver Side Rear, 4) Passenger Side Rear" }
	})

	RegisterCommand("window", function(source, args, rawCommand)
		local windowID = tonumber(args[1])

		if windowID ~= nil then
			if windowID == 1 then
				WindowControl(0, 0)
			elseif windowID == 2 then
				WindowControl(1, 1)
			elseif windowID == 3 then
				WindowControl(2, 2)
			elseif windowID == 4 then
				WindowControl(3, 3)
			end
		else
			TriggerEvent("chatMessage", "Usage: ", { 255, 0, 0 }, "/window [door id]")
		end
	end, false)

	-- HOOD
	TriggerEvent('chat:addSuggestion', '/hood', 'Open/Close Hood')

	RegisterCommand("hood", function(source, args, rawCommand)
		DoorControl(4)
	end, false)

	-- TRUNK
	TriggerEvent('chat:addSuggestion', '/trunk', 'Open/Close Trunk')

	RegisterCommand("trunk", function(source, args, rawCommand)
		DoorControl(5)
	end, false)

	-- FRONT WINDOWS
	TriggerEvent('chat:addSuggestion', '/windowfront', 'Roll Up/Down Front Windows')

	RegisterCommand("windowfront", function(source, args, rawCommand)
		FrontWindowControl()
	end, false)

	-- BACK WINDOWS
	TriggerEvent('chat:addSuggestion', '/windowback', 'Roll Up/Down Back Windows')

	RegisterCommand("windowback", function(source, args, rawCommand)
		BackWindowControl()
	end, false)

	-- ALL WINDOWS
	TriggerEvent('chat:addSuggestion', '/windowall', 'Roll Up/Down All Windows')

	RegisterCommand("windowall", function(source, args, rawCommand)
		AllWindowControl()
	end, false)



	function FrontWindowControl()
		local playerPed = PlayerPedId()
		if (IsPedSittingInAnyVehicle(playerPed)) then
			local vehicle = GetVehiclePedIsIn(playerPed, false)
			if windowState1 == true or windowState2 == true then
				RollDownWindow(vehicle, 0)
				RollDownWindow(vehicle, 1)
				windowState1 = false
				windowState2 = false
			else
				RollUpWindow(vehicle, 0)
				RollUpWindow(vehicle, 1)
				windowState1 = true
				windowState2 = true
			end
		end
	end

	function BackWindowControl()
		local playerPed = PlayerPedId()
		if (IsPedSittingInAnyVehicle(playerPed)) then
			local vehicle = GetVehiclePedIsIn(playerPed, false)
			if windowState3 == true or windowState4 == true then
				RollDownWindow(vehicle, 2)
				RollDownWindow(vehicle, 3)
				windowState3 = false
				windowState4 = false
			else
				RollUpWindow(vehicle, 2)
				RollUpWindow(vehicle, 3)
				windowState3 = true
				windowState4 = true
			end
		end
	end

	function AllWindowControl()
		local playerPed = PlayerPedId()
		if (IsPedSittingInAnyVehicle(playerPed)) then
			local vehicle = GetVehiclePedIsIn(playerPed, false)
			if windowState1 == true or windowState2 == true or windowState3 == true or windowState4 == true then
				RollDownWindow(vehicle, 0)
				RollDownWindow(vehicle, 1)
				RollDownWindow(vehicle, 2)
				RollDownWindow(vehicle, 3)
				windowState1 = false
				windowState2 = false
				windowState3 = false
				windowState4 = false
			else
				RollUpWindow(vehicle, 0)
				RollUpWindow(vehicle, 1)
				RollUpWindow(vehicle, 2)
				RollUpWindow(vehicle, 3)
				windowState1 = true
				windowState2 = true
				windowState3 = true
				windowState4 = true
			end
		end
	end
end

-- FORCE CLOSE
RegisterCommand("vehcontrolclose", function(source, args, rawCommand)
	closeVehControl()
end, false)
