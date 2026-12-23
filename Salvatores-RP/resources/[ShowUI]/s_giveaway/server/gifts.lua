function giveGift(type, src)
	local xPlayer = getXPlayer(src)

	if type == "1" then -- AddItem
		if Config.Framework == "qb" or Config.Framework == "oldqb" then
			xPlayer.Functions.AddItem(gift.item, tonumber(gift.amount))
		else
			for i = 1, tonumber(gift.amount) do
				xPlayer.addInventoryItem(gift.item, 1)
			end
		end
	elseif type == "3" then --AddMoney
		if Config.Framework == "qb" or Config.Framework == "oldqb" then
			xPlayer.Functions.AddMoney('bank', tonumber(gift.amount), "Giveaway!")
		else
			xPlayer.addBank(tonumber(gift.amount))
		end
	elseif type == "4" then -- Weapon
		for i = 1, tonumber(gift.amount) do
			xPlayer.addInventoryItem(gift.item, 1)
		end
	-- else -- AddCar
	-- 	local plate = GeneratePlate()

	-- 	if Config.Framework == "qb" or Config.Framework == "oldqb" then
	-- 		mysqlQuery(
	-- 			'INSERT INTO player_vehicles (license, citizenid, vehicle, hash, mods, plate, garage, state) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
	-- 			{
	-- 				xPlayer.PlayerData.license,
	-- 				xPlayer.PlayerData.citizenid,
	-- 				gift.item,
	-- 				GetHashKey(gift.item),
	-- 				'{}',
	-- 				plate,
	-- 				'pillboxgarage',
	-- 				1
	-- 			})
	-- 		TriggerClientEvent("izzy_giveaway:client:updateProperties", src, plate, gift.item)
	-- 	else
	-- 		mysqlQuery('INSERT INTO owned_vehicles (owner, plate, vehicle) VALUES (?, ?, ?)',
	-- 			{ xPlayer.identifier, plate,
	-- 				'{"plate":"' .. plate .. '","model":"' .. GetHashKey(gift.item) .. '"' .. '}'
	-- 			})
	-- 		-- TriggerClientEvent("izzy_giveaway:client:updateProperties", src, plate, gift.item)
	-- 	end
	end
end
