while GetResourceState("lb-tablet") ~= "started" do
	Wait(0)
end

local resourceName = GetCurrentResourceName()
AppInstalled = false
ESX = nil

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)
		Citizen.Wait(0)
	end
	while ESX.GetPlayerData().job == nil do
		Wait(100)
	end
	ESX.PlayerData = ESX.GetPlayerData()
	AddApp()
end)

RegisterNetEvent("esx:playerLoaded")
AddEventHandler("esx:playerLoaded", function(xPlayer)
	ESX.PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
	if CheckAccess() then
		if not AppInstalled then
			AddApp()
		end
	else
		if AppInstalled then
			closeApp()
			exports["lb-tablet"]:RemoveCustomApp(resourceName)
			AppInstalled = false
		end
	end
end)

function CheckAccess()
	if Config.Jobs[ESX.PlayerData.job.name] ~= nil then
		for k, v in pairs(Config.Jobs[ESX.PlayerData.job.name]) do
			if v == ESX.PlayerData.job.grade then
				return true
			end
		end
		return false
	else
		return false
	end
end

function closeApp()
	Wait(500)
	exports["lb-tablet"]:SendCustomAppMessage(resourceName, "closeApp")
end

function updateJSJob()
	Wait(500)
	exports["lb-tablet"]:SendCustomAppMessage(resourceName, "updateJob", ESX.PlayerData.job.name, ESX.PlayerData.job.grade)
end

function AddApp()
	if CheckAccess() then
		local success, reason = exports["lb-tablet"]:AddCustomApp({
			identifier = resourceName,
			name = Config.AppName,
			defaultApp = Config.DefaultApp,
			icon = "/ui/assets/icon.webp",
			ui = "ui/index.html",
			removable = false,

			images = {
				"https://cfx-nui-" .. resourceName .. "/ui/assets/screenshot-dark.webp",
				"https://cfx-nui-" .. resourceName .. "/ui/assets/screenshot-light.webp"
			},

			onOpen = function()
				if CheckAccess() then
					updateJSJob()
				else
					closeApp()
					exports["lb-tablet"]:RemoveCustomApp(resourceName)
					AppInstalled = false
					ESX.ShowNotification("Shoma Dastresi Nadarid!")
				end
			end
		})

		if success then
			AppInstalled = true
		end
	end
end

AddEventHandler("onResourceStart", function(resource)
	Wait(500)
	if resource == "lb-tablet" then
		AddApp()
	end
end)
