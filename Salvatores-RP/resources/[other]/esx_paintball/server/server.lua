local ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local LobbyList = {}
local LobbyCounter = 0
local PBPlayers = {}

function CountTable(tab)
	local C = 0
	for k, v in pairs(tab) do
		C = C + 1
	end
	return C
end

function CountAlive(tab)
	local C = 0
	for k, v in pairs(tab) do
		if (v.alive) then
			C = C + 1
		end
	end
	return C
end

function FindLobby(LobbyId)
	for k, v in pairs(LobbyList) do
		if v.LobbyId == LobbyId then
			return k, v
		end
	end
	return nil, nil
end

function DoesOwnerHasLobby(source)
	for k, v in pairs(LobbyList) do
		if v.lobbyOwner == source then
			return true
		end
	end
	return false
end

function GetTeamHTMLValue(playerId, readyState, owner)
	local tempStr = '<div class="player '
	if readyState then tempStr = tempStr .. ' ready' end
	tempStr = tempStr ..'" id="' .. tostring(playerId) .. '">'
	if owner then
		tempStr = tempStr .. "👑" .. GetPlayerName(playerId) .. "👑" .. '</div>'
	else
		tempStr = tempStr .. GetPlayerName(playerId) .. '</div>'
	end
	return tempStr
end

function FindPlayerInLobby(LobbyId, PlayerId)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData then
		for teamID, teamData in pairs(LobbyData.teams) do
			for playerIndex, playerData in pairs(teamData) do
				if playerData.source == PlayerId then
					return teamID, playerIndex, playerData
				end
			end
		end
	end
	return nil, nil, nil
end

function QuitLobby(LobbyId, TeamID, PlayerId)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData then
		local LastTeamID, PlayerIndex, Player = FindPlayerInLobby(LobbyId, PlayerId)
		if LastTeamID then
			table.remove(LobbyList[LobbyKey].teams[TeamID], PlayerIndex)
			if LobbyList[LobbyKey].teams[LastTeamID][PlayerIndex] then
				table.remove(LobbyList[LobbyKey].teams[LastTeamID], PlayerIndex)
			end
		end
		PBPlayers[PlayerId] = nil
		for teamID, teamData in pairs(LobbyList[LobbyKey].teams) do
			for playerIndex, playerData in pairs(teamData) do
				TriggerClientEvent('Lobby:UserLeftTeam', playerData.source, LobbyId, LastTeamID, PlayerId)
			end
		end
		if LobbyData.lobbyOwner == PlayerId then
			for teamID, teamData in pairs(LobbyList[LobbyKey].teams) do
				for playerIndex, playerData in pairs(teamData) do
					PBPlayers[playerData.source] = nil
					TriggerClientEvent('QuitLobby', playerData.source)
				end
			end
			LobbyList[LobbyKey] = nil
		end
	end
end

function StartRound(LobbyId)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	for i = 1, 2 do
		for playerKey, playerValue in pairs(LobbyList[LobbyKey].teams[i]) do
			TriggerClientEvent('PaintBall:Start', playerValue.source, i, LobbyData.map, LobbyData.weapon, LobbyId)
		end
	end
	for playerKey, playerValue in pairs(LobbyList[LobbyKey].teams[0]) do
		TriggerClientEvent("PaintBall:startsp", playerValue.source, LobbyData.map)
	end
end

function RefreshLobbyPlayers(LobbyId, PlayerId, newTeam, ready)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	for teamKey, teamValue in pairs(LobbyData.teams) do
		for playerKey, playerValue in pairs(teamValue) do
			TriggerClientEvent('Lobby:UpdatePlayer', playerValue.source, LobbyData.LobbyId, PlayerId, newTeam, GetTeamHTMLValue(PlayerId, ready, LobbyData.lobbyOwner == PlayerId))
		end
	end
end

ESX.RegisterServerCallback('PaintBall:CreateLobby', function(source, cb, data)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then return end
	if DoesOwnerHasLobby(source) then
		cb(false)
		return
	end
	local fee = tonumber(data.fee)
	if fee == 0 then
		if xPlayer.money < 1000 then
			TriggerClientEvent('Lobby:CloseLobby', source)
			TriggerClientEvent('esx:showNotification', source, "You Dont Have Enough Money")
			cb(false)
		else
			xPlayer.removeMoney(1000)

			local RoundNum = tonumber(data.roundNum)
			if not RoundNum or RoundNum < 1 then
				RoundNum = 1
			elseif RoundNum > 10 then
				RoundNum = 10
			end

			local LobbyName = tostring(data.lobbyName)
			if #LobbyName < 3 or #LobbyName > 15 then LobbyName = "Just a name" end

			local LobbyPass = tostring(data.Password)
			if #LobbyPass > 10 then LobbyPass = "" end

			local mapName = tostring(data.mapName)

            local newLobbyKey = LobbyCounter + 1
            LobbyCounter = LobbyCounter + 1
            local newLobby = {
                lobbyOwner = source,
                LobbyId = newLobbyKey,
                name = LobbyName,
                map = mapName,
                weapon = data.weaponModel,
                pass = LobbyPass,
                armor = data.armor,
                rtime = data.timer,
                headbox = data.head,
                roundNum = RoundNum,
                teams = { [0] = {}, [1] = {}, [2] = {} },
                started = false,
                roundCounter = 0,
            }
            LobbyList[newLobbyKey] = newLobby
            table.insert(LobbyList[newLobbyKey].teams[0], { source = source, ready = true, value = GetTeamHTMLValue(source, true, true) })
            cb(newLobbyKey)
			RefreshLobbyPlayers(newLobbyKey, xPlayer.source, 0, true)
		end
	end
end)

ESX.RegisterServerCallback('Lobby:GetActiveLobbies', function(source, cb, data)
	local newLobbyListTable = {}
	for k, v in pairs(LobbyList) do
		if not v.started then
			table.insert(newLobbyListTable, {
				LobbyId = v.LobbyId,
				name = v.name,
				map = v.map,
				weapon = v.weapon,
				pass = v.pass
			})
		end
	end
	cb(newLobbyListTable)
end)

ESX.RegisterServerCallback('Lobby:GetLobbyPlayers', function(source, cb, lobbyID)
	cb(LobbyList[tonumber(lobbyID)].teams)
end)

RegisterServerEvent('Lobby:JoinLobby')
AddEventHandler('Lobby:JoinLobby', function(data)
	local src = data.Source
	local LobbyId = tonumber(data.LobbyId)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData then
		local LastTeamID, PlayerIndex, Player = FindPlayerInLobby(LobbyId, src)
		if LastTeamID then table.remove(LobbyList[LobbyKey].teams[LastTeamID], PlayerIndex) end
		table.insert(LobbyList[LobbyKey].teams[0],
			{
				source = src,
				ready = false,
				value = GetTeamHTMLValue(src, false, LobbyList[LobbyKey].lobbyOwner == src)
			})
		RefreshLobbyPlayers(LobbyKey, src, 0, false)
	end
	return {}
end)

RegisterServerEvent('Lobby:QuitLobby')
AddEventHandler('Lobby:QuitLobby', function(data)
	QuitLobby(tonumber(data.LobbyId), tonumber(data.Team), source)
end)

RegisterServerEvent('Lobby:Ready')
AddEventHandler('Lobby:Ready', function(data)
	local src = source
	local LobbyId = tonumber(data.LobbyId)
	local TeamID = tonumber(data.Team)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData then
		local LastTeamID, PlayerIndex, Player = FindPlayerInLobby(LobbyId, src)
		if LastTeamID == (TeamID) then
			LobbyList[LobbyKey].teams[TeamID][PlayerIndex].ready = data.ready
			LobbyList[LobbyKey].teams[TeamID][PlayerIndex].value = GetTeamHTMLValue(src, data.ready, false)
			RefreshLobbyPlayers(LobbyKey, src, TeamID, data.ready)
		end
	end
end)

ESX.RegisterServerCallback('Lobby:SwitchTeamCheck', function(source, cb, data)
	-- local LobbyId = tonumber(data.LobbyId)
	-- local TeamId = tonumber(data.JoinTeam)
	-- local LobbyData = LobbyList[LobbyId]
	-- if LobbyId and LobbyData and LobbyData.teams[TeamId] then
	-- 	local size = CountTable(LobbyData.teams[TeamId])
	-- 	if size >= 10 then
	-- 		cb(false)
	-- 	else
	-- 		cb(true)
	-- 	end
	-- else
		cb(false)
	-- end
end)

RegisterServerEvent('Lobby:SwitchTeam')
AddEventHandler('Lobby:SwitchTeam', function(data)
	local src = source
	local LobbyId = tonumber(data.LobbyId)
	local TeamID = tonumber(data.JoinTeam)
	local LastTeamID = tonumber(data.LastTeam)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData then
		local CurrentTeamID, PlayerIndex, Player = FindPlayerInLobby(LobbyId, src)
		if CurrentTeamID == (LastTeamID) then
			table.insert(LobbyList[LobbyKey].teams[TeamID],
				{
					source = src,
					ready = Player.ready,
					value = GetTeamHTMLValue(src, Player.ready, LobbyList[LobbyKey].lobbyOwner == src)
				})
			table.remove(LobbyList[LobbyKey].teams[CurrentTeamID], PlayerIndex)
			RefreshLobbyPlayers(LobbyKey, src, TeamID, Player.ready)
			return {}
		end
	end
	return nil
end)

RegisterServerEvent('Lobby:StartMatch')
AddEventHandler('Lobby:StartMatch', function(data)
	local src = source
	local LobbyId = tonumber(data.LobbyId)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData then
		if LobbyData.lobbyOwner == src and not LobbyData.started then
			local tempTeams = { 0, 0, 0 }
			for i = 0, 2 do
				for k, v in pairs(LobbyList[LobbyKey].teams[i]) do
					if v.ready == true then
						tempTeams[i + 1] = tempTeams[i + 1] + 1
					end
				end
			end
			if (tempTeams[1] + tempTeams[2] + tempTeams[3]) == (#LobbyList[LobbyKey].teams[0] + #LobbyList[LobbyKey].teams[1] + #LobbyList[LobbyKey].teams[2]) and (tempTeams[2] > 0 and tempTeams[3] > 0) then
				LobbyList[LobbyKey].started = true
				for i = 1, 2 do
					LobbyList[LobbyKey].winRounds, LobbyList[LobbyKey].loseRounds = { 0, 0 }, { 0, 0 }
					for k, v in pairs(LobbyList[LobbyKey].teams[i]) do
						v.alive = true
						PBPlayers[v.source] = true
						SetPlayerRoutingBucket(v.source, 100 + LobbyId)
						TriggerClientEvent("PaintBall:Start",
							v.source,
							i,
							LobbyList[LobbyKey].map,
							LobbyList[LobbyKey].weapon,
							LobbyId,
							LobbyList[LobbyKey].roundNum,
							CountTable(LobbyList[LobbyKey].teams[1]),
							CountTable(LobbyList[LobbyKey].teams[2]),
							{
								["armor"] = LobbyList[LobbyKey].armor,
								["head"] = LobbyList[LobbyKey].headbox,
								["timer"] = LobbyList[LobbyKey].rtime
							}
						)
						TriggerClientEvent("PaintBall:MyTeamate", v.source, LobbyList[LobbyKey].teams[i])
					end
				end
				for k, v in pairs(LobbyList[LobbyKey].teams[0]) do
					v.alive = true
					PBPlayers[v.source] = true
					local allPlayers = {}
					for k2, v2 in pairs(LobbyList[LobbyKey].teams[1]) do table.insert(allPlayers, v2) end
					for k2, v2 in pairs(LobbyList[LobbyKey].teams[2]) do table.insert(allPlayers, v2) end
					TriggerClientEvent("PaintBall:MyTeamate", v.source, allPlayers)
					SetPlayerRoutingBucket(v.source, 100 + LobbyId)
					TriggerClientEvent("PaintBall:startsp",
						v.source,
						LobbyList[LobbyKey].map,
						CountTable(LobbyList[LobbyKey].teams[1]),
						CountTable(LobbyList[LobbyKey].teams[2]),
						LobbyList[LobbyKey].roundNum,
						{
							["timer"] = LobbyList[LobbyKey].rtime
						}
					)
				end
			end
		end
	end
end)

function IsPlayerInPB(source)
	if PBPlayers[source] then return true end
	return false
end

exports("IsPlayerInPB", function(source)
	return IsPlayerInPB(source)
end)

RegisterServerEvent('PaintBall:End')
AddEventHandler('PaintBall:End', function(LobbyId, winnerTeam)
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData and LobbyData.started then
		for i = 0, 2 do
			for playerKey, playerValue in pairs(LobbyList[LobbyKey].teams[i]) do
				TriggerClientEvent('PaintBall:End', playerValue.source, i, winnerTeam, true)
			end
		end
		Wait(1000)
		LobbyList[LobbyKey] = nil
	end
end)

RegisterServerEvent('backme')
AddEventHandler('backme', function()
	if IsPlayerInPB(source) then
		SetPlayerRoutingBucket(source, 0)
	end
end)

RegisterServerEvent('PaintBall:OnPlayerDeath')
AddEventHandler('PaintBall:OnPlayerDeath', function(LobbyId, Team, data)
	local _source = source
	local LobbyKey, LobbyData = FindLobby(LobbyId)
	if LobbyData and LobbyData.started then
		local CurrentTeamID, PlayerIndex, Player = FindPlayerInLobby(LobbyId, _source)
		if CurrentTeamID then
			LobbyList[LobbyKey].teams[CurrentTeamID][PlayerIndex].alive = false

			local aliveCount = { CountAlive(LobbyList[LobbyKey].teams[1]), CountAlive(LobbyList[LobbyKey].teams[2]) }

			for i = 1, 2 do
				for playerKey, playerValue in pairs(LobbyList[LobbyKey].teams[i]) do
					TriggerClientEvent('PaintBall:SetTeamCount', playerValue.source, CurrentTeamID,
						aliveCount[CurrentTeamID])
				end
			end

			local RoundWinner = nil
			if aliveCount[1] > aliveCount[2] and aliveCount[2] == 0 then
				LobbyList[LobbyKey].winRounds[1] = LobbyList[LobbyKey].winRounds[1] + 1
				LobbyList[LobbyKey].loseRounds[2] = LobbyList[LobbyKey].winRounds[2] + 1
				LobbyList[LobbyKey].roundCounter = LobbyList[LobbyKey].roundCounter + 1
				RoundWinner = 1
			elseif aliveCount[2] > aliveCount[1] and aliveCount[1] == 0 then
				LobbyList[LobbyKey].winRounds[2] = LobbyList[LobbyKey].winRounds[2] + 1
				LobbyList[LobbyKey].loseRounds[1] = LobbyList[LobbyKey].winRounds[1] + 1
				LobbyList[LobbyKey].roundCounter = LobbyList[LobbyKey].roundCounter + 1
				RoundWinner = 2
			end

			local PBWinner = nil
			if LobbyList[LobbyKey].winRounds[1] == LobbyList[LobbyKey].roundNum then
				PBWinner = 1
			elseif LobbyList[LobbyKey].winRounds[2] == LobbyList[LobbyKey].roundNum then
				PBWinner = 2
			end

			if PBWinner then
				TriggerEvent('PaintBall:End', LobbyId, PBWinner)
			else
				if RoundWinner then
					for i = 1, 2 do
						for playerKey, playerValue in pairs(LobbyList[LobbyKey].teams[i]) do
							playerValue.alive = true
							TriggerClientEvent('PaintBall:RoundWinner', playerValue.source, i, RoundWinner)
							TriggerClientEvent('PaintBall:setteamwin', playerValue.source,
								LobbyList[LobbyKey].winRounds[1], LobbyList[LobbyKey].winRounds[2])
						end
					end
					for playerKey, playerValue in pairs(LobbyList[LobbyKey].teams[0]) do
						TriggerClientEvent('PaintBall:setteamwin2', playerValue.source, LobbyList[LobbyKey].winRounds[1],
							LobbyList[LobbyKey].winRounds[2])
					end
					StartRound(LobbyId)
				end
			end
		end
	end
end)

AddEventHandler('playerDropped', function()
	local _source = source
	for LobbyKey, LobbyValue in pairs(LobbyList) do
		for i = 1, 2 do
			for playerKey, playerValue in pairs(LobbyValue.teams[i]) do
				if playerValue.source == _source then
					if LobbyValue and (not LobbyValue.started) then
						QuitLobby(LobbyValue.LobbyId, i, _source)
						return
					end
					local CurrentTeamID = i
					local PlayerIndex = playerKey
					local LobbyId = LobbyValue.LobbyId

					LobbyList[LobbyKey].teams[CurrentTeamID][PlayerIndex] = nil

					if playerValue.alive then
						local aliveCount = { CountAlive(LobbyList[LobbyKey].teams[1]), CountAlive(LobbyList[LobbyKey]
							.teams[2]) }

						for i = 1, 2 do
							for playerKey, playerValue in pairs(LobbyList[LobbyKey].teams[i]) do
								TriggerClientEvent('PaintBall:SetTeamCount', playerValue.source, CurrentTeamID,
									aliveCount[CurrentTeamID])
							end
						end

						local RoundWinner = nil
						if aliveCount[1] > aliveCount[2] and aliveCount[2] == 0 then
							LobbyList[LobbyKey].winRounds[1] = LobbyList[LobbyKey].winRounds[1] + 1
							LobbyList[LobbyKey].loseRounds[2] = LobbyList[LobbyKey].winRounds[2] + 1
							LobbyList[LobbyKey].roundCounter = LobbyList[LobbyKey].roundCounter + 1
							RoundWinner = 1
						elseif aliveCount[2] > aliveCount[1] and aliveCount[1] == 0 then
							LobbyList[LobbyKey].winRounds[2] = LobbyList[LobbyKey].winRounds[2] + 1
							LobbyList[LobbyKey].loseRounds[1] = LobbyList[LobbyKey].winRounds[1] + 1
							LobbyList[LobbyKey].roundCounter = LobbyList[LobbyKey].roundCounter + 1
							RoundWinner = 2
						end

						local PBWinner = nil
						if LobbyList[LobbyKey].winRounds[1] == LobbyList[LobbyKey].roundNum then
							PBWinner = 1
						elseif LobbyList[LobbyKey].winRounds[2] == LobbyList[LobbyKey].roundNum then
							PBWinner = 2
						end

						if PBWinner then
							TriggerEvent('PaintBall:End', LobbyId, PBWinner)
						else
							if RoundWinner then
								for j = 1, 2 do
									for playerKey2, playerValue2 in pairs(LobbyList[LobbyKey].teams[j]) do
										playerValue2.alive = true
										TriggerClientEvent('PaintBall:RoundWinner', playerValue2.source, j, RoundWinner)
										TriggerClientEvent('PaintBall:setteamwin', playerValue2.source,
											LobbyList[LobbyKey].winRounds[1], LobbyList[LobbyKey].winRounds[2])
									end
								end
								for playerKey3, playerValue3 in pairs(LobbyList[LobbyKey].teams[0]) do
									TriggerClientEvent('PaintBall:setteamwin2', playerValue3.source,
										LobbyList[LobbyKey].winRounds[1], LobbyList[LobbyKey].winRounds[2])
								end
								StartRound(LobbyId)
							end
						end
					end

					if #LobbyList[LobbyKey].teams[1] == 0 or #LobbyList[LobbyKey].teams[2] == 0 then
						local PBWinner = nil
						if LobbyList[LobbyKey].teams[1] == 0 then
							PBWinner = 2
						else
							PBWinner = 1
						end
						TriggerEvent('PaintBall:End', LobbyId, PBWinner)
					end
				end
			end
		end
	end
end)

AddEventHandler("weaponDamageEvent", function(sender, data)
	if IsPlayerInPB(sender) then
		if IsPlayerInPB(data.hitGlobalId) then
			return
		end
		CancelEvent()
	end
end)
