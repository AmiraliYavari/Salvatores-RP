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

ESX.RegisterServerCallback('request_mechanicjob:list', function(source, cb)
	cb(TableLength(reqs))
end)

ESX.RegisterServerCallback('request_mechanicjob:getMeRequest', function(source, cb)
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

RegisterServerEvent("request_mechanicjob:addreq")
AddEventHandler("request_mechanicjob:addreq", function()
	if GetPlayerRoutingBucket(source) ~= 0 then
		return
	end
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		if doesHaveReq(xPlayer.identifier, reqs) then
			TriggerClientEvent("esx:showNotification", source, "Shoma Az Qabl Darkhast Darid Lotfan Shakiba Bashid!")
			return
		end

		reqs[tostring(rcount)] = {
			owner = {
				identifier = xPlayer.identifier,
				name = xPlayer.fullname,
				coord = GetEntityCoords(GetPlayerPed(source)),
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
		TriggerClientEvent("esx:showNotification", source, "Darkhast Shoma Baraye Mechanic Ersal Shod")
	end
end)

RegisterServerEvent("request_mechanicjob:creqs")
AddEventHandler("request_mechanicjob:creqs", function(id)
	local reqid = id
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "mechanic" then
		if reqs[reqid] then
			local req = reqs[reqid]
			TriggerClientEvent("esx:showNotification", source, "Shoma Request Ra Bastid!")
			local xPlayer2 = ESX.GetPlayerFromIdentifier(req.owner.identifier)
			if xPlayer2 then
				TriggerClientEvent("esx:showNotification", xPlayer2.source, "Request Mechanic Shoma Baste Shod")
				TriggerClientEvent("request_mechanicjob:delblip", xPlayer2.source)
			end
			reqs[reqid] = nil
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Request Mored Nazar Vojod Nadarad")
		end
	end
end)

RegisterServerEvent("request_mechanicjob:areqs")
AddEventHandler("request_mechanicjob:areqs", function(id)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "mechanic" then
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
				TriggerClientEvent("request_mechanicjob:acceptq", source, reqid, reqs[reqid].owner.source)
				local xPlayer2 = ESX.GetPlayerFromIdentifier(req.owner.identifier)
				if xPlayer2 then
					TriggerClientEvent("esx:showNotification", xPlayer2.source, "Darkhast Shoma Tavasot Vahed Mechanic Ghabool Shod")
					TriggerClientEvent("request_mechanicjob:addblip", xPlayer2.source, source, GetEntityCoords(GetPlayerPed(source)), xPlayer.fullname)
				end
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },"In Request Ghablan Tavasot Kasi Javab Dade Shode Ast")
			end
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Request Mored Nazar Vojod Nadarad")
		end
	end
end)

RegisterServerEvent("request_mechanicjob:dreqs")
AddEventHandler("request_mechanicjob:dreqs", function(id)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "mechanic" then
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
					TriggerClientEvent("esx:showNotification", xPlayer2.source, "Request Mechanic Shoma Decline Shod")
					TriggerClientEvent("request_mechanicjob:delblip", xPlayer2.source)
				end
			else
				TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Shoma Nmitavani In Request Ra Decline Konid")
			end
		else
			TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, " Request Mored Nazar Vojod Nadarad")
		end
	end
end)

ESX.RegisterServerCallback('request_mechanicjob:getReqs', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer and xPlayer.job.name == "mechanic" then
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


ESX.RegisterServerCallback('request_mechanicjob:acceptername', function(source, cb, id)
	local reqid = tostring(id)
	if reqid and reqs[reqid] then
		local req = reqs[reqid]
		cb(req.respond.name)
	end
end)

ESX.RegisterServerCallback('request_mechanicjob:getcoord', function(source, cb, id)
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
					TriggerClientEvent("esx:showNotification", xPlayer.source, "DarKhast Mechanic Shoma Bedalil Adam Pasokhgoyi Baste Shod")
				end
				reqs[k] = nil
			end
		end
	end
	SetTimeout(5000, CheckReqs)
end

CheckReqs()
