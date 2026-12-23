function checkgarages()
	MySQL.Async.execute('UPDATE owned_vehicles SET `parking` = @injabezar WHERE `type` = @type AND `parking` IS NULL ', {
		['@type'] = 'car',
		['@injabezar'] = Config.defaultgarageCAR,
	}, function(rowsChanged)
		if rowsChanged > 0 then
			print(('^1 [S_Garage System] ^7: %s vehicle(CAR) park in %s!'):format(rowsChanged, Config.defaultgarage))
		end
	end)
	MySQL.Async.execute('UPDATE owned_vehicles SET `parking` = @injabezar WHERE `type` =  @type AND `parking` IS NULL ',
		{
			['@type'] = 'boat',
			['@injabezar'] = Config.defaultgarageBOAT,
		}, function(rowsChanged)
		if rowsChanged > 0 then
			print(('^1 [S_Garage System] ^7: %s vehicle(BOAT) park in %s!'):format(rowsChanged, Config.defaultgarage))
		end
	end)
	MySQL.Async.execute('UPDATE owned_vehicles SET `parking` = @injabezar WHERE `type` = @type AND `parking` IS NULL ', {
		['@type'] = 'aircraft',
		['@injabezar'] = Config.defaultgarageAIR,
	}, function(rowsChanged)
		if rowsChanged > 0 then
			print(('^1 [S_Garage System] ^7: %s vehicle(AIRCRAFT) park in %s!'):format(rowsChanged, Config.defaultgarage))
		end
	end)
end