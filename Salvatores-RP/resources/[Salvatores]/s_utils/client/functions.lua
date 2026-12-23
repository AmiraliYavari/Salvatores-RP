function waitForLoad(wait)
    while ESX == nil or lib == nil or ESX.PlayerData == nil do
        Citizen.Wait(0)
    end
    Wait(wait or 0)
end

local StartTime, OSServerTime, serverTimeReady
Citizen.CreateThread(function()
	while not ESX do Citizen.Wait(50) end
	ESX.TriggerServerCallback('s_utils:getOSTime', function(osTime)
		OSServerTime = osTime
		StartTime = GetGameTimer()
		Wait(1000)
		serverTimeReady = true
	end)
end)

RegisterNetEvent('reloadrich', function(time)
	OSServerTime = time
	StartTime = GetGameTimer()
end)

function GetServerOSTime()
	if OSServerTime == nil or StartTime == nil or not serverTimeReady then Citizen.Wait(100) end
	while StartTime == nil do
		Wait(100)
		StartTime = GetGameTimer()
	end
	return OSServerTime + math.floor((GetGameTimer() - StartTime) / 1000)
end

exports('GetServerOSTime', function()
	if GetServerOSTime == nil then return end
	local status, result = pcall(GetServerOSTime)
	if not status then return end
	return result
end)