local menu = false
local psound = true
local shownotif = true
local NUI = false
local blacklistword = { "~f~", "~b~", "~g~", "~r~", "~y~", "~c~", "~t~", "~o~", "~p~", "~q~", "~m~", "~l~", "~d~", "~u~",
	"~w~", "~v~", "~s~", "~h~" }

if Config.TestCommand then
	RegisterCommand("testnotif", function(source, args)
		local text = args[1] or "Server Notify"
		local header = args[2] or "Header"
		local type = args[3] or "server"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif2", function(source, args)
		local text = args[1] or "System Notify"
		local header = args[2] or "Header"
		local type = args[3] or "system"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif3", function(source, args)
		local text = args[1] or "Announcement Notify"
		local header = args[2] or "Header"
		local type = args[3] or "announcement"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif4", function(source, args)
		local text = args[1] or "Info Notify"
		local header = args[2] or "Header"
		local type = args[3] or "info"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif5", function(source, args)
		local text = args[1] or "Twitter Notify"
		local header = args[2] or "Header"
		local type = args[3] or "twitter"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif6", function(source, args)
		local text = args[1] or "Phone Notify"
		local header = args[2] or "Header"
		local type = args[3] or "phone"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif7", function(source, args)
		local text = args[1] or "Saved Notify"
		local header = args[2] or "Header"
		local type = args[3] or "saved"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif8", function(source, args)
		local text = args[1] or "Error Notify"
		local header = args[2] or "Header"
		local type = args[3] or "error"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif9", function(source, args)
		local text = args[1] or "Sms Notify"
		local header = args[2] or "Header"
		local type = args[3] or "sms"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif10", function(source, args)
		local text = args[1] or "Bank Notify"
		local header = args[2] or "Header"
		local type = args[3] or "bank"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif11", function(source, args)
		local text = args[1] or "Success Notify"
		local header = args[2] or "Header"
		local type = args[3] or "success"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif12", function(source, args)
		local text = args[1] or "Status Notify"
		local header = args[2] or "Header"
		local type = args[3] or "status"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif13", function(source, args)
		local text = args[1] or "Police Notify"
		local header = args[2] or "Header"
		local type = args[3] or "police"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif14", function(source, args)
		local text = args[1] or "Ambulance Notify"
		local header = args[2] or "Header"
		local type = args[3] or "ambulance"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif15", function(source, args)
		local text = args[1] or "Mechanic Notify"
		local header = args[2] or "Header"
		local type = args[3] or "mechanic"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif16", function(source, args)
		local text = args[1] or "Taxi Notify"
		local header = args[2] or "header"
		local type = args[3] or "taxi"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif17", function(source, args)
		local text = args[1] or "Weazel Notify"
		local header = args[2] or "Header"
		local type = args[3] or "weazel"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif18", function(source, args)
		local text = args[1] or "FBI Notify"
		local header = args[2] or "Header"
		local type = args[3] or "fbi"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
	RegisterCommand("testnotif19", function(source, args)
		local text = args[1] or "Government Notify"
		local header = args[2] or "Header"
		local type = args[3] or "government"
		local time = args[4] or 10000
		--TriggerEvent("esx_Notification:SendNotification", text, header, type, time)
		notification(text, header, type, tonumber(time))
	end)
end

RegisterCommand(Config.SettingCommand, function(source, args)
	if NUI then
		menu = not menu
		SettingMenu(menu)
	end
end)


RegisterNetEvent('esx_Notification:SendNotification')
AddEventHandler('esx_Notification:SendNotification', function(text, header, type, time)
	notification(text, header, type, time)
end)

function notification(text, header, _type, time)
	local text = text or "Please Place Text"
	local _type = _type or "info"
	if type(header) == "number" then
		time = header
		header = "Info"
		_type = "info"
	end
	if Config.Themes[string.lower(_type)] == nil then _type = 'info' end
	local header = header or Config.Themes[string.lower(_type)].defaultHeader
	local time = time or 5000

	if _type == nil then
		if string.find(text, "~r~") then
			text = text:gsub("~r~", "")
			_type = "error"
			header = "Error"
		elseif string.find(text, "~g~") then
			text = text:gsub("~g~", "")
			_type = "success"
			header = "Success"
		elseif string.find(text, "~y~") then
			text = text:gsub("~y~", "")
			_type = "info"
			header = "Info"
		elseif string.find(text, "~b~") then
			text = text:gsub("~b~", "")
			_type = "info"
			header = "Info"
		elseif string.find(text, "~h~") then
			text = text:gsub("~h~", "")
		end
	end

	for word = 1, #blacklistword do
		text = text:gsub(blacklistword[word], "")
	end

	if NUI then
		SendNUIMessage({ action = "CREATE", payload = { text = text, type = _type, header = header, time = time, themeData = Config.Themes[string.lower(_type)] } })
	end
end

exports('notification', function(text, header, type, time)
	if NUI then
		notification(text, header, type, time)
	end
end)


function SettingMenu(state)
	if not NUI then
		CHECK_NUI()
	end
	SetNuiFocus(state, state)
	if state then
		SetTimecycleModifier('hud_def_blur')
		SendNUIMessage({ action = "ENABLE_NOTIFY_SETTINGS" })
	else
		SetTimecycleModifier('default')
		SendNUIMessage({ action = "DISABLE_NOTIFY_SETTINGS" })
	end
end

function CHECK_NUI()
	SendNUIMessage({ action = "CHECK_NUI", payload = { volume = Config.SoundVolume, trans = Config.Translation, defaultpos = Config.DefaultNotificationPosition } })
end

RegisterNUICallback('Close', function(data, cb)
	SetNuiFocus(false, false)
	menu = false
	Citizen.Wait(300)
	SetTimecycleModifier('default')
end)

RegisterNUICallback('ToggleSound', function(data, cb)
	if psound then psound = false else psound = true end
	Citizen.Wait(10)
	SendNUIMessage({ action = "TOGGLE_SOUND", payload = { sound = psound } })
end)

RegisterNUICallback('ToggleNotificationsVisible', function(data, cb)
	if shownotif then shownotif = false else shownotif = true end
	Citizen.Wait(10)
	SendNUIMessage({ action = "TOGGLE_NOTIFICATIONS", payload = { show = shownotif } })
end)

RegisterNUICallback('SelectPosition', function(data, cb)
	SendNUIMessage({ action = "NOTIFICATION_POSITION_CHANGE", payload = { pos = data.position } })
end)

RegisterNUICallback('Ready', function(data, cb)
	NUI = true
end)

AddEventHandler('onResourceStart', function(resourceName)
	if (GetCurrentResourceName() == "s_notifiy") then
		Citizen.Wait(1000)
		CHECK_NUI()
	end
end)

Citizen.CreateThread(function()
	while true do
		if not NUI then
			CHECK_NUI()
		end
		Citizen.Wait(5000)
	end
end)
