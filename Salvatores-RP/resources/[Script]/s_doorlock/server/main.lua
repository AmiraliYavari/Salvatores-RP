MySQL.ready(function()
  local doors = MySQL.query.await('SELECT id, data, name FROM origen_doorlock', {})

  for i = 1, #doors do
    local doorData = json.decode(doors[i].data)
    doorData.id = doors[i].id
    doorData.name = doors[i].name

    local door = Door:new(doorData)
    door:Register()
  end
end)

lib.callback.register('s_doorlock:server:getPlayerIdentifier', function(source, data)
  if not Custom.hasPermission(source) then
    return false
  end

  local target = tonumber(data.playerTarget)
  local identifier = Framework.GetIdentifier(target)

  if not identifier then
    return false
  end

  return identifier
end)


RegisterCommand('doors', function(source)
	local xPlayer = Framework.GetPlayerFromId(source)
	if xPlayer.permission_level >= 17 or Doors[xPlayer.identifier] then
		TriggerClientEvent('s_doorlock:client:OpenMenu', source)
	end
end)