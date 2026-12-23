RegisterNetEvent('recycle:server:progress')
AddEventHandler('recycle:server:progress', function(name)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then return end
	if exports['s_inventory']:HasItem(source, name, 1) then
		if configrecycle.recycle[name] then
			xPlayer.removeInventoryItem(name, 1)
			local rewards = configrecycle.recycle[name]
			local given = {}
			for k, v in ipairs(rewards) do
				local item = configrecycle.Items[v]
				if item then
					if math.random(1, 100) <= item.chance then
						local amount = math.random(item.min, item.max)
						table.insert(given, {
							item = v,
							amount = amount
						})
						xPlayer.addInventoryItem(v, amount)
					end
				end
			end
			if #given > 0 then
				TriggerClientEvent('esx:showNotification', source, "Recycle Ba Movafaghiat Anjam Shod")
			else
				TriggerClientEvent('esx:showNotification', source, "Hich Itemi Braye Recycle Vojud Nadard")
			end
		else
			TriggerClientEvent('esx:showNotification', source, "In Item Ra Nmishe Recycle Kard")
		end
	else
		TriggerClientEvent('esx:showNotification', source, "Item Kafi Vojud Nadard")
	end
end)