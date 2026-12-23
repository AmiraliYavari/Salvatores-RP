local carblip = 0

RegisterNetEvent('request_mechanicjob:addblip')
AddEventHandler('request_mechanicjob:addblip', function(id, coords, name)
	local id = id
	if carblip ~= 0 then
		RemoveBlip(carblip)
		carblip = 0
	end
	Wait(2000)
	carblip = AddBlipForCoord(coords)
	SetBlipSprite(carblip, 56)
	SetBlipFlashes(carblip, true)
	SetBlipColour(carblip, 17)
	SetBlipFlashTimer(carblip, 5000)
	BeginTextCommandSetBlipName('STRING')
	AddTextComponentSubstringPlayerName('Mechanic Officer')
	EndTextCommandSetBlipName(carblip)
	while carblip ~= 0 do
		Wait(1000)
		ESX.TriggerServerCallback('request_mechanicjob:getcoord', function(coords)
			if coords ~= nil then
				SetBlipCoords(carblip, coords.x, coords.y, coords.z)
			else
				RemoveBlip(carblip)
				carblip = 0
			end
		end, id)
		ESX.ShowAdvancedNotification(name, '~g~Dar rah ast~s~', '/Mechanic To Open Request Menu', 'CHAR_CARSITE2', 7)
	end
end)

RegisterCommand('mechanic', function()
	ESX.TriggerServerCallback('request_mechanicjob:getMeRequest', function(reqs)
		local elements = {}
		if not reqs or #reqs == 0 then
			ESX.ShowNotification("Shoma Request Baz Nadarid")
		else
			for _, req in ipairs(reqs) do
				local emoji = req.accept ~= "open" and "✅" or "❌"
				table.insert(elements,
					{ label = "Request ID: " .. req.reqid .. " | Accept: " .. emoji, value = req.reqid })
				if req.accept ~= "open" then
					table.insert(elements, { label = "Accepted By: " .. req.acceptername })
					table.insert(elements, { label = "Call", value = "call", phoneNumber = req.phone })
				end
			end

			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'mechanic_request_menu', {
				title    = "Mechanic Request",
				align    = 'left',
				elements = elements
			}, function(data, menu)
				if data.current.value == "call" then
					local phoneNumber = data.current.phoneNumber
					exports["lb-phone"]:CreateCall({
						number = phoneNumber
					})
				end
			end, function(data, menu)
				menu.close()
			end)
		end
	end)
end)

RegisterNetEvent('request_mechanicjob:delblip')
AddEventHandler('request_mechanicjob:delblip', function()
	if carblip ~= 0 then
		RemoveBlip(carblip)
		carblip = 0
	end
end)

RegisterNetEvent('request_mechanicjob:acceptq', function(id, id2)
	ExecuteCommand('f Darkhast ' .. id .. ' Accept Shod')
	ESX.TriggerServerCallback('request_mechanicjob:getcoord', function(coords)
		SetNewWaypoint(coords.x, coords.y)
	end, id2)
end)

local function OpenReqsListMechnic()
	ESX.TriggerServerCallback('request_mechanicjob:getReqs', function(reqs)
		local elements = {}
		for i = 1, #reqs, 1 do
			table.insert(elements, {
				label = "Request ID : " .. reqs[i].reqid .. " | Accept : " .. reqs[i].status,
				id = reqs[i].id,
				icname = reqs[i].name,
				reqid = reqs[i].reqid,
				status = reqs[i].status,
				phone = reqs[i].phone,
				accept = reqs[i].accept,
			})
		end
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'reqs_lists_mechanic', {
			title    = "Requests Menu",
			align    = 'top-left',
			elements = elements
		}, function(data, menu)
			local elements = {}
			local id = data.current.reqid
			ESX.TriggerServerCallback('request_mechanicjob:acceptername', function(acceptername)
				ESX.TriggerServerCallback('esx:checkName', function(name)
					table.insert(elements, { label = "ID : " .. id })
					table.insert(elements, { label = "Accept status : " .. data.current.status })
					if data.current.accept == "open" then
						table.insert(elements, { label = "Accept", value = "yes" })
					else
						table.insert(elements, { label = "Accepted By : " .. acceptername })
					end
					if acceptername == name then
						table.insert(elements, { label = "Finish", value = "finish" })
						table.insert(elements, { label = "Decline", value = "decline" })
					end
					table.insert(elements, { label = "Pin location", value = "loc" })
					table.insert(elements, { label = "Call", value = "call" })
					ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'reqs_list_mechanic2', {
						title    = "Request ID: (" .. id .. ")",
						align    = 'top-left',
						elements = elements
					}, function(data2, menu2)
						menu2.close()
						if data2.current.value == 'yes' then
							TriggerServerEvent('request_mechanicjob:areqs', data.current.reqid)
							ESX.UI.Menu.CloseAll()
						elseif data2.current.value == 'finish' then
							TriggerServerEvent("request_mechanicjob:creqs", data.current.reqid)
							ESX.UI.Menu.CloseAll()
						elseif data2.current.value == 'call' then
							local phoneNumber = data.current.phone
							exports["lb-phone"]:CreateCall({
								number = phoneNumber
							})
						elseif data2.current.value == 'decline' then
							TriggerServerEvent("request_mechanicjob:dreqs", data.current.reqid)
							ESX.UI.Menu.CloseAll()
						elseif data2.current.value == 'loc' then
							ESX.TriggerServerCallback('request_mechanicjob:getcoord', function(coords)
								SetNewWaypoint(coords.x, coords.y)
							end, data.current.id)
						end
					end, function(data2, menu2)
						menu2.close()
					end)
				end)
			end, id)
		end, function(data, menu)
			menu.close()
		end)
	end)
end

RegisterNetEvent('request_mechanicjob:openreqs')
AddEventHandler('request_mechanicjob:openreqs', function(source)
	OpenReqsListMechnic()
end)