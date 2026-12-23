ESX.TriggerServerEvent = function(name, ...)
    while ESX == nil do Wait(100) end
    local token = nil
    local success, result = pcall(function()
        return ESX.AwaitServerCallback('sex:requestLoadKos')
    end)
    if success and result then
        token = result
    else
        print("Failed To Get KOS")
        token = nil
    end
    TriggerServerEvent(name, token, ...)
end

local points = {}
local NearId = nil

ESX.RegisterPoint = function(coords, distance, radius, key, markerdata, notifiy, cb)
	local invoke = GetInvokingResource()
    local p = promise.new()
	local point = {
		coords = coords,
		distance = distance,
		radius = radius,
		key = key,
		marker = markerdata,
		notification = notifiy,
		Enter = cb.Enter,
		In = cb.In,
		Out = cb.Out,
		resource = invoke,
	}
	local handle = ESX.Table.SizeOf(points) + 1
	points[handle] = point
	p:resolve(handle)
	return Citizen.Await(p)
end

ESX.RemovePoint = function(handle)
	points[handle] = nil
end

ESX.HidePoint = function(handle, hidden)
	if points[handle] then
		points[handle].hidden = hidden
	end
end

AddEventHandler('onKeyDown', function(key)
	if NearId and points[NearId] then
		local data = points[NearId]
		if key == data.key then
			if data.Enter then
				data.Enter(NearId)
			end
		end
	end
end)

CreateThread(function()
	Wait(5000)
	StartPointsLoop()
end)

function StartPointsLoop()
	CreateThread(function()
		while true do
			local coords = GetEntityCoords(PlayerPedId())
			for handle, point in pairs(points) do
				if not point.hidden and #(coords - point.coords) <= point.distance then
					if not point.nearby then
						points[handle].nearby = true
						CreateThread(function()
							while point.nearby do
								Wait(1)
								if point.marker then
									local m = point.marker
									DrawMarker(m.type, point.coords.x, point.coords.y, point.coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, m.size, m.size, m.size, m.color[1], m.color[2], m.color[3], m.color[4], m.up, m.camera, 2, m.rotate, false, false, false)
								end
							end
						end)
					end
					if #(coords - point.coords) <= point.radius then
						if not point.inRadius then
							NearId = handle
							points[handle].inRadius = true
							if points[handle].In then
								points[handle].In()
							end
							if point.notification then
								CreateThread(function()
                                    local type = point.notification.type
                                    local text = point.notification.text
                                    if type == 1 or type == 3 then
                                        while point.inRadius do
                                            Wait(10)
                                            if type == 1 then
                                                ESX.ShowHelpNotification(text)
                                            elseif type == 3 then
                                                ESX.Game.Utils.Draw3D(point.coords, text)
                                            end
                                        end
                                    elseif type == 2 then
                                        ESX.showTextUI(text)
                                    end
                                end)
							end
						end
					elseif point.inRadius then
						NearId = nil
						points[handle].inRadius = false
						if points[handle].Out then
							points[handle].Out()
						end
                        if points[handle].notification.type == 2 then 
                            ESX.hideTextUI()
                        end
					end
				elseif point.nearby then
					NearId = nil
					points[handle].nearby = false
					points[handle].inRadius = false
				end
			end
			Wait(750)
		end
	end)
end

AddEventHandler('onResourceStop', function(resource)
	for handle, point in pairs(points) do
		if point.resource == resource then
			print(resource)
			points[handle] = nil
		end
	end
end)