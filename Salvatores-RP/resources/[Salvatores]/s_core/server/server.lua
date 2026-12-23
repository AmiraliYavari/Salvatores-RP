ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterCommand('sikcheat', function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.permission_level >= 16 and GetPlayerName(tonumber(args[1])) then
		TriggerClientEvent("sickme", tonumber(args[1]))
	end
end)

function Alarm(source, reason)
	local name = GetPlayerName(source) or 'Null'
	local msg = '^2' .. name .. '(' .. source .. ') ^0| ' .. reason
	local admin = ESX.GetExtendedPlayers('admin2', 13, true)
	ESX.TriggerClientEvent('chat:addMessage', admin, {
		templateId = 'loga',
		args = { "^1[SYSTEM]:", msg }
	})
	exports["DiscordLogs"]:CreateLog({
		category = "adminalarm",
		title = "Admin Alarm",
		color = "red",
		players = {
			{ id = source, role = "Player" },
		},
		info = {
			{ name = "Message", value = msg },
		},
	})
end

RegisterNetEvent("sl:adminalarm")
AddEventHandler("sl:adminalarm", function(reason)
	Alarm(source, reason)
end)

AddEventHandler("explosionEvent", function(sender, ev)
	CancelEvent()
end)

local SV_VEHICLES, SV_PEDS, SV_OBJECT = {}, {}, {}

AddEventHandler("entityCreated", function(ENTITY)
	if DoesEntityExist(ENTITY) then
		local OWNER = NetworkGetFirstEntityOwner(ENTITY)
		local TYPE, MODEL, HWID = GetEntityType(ENTITY), GetEntityModel(ENTITY), GetPlayerToken(OWNER, 0)
		if MODEL ~= 0 then
			if Config.AntiBlackListObject and TYPE == 3 then
				TriggerClientEvent('s_core:checkentity', OWNER, NetworkGetNetworkIdFromEntity(ENTITY))
				for _, value in ipairs(Config.BlackListObject) do
					if MODEL == GetHashKey(value) then
						if DoesEntityExist(ENTITY) then
							DeleteEntity(ENTITY)
							CancelEvent()
							Alarm(OWNER, "Try For Spawn Object BlackList | " .. GetEntityCoords(GetPlayerPed(OWNER)))
							Wait(500)
							DropPlayer(OWNER, "Try For Spawn Object BlackList")
						end
					end
				end
			end

			if Config.AntiBlackListPed and TYPE == 1 then
				for _, value in ipairs(Config.BlackListPed) do
					if MODEL == GetHashKey(value) then
						if DoesEntityExist(ENTITY) then
							DeleteEntity(ENTITY)
							CancelEvent()
							Alarm(OWNER, "Try For Spawn Ped BlackList | " .. GetEntityCoords(GetPlayerPed(OWNER)))
							Wait(500)
							DropPlayer(OWNER, "Try For Spawn Ped BlackList")
						end
					end
				end
			end

			if Config.AntiBlackListVehicle and TYPE == 2 then
				TriggerClientEvent('s_core:checkentity', OWNER, NetworkGetNetworkIdFromEntity(ENTITY))
				for _, value in ipairs(Config.BlackListVehicle) do
					if MODEL == GetHashKey(value) then
						if DoesEntityExist(ENTITY) then
							DeleteEntity(ENTITY)
							CancelEvent()
							Alarm(OWNER, "Try For Spawn Vehicle BlackList | " .. GetEntityCoords(GetPlayerPed(OWNER)))
							Wait(500)
							DropPlayer(OWNER, "Try For Spawn Vehicle BlackList")
						end
					end
				end
			end

			local spamTable = TYPE == 2 and SV_VEHICLES or (TYPE == 1 and SV_PEDS or (TYPE == 3 and SV_OBJECT or nil))
			local entityType = TYPE == 2 and "Vehicle" or (TYPE == 1 and "Ped" or (TYPE == 3 and "Object" or nil))
			if spamTable then
				if HWID then
					if spamTable[HWID] then
						spamTable[HWID].COUNT = spamTable[HWID].COUNT + 1
						if os.time() - spamTable[HWID].TIME >= Config.LimitSpam[entityType] then
							spamTable[HWID] = nil
						else
							if spamTable[HWID].COUNT >= Config.AntiMaxSpam[entityType] then
								DeleteEntity(ENTITY)
								CancelEvent()
								Alarm(OWNER, "Kick Player Try For Spam " .. entityType .. ' | ' .. GetEntityCoords(GetPlayerPed(OWNER)))
								Wait(100)
								DropPlayer(OWNER, "Try For Spam " .. entityType)
							end
						end
					else
						spamTable[HWID] = { COUNT = 1, TIME = os.time() }
					end
				else
					print("^1 This Player (" .. OWNER .. ") HWID (VMP Token) Not Found !^0")
				end
			end
		else
			CancelEvent()
		end
	end
end)