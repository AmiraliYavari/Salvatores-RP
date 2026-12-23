db = {}

RegisterServerEvent('db:updateUser')
AddEventHandler('db:updateUser', function(token, new)
	if not ESX.isValidToken(token) then return end
	if ESX.Players[source] then
		local newTable = { firstname = new.firstname, lastname = new.lastname, gender = new.gender, dateofbirth = os.date("%Y-%m-%d") }
		ESX.Players[source].set("gender", tonumber(new.gender))
		db.updateUser(ESX.Players[source].identifier, newTable)
	else
		print('System : Login User Peyda Nashod')
	end
end)

function db.updateUser(identifier, new, callback)
	local sets = {}
	local values = {}
	for k, v in pairs(new) do
		sets[#sets + 1] = ("`%s` = ?"):format(k)
		if type(v) == "table" then
			values[#values + 1] = json.encode(v)
		else
			values[#values + 1] = v
		end
	end
	values[#values + 1] = identifier
	local query = ("UPDATE users SET %s WHERE identifier = ?"):format(table.concat(sets, ", "))
	MySQL.update(query, values, function(rowsChanged)
		if callback then
			callback(rowsChanged and rowsChanged > 0)
		end
	end)
end

function db.createUser(identifier, license, discord, callback)
    MySQL.Async.execute(
        'INSERT INTO users (identifier, money, bank, `group`, inventory, loadout, permission_level, license, discord) VALUES (@identifier, @money, @bank, @group, @inventory, @loadout, @permission_level, @license, @discord)',
        {
            ['@identifier']       = identifier,
            ['@money']            = settings.defaultSettings.startingCash,
            ['@bank']             = settings.defaultSettings.startingBank,
            ['@license']          = license,
            ['@discord']          = discord,
            ['@group']            = 'user',
            ['@inventory']        = '{"2":{"name":"water","info":[],"amount":5},"3":{"name":"bread","info":[],"amount":5},"4":{"name":"phone","info":[],"amount":1}}',
            ['@loadout']          = '[]',
            ['@permission_level'] = 0
        }, function(e)
            if callback then callback() end
        end)
end

function db.doesUserExist(identifier, callback)
	MySQL.query('SELECT * FROM `users` WHERE `identifier` = @identifier',
		{ ['@identifier'] = identifier }, function(users)
			if users[1] then
				callback(true)
			else
				callback(false)
			end
		end)
end

function db.retrieveUser(identifier, callback)
	MySQL.query('SELECT * FROM users WHERE `identifier`= @identifier;',
		{ ['identifier'] = identifier }, function(users)
			if users[1] then
				callback(users[1])
			else
				callback(false)
			end
		end)
end
