local rcount = 1
local reqs = {}

AddEventHandler('esx:playerDropped', function(source, xPlayer)
	if xPlayer then
		for k, v in pairs(reqs) do
			if v.owner.identifier == xPlayer.identifier then
				reqs[k] = nil
			end
			if v.respond.identifier == xPlayer.identifier then
				reqs[k] = nil
			end
		end
	end
end)

local function TableLength(object)
	local count = 0
	for k, v in pairs(object) do
		count = count + 1
	end
	return count
end

local function canRespond(identifier, reqs)
	for k, v in pairs(reqs) do
		if v.respond.identifier == identifier then
			return false
		end
	end

	return true
end

local function doesHaveReq(identifier, reqs)
	for k, v in pairs(reqs) do
		if v.owner.identifier == identifier then
			return true
		end
	end

	return false
end

ESX.RegisterServerCallback('request_medicjob:list', function(source, cb)
	cb(TableLength(reqs))
end)

ESX.RegisterServerCallback('request_medicjob:getMeRequest', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local treqs = {}
		if reqs and TableLength(reqs) > 0 then
			for k, v in pairs(reqs) do
				if v.owner.identifier == xPlayer.identifier then
					local status = v.status == "open" and "❌" or "✅"
					local accept = v.status == "open" and "open" or "accepted"
					local accepterName = v.respond and v.respond.name or "NIL"

					table.insert(treqs, {
						name         = v.owner.name,
						phone        = exports["lb-phone"]:GetEquippedPhoneNumber(v.respond.identifier),
						coord        = v.owner.coord,
						reqid        = k,
						status       = status,
						id           = v.owner.id,
						accept       = accept,
						acceptername = accepterName,
					})
				end
			end
			cb(treqs)
		else
			cb(nil)
		end
	end
end)

RegisterServerEvent("request_medicjob:addreq")
AddEventHandler("request_medicjob:addreq", function()
	if GetPlayerRoutingBucket(source) ~= 0 then
		return
	end
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		if doesHaveReq(xPlayer.identifier, reqs) then
			TriggerClientEvent("esx:showNotification", source, "Shoma Az Qabl Darkhast Darid Lotfan Shakiba Bashid!")
			return
		end

		local myCoord = GetEntityCoords(GetPlayerPed(source))
		local nearbyrequest = false

		for k, v in pairs(reqs) do
			local distance = math.sqrt(
				math.pow(myCoord.x - v.owner.coord.x, 2) +
				math.pow(myCoord.y - v.owner.coord.y, 2) +
				math.pow(myCoord.z - v.owner.coord.z, 2)
			)
			if distance <= 10.0 then
				nearbyrequest = true
				break
			end
		end

		if not nearbyrequest then
			reqs[tostring(rcount)] = {
				owner = {
					identifier = xPlayer.identifier,
					name = xPlayer.fullname,
					coord = myCoord,
					id = source
				},
				respond = {
					name = "none",
					identifier = "none"
				},
				status = "open",
				time = os.time()
			}
			rcount = rcount + 1
			TriggerClientEvent("esx:showNotification", source, "Darkhast Shoma Baraye Ambulance Ersal Shod")
		else
			TriggerClientEvent("esx:showNotification", source, "Dar Nazdiki Shoma Az Ghabel Darkhast Ambulance Vojud Darad")
		end
	end
end)

RegisterServerEvent("request_medicjob:creqs2")
AddEventHandler("request_medicjob:creqs2", function(id)
	local reqid = id
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "ambulance" then
		if reqs[reqid] then
			local req = reqs[reqid]
			TriggerClientEvent("esx:showNotification", source, "Shoma Request Ra Bastid!")
			local xPlayer2 = ESX.GetPlayerFromIdentifier(req.owner.identifier)
			if xPlayer2 then
				TriggerClientEvent("esx:showNotification", xPlayer2.source, "Request Ambulance Shoma Baste Shod")
				TriggerClientEvent("request_medicjob:delblip", xPlayer2.source)
			end
			reqs[reqid] = nil
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Request Mored Nazar Vojod Nadarad")
		end
	end
end)

RegisterServerEvent("request_medicjob:creqs")
AddEventHandler("request_medicjob:creqs", function()
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		local reqId = nil
		for id, req in pairs(reqs) do
			if req.owner.identifier == xPlayer.identifier then
				reqId = id
				break
			end
		end

		if reqId then
			local req = reqs[reqId]
			TriggerClientEvent("esx:showNotification", source, "Darkhast Shoma Baste Shod")
			if req.respond.identifier ~= "none" then
				TriggerClientEvent("request_medicjob:delblip", source)
				local xPlayer2 = ESX.GetPlayerFromIdentifier(req.respond.identifier)
				if xPlayer2 then
					TriggerClientEvent("esx:showNotification", xPlayer2.source, "Darkhast Ambulance Baste Shod")
				end
			end
			reqs[reqId] = nil
		end
	end
end)

RegisterServerEvent("request_medicjob:areqs")
AddEventHandler("request_medicjob:areqs", function(id)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "ambulance" then
		if not canRespond(xPlayer.identifier, reqs) then
			TriggerClientEvent("esx:showNotification", source, "Shoma Request Accept Shode Darid")
			return
		end
		local reqid = tostring(id)
		if reqs[reqid] then
			if reqs[reqid].status == "open" then
				local req = reqs[reqid]
				req.status = "pending"
				req.respond.name = xPlayer.fullname
				req.respond.identifier = xPlayer.identifier
				TriggerClientEvent("esx:showNotification", source, "Shoma Request " .. req.owner.name .. " Ra Ghabol Kardid")
				TriggerClientEvent("request_medicjob:acceptq", source, reqid, reqs[reqid].owner.source)
				local xPlayer2 = ESX.GetPlayerFromIdentifier(req.owner.identifier)
				if xPlayer2 then
					TriggerClientEvent("esx:showNotification", xPlayer2.source, "Darkhast Shoma Tavasot Vahed Ambulance Ghabool Shod")
					TriggerClientEvent("request_medicjob:addblip", xPlayer2.source, source, GetEntityCoords(GetPlayerPed(source)), xPlayer.fullname)
				end
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "In Request Ghablan Tavasot Kasi Javab Dade Shode Ast")
			end
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Request Mored Nazar Vojod Nadarad")
		end
	end
end)

RegisterServerEvent("request_medicjob:dreqs")
AddEventHandler("request_medicjob:dreqs", function(id)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "ambulance" then
		local reqid = tostring(id)
		if reqs[reqid] then
			local req = reqs[reqid]
			if req.status == "pending" and req.respond.identifier == xPlayer.identifier then
				req.status = "open"
				req.respond.name = "none"
				req.respond.identifier = "none"
				TriggerClientEvent("esx:showNotification", xPlayer.source, "Shoma Request Ra Bastid")
				local xPlayer2 = ESX.GetPlayerFromIdentifier(req.owner.identifier)
				if xPlayer2 then
					TriggerClientEvent("esx:showNotification", xPlayer2.source, "Request Ambulance Shoma Decline Shod")
					TriggerClientEvent("request_medicjob:delblip", xPlayer2.source)
				end
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Shoma Nmitavani In Request Ra Decline Konid")
			end
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Request Mored Nazar Vojod Nadarad")
		end
	end
end)

ESX.RegisterServerCallback('request_medicjob:getReqs', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "ambulance" then
		local treqs = {}
		local status
		local accept
		if TableLength(reqs) > 0 then
			for k, v in pairs(reqs) do
				if v.status == "open" then
					status = "❌"
					accept = "open"
				else
					status = "✔️"
					accept = "accepted"
				end
				table.insert(treqs, {
					name   = v.owner.name,
					phone  = exports["lb-phone"]:GetEquippedPhoneNumber(v.owner.identifier),
					coord  = v.owner.coord,
					reqid  = k,
					status = status,
					accept = accept,
					id     = v.owner.id,
				})
			end
			cb(treqs)
		else
			TriggerClientEvent("esx:showNotification", source, "DarKhasti Vojod Nadarad")
		end
	end
end)


ESX.RegisterServerCallback('request_medicjob:acceptername', function(source, cb, id)
	local reqid = tostring(id)
	if reqid and reqs[reqid] then
		local req = reqs[reqid]
		cb(req.respond.name)
	end
end)

ESX.RegisterServerCallback('request_medicjob:getcoord', function(source, cb, id)
	if tonumber(id) and GetPlayerName(tonumber(id)) then
		local coord = GetEntityCoords(GetPlayerPed(id))
		cb(coord)
	end
end)

function CheckReqs()
	if TableLength(reqs) > 0 then
		for k, v in pairs(reqs) do
			if os.time() - v.time >= 600 and v.respond.name == "none" then
				local xPlayer = ESX.GetPlayerFromIdentifier(reqs[k].owner.identifier)
				if xPlayer then
					TriggerClientEvent("esx:showNotification", xPlayer.source, "DarKhast Ambulance Shoma Bedalil Adam Pasokhgoyi Baste Shod")
				end
				reqs[k] = nil
			end
		end
	end
	SetTimeout(5000, CheckReqs)
end

CheckReqs()
