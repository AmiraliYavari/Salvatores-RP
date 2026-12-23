local function checkDistance(source, target, distance)
	local sourcePed = GetPlayerPed(source)
	local targetPed = GetPlayerPed(target)
	if sourcePed == 0 or targetPed == 0 then return false end
	return #(GetEntityCoords(sourcePed) - GetEntityCoords(targetPed)) < distance
end

RegisterNetEvent('citizen:handcuff', function(target, playerheading, playerCoords, playerlocation)
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	local tPlayer = ESX.GetPlayerFromId(target)
	if xPlayer and tPlayer then
		if GetPlayerName(target) then
			if checkDistance(source, target, 6.0) then
				if exports['s_inventory']:HasItem(source, 'handcuff', 1) then
					if not tPlayer.get('IsDead') and not tPlayer.get('Injure') then
						if not tPlayer.get('Cuffed') then
							tPlayer.set('Cuffed', true)
							TriggerClientEvent('citizen:getarrested', target, playerheading, playerCoords, playerlocation)
							TriggerClientEvent('citizen:doarrested', source)
							xPlayer.removeInventoryItem('handcuff', 1)
						else
							TriggerClientEvent('esx:showNotification', source, 'Shoma Nemitavanid Kasi Ra Ke Cuff Boode Ast Ra Cuff Konid')
						end
					else
						TriggerClientEvent('esx:showNotification', source, 'Fard Morod Nazar Zakhmi Hast')
					end
				else
					TriggerClientEvent('esx:showNotification', source, 'Shoma DastBand Nadarid')
				end
			else
				TriggerClientEvent('esx:showNotification', source, 'Fard Az Shoma Dour Ast')
			end
		end
	end
end)

RegisterNetEvent('citizen:uncuff', function(token, target, playerheading, playerCoords, playerlocation)
	if not ESX.isValidToken(token) then return end
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	local tPlayer = ESX.GetPlayerFromId(target)
	if xPlayer and tPlayer then
		if GetPlayerName(target) then
			if checkDistance(source, target, 6.0) then
				if exports['s_inventory']:HasItem(source, 'handcuffkey', 1) then
					if tPlayer.get('Cuffed') then
						tPlayer.set('Cuffed', false)
						TriggerClientEvent('citizen:getuncuffed', target, playerheading, playerCoords, playerlocation)
						TriggerClientEvent('citizen:douncuffing', source)
						xPlayer.addInventoryItem('handcuff', 1)
					else
						TriggerClientEvent('esx:showNotification', source, 'Dast Fard Mored Nazar Baz Ast')
					end
				else
					TriggerClientEvent('esx:showNotification', source, 'Shoma Kilid DastBand Nadarid')
				end
			else
				TriggerClientEvent('esx:showNotification', source, 'Fard Az Shoma Dour Ast')
			end
		end
	end
end)

RegisterNetEvent('citizen:drag', function(target)
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	local tPlayer = ESX.GetPlayerFromId(target)
	if xPlayer and tPlayer then
		if GetPlayerName(target) then
			if checkDistance(source, target, 6.0) then
				if tPlayer.get('Cuffed') then
					if tPlayer.get('Dragging') then
						tPlayer.set('Dragging', false)
						xPlayer.set('Dragging', nil)
						TriggerClientEvent('citizen:drag', target, false)
						TriggerClientEvent('citizen:draging', source, false)
					else
						tPlayer.set('Dragging', true)
						xPlayer.set('Dragging', target)
						TriggerClientEvent('citizen:drag', target, source)
						TriggerClientEvent('citizen:draging', source, true)
					end
				else
					TriggerClientEvent('esx:showNotification', source, 'Dast Fard Mored Nazar Baz Ast')
				end
			else
				TriggerClientEvent('esx:showNotification', source, 'Fard Az Shoma Dour Ast')
			end
		end
	end
end)

RegisterNetEvent('citizen:disabledrag', function(targetId)
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then return end
	if targetId and targetId ~= -1 then
		local tPlayer = ESX.GetPlayerFromId(targetId)
		if tPlayer then
			tPlayer.set('Dragging', false)
			TriggerClientEvent('citizen:drag', targetId, false)
		end
	end
	xPlayer.set('Dragging', nil)
	TriggerClientEvent('citizen:draging', source, false)
end)

RegisterNetEvent('citizen:dragdata', function(state)
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		xPlayer.set('Dragging', state)
	end
end)

RegisterNetEvent('citizen:changecuffdata', function(status)
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer then
		xPlayer.set('Cuffed', status)
	end
end)

RegisterNetEvent('citizen:putvehicle', function(target)
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	local tPlayer = ESX.GetPlayerFromId(target)
	if xPlayer and tPlayer then
		if GetPlayerName(target) then
			if checkDistance(source, target, 6.0) then
				if tPlayer.get('Cuffed') then
					TriggerClientEvent('citizen:putvehicle', target)
				else
					TriggerClientEvent('esx:showNotification', source, 'Dast Fard Mored Nazar Baz Ast')
				end
			else
				TriggerClientEvent('esx:showNotification', source, 'Fard Az Shoma Dour Ast')
			end
		end
	end
end)

RegisterNetEvent('citizen:putoutvehicle', function(target)
	local source = source
	local xPlayer = ESX.GetPlayerFromId(source)
	local tPlayer = ESX.GetPlayerFromId(target)
	if xPlayer and tPlayer then
		if GetPlayerName(target) then
			if checkDistance(source, target, 6.0) then
				if tPlayer.get('Cuffed') then
					TriggerClientEvent('citizen:putoutvehicle', target)
				else
					TriggerClientEvent('esx:showNotification', source, 'Dast Fard Mored Nazar Baz Ast')
				end
			else
				TriggerClientEvent('esx:showNotification', source, 'Fard Az Shoma Dour Ast')
			end
		end
	end
end)

ESX.RegisterServerCallback("citizen:GetPedStatus", function(source, cb, target)
	local xPlayer = ESX.GetPlayerFromId(tonumber(target))
	if xPlayer then
		local Dead = xPlayer.get('IsDead') or false
		local Injure = xPlayer.get('Injure') or false
		local IsCuffed = xPlayer.get('Cuffed') or false
		local Drag = xPlayer.get('Dragging') or false
		cb(IsCuffed, Injure, Dead, Drag)
	else
		cb(false, false, false, false)
	end
end)