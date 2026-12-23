ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local lsdCooldown = {}
ESX.RegisterUsableItem('caffeine', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	local currentTime = os.time()
	if lsdCooldown[source] and currentTime - lsdCooldown[source] < (60 * 31) then
		TriggerClientEvent('esx:showNotification', source, '~r~ Masraft Ziyad Khob Nist Azizam!')
		return
	end
	lsdCooldown[source] = currentTime
	xPlayer.removeInventoryItem("caffeine", 1)
	TriggerClientEvent('weaponry:ReduceRecoil', source)
end)


AddEventHandler('playerDropped', function()
	if lsdCooldown[source] then
		lsdCooldown[source] = nil
	end
end)