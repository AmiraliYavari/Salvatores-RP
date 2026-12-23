ESX = nil
TriggerEvent(Config.ESX, function(obj) ESX = obj end)
local Accounts = {}
function GetAccount(account)
	return exports.gangs:GetMoneyOfGang(account)
end

function AddMoney(account, amount)
	exports.gangs:AddGangMoney(account, amount)
end

function RemoveMoney(account, amount)
	if tonumber(amount) and tonumber(amount) > 0 then
		return exports.gangs:RemoveGangMoney(account, amount)
	end
end

RegisterNetEvent("FMGangsBoss:server:withdrawMoney", function(amount)
	local src = source
	local Player = ESX.GetPlayerFromId(src)
	local job = Player.gang.name
	if RemoveMoney(job, amount) then
		TriggerEvent('For5M:SendLog', src, 'Boss Action', 'withdraw Money | -$' .. amount)
		Player.addMoney(tonumber(amount))
		TriggerClientEvent(Config.showNotification, src, "You have withdgangn: $" .. tonumber(amount), "success")
	else
		TriggerClientEvent(Config.showNotification, src, "You dont have enough money in the account!", "error")
	end
end)
RegisterNetEvent("FMGangsBoss:server:MoneyPack", function(gang, amount)
	AddMoney(gang, tonumber(amount))
end)

RegisterNetEvent("FMGangsBoss:server:depositMoney", function(amount)
	local src = source
	local Player = ESX.GetPlayerFromId(src)
	if tonumber(amount) and Player.money >= tonumber(amount) then
		local job = Player.gang.name
		Player.removeMoney(amount)
		TriggerEvent('For5M:SendLog', src, 'Boss Action', 'deposit Money | +$' .. amount)
		AddMoney(job, amount)
		TriggerClientEvent(Config.showNotification, src, "You have deposited: $" .. amount)
	else
		TriggerClientEvent(Config.showNotification, src, "You dont have enough money to add!", "error")
	end
end)

ESX.RegisterServerCallback('FMGangsBoss:getmoney', function(source, cb)
	local gangname = ESX.GetPlayerFromId(source).gang.name
	local result = GetAccount(gangname)
	cb(result)
end)

RegisterNetEvent('FMGangsBoss:server:GradeUpdate', function(data)
	local src = source
	local Player = ESX.GetPlayerFromId(src)
	local Employee = ESX.GetPlayerFromIdentifier(data.cid)

	if data.grade <= 0 then
		TriggerEvent("FMGangsBoss:server:FireEmployee", source, data)
	else
		print(data.grade)
		print(Player.gang.grade)
		if data.grade > Player.gang.grade then
			TriggerClientEvent(Config.showNotification, src, "You cannot raise your own rank.", "error")
		else
			if Employee then
				TriggerEvent('For5M:SendLog', src, 'Boss Action',
					'Player Rank Updated | ' .. Employee.fullname .. '|' .. data.grade)
				Employee.setGang(Employee.gang.name, tonumber(data.grade))
				TriggerClientEvent(Config.showNotification, src,
					'Player Rank Updated | ' .. Employee.fullname .. '|' .. data.grade, "success")
			else
				TriggerClientEvent(Config.showNotification, src, "Civilian not in city.", "error")
			end
		end
	end
end)

-- Fire Employee
RegisterNetEvent('FMGangsBoss:server:FireEmployee', function(source, target)
	local src = source
	local Player = ESX.GetPlayerFromId(src)
	local xPlayer = ESX.GetPlayerFromId(src)
	local Employee = ESX.GetPlayerFromIdentifier(target.cid)
	if Employee then
		if true then
			TriggerEvent('For5M:SendLog', src, 'Boss Action', 'Employee fired | ' .. Employee.fullname)
			Employee.setGang("nogang", 0)
			TriggerClientEvent(Config.showNotification, src, "Employee fired!", "success")
		else
			TriggerClientEvent(Config.showNotification, src, "You can\'t fire yourself", "error")
		end
	else
		exports['gangs']:RemovePlayerFromGang(target.cid)
		MySQL.Async.execute('UPDATE users SET gang = @gang, gang_grade = @gang_grade WHERE identifier = @identifier',
			{
				['@gang'] = 'nogang',
				['@gang_grade'] = 0,
				['@identifier'] = target.cid
			}, function(result)
			end)
		TriggerEvent('For5M:SendLog', src, 'Boss Action', 'Employee fired | Hex : ' .. target.cid)
		TriggerClientEvent(Config.showNotification, src, "Employee fired!", "success")
	end
end)

ESX.RegisterServerCallback('FMGangBoss:getname', function(source, cb)
	local src = source
	local Player = ESX.GetPlayerFromId(src)
	cb(Player.fullname, Player.gang.name)
end)

-- Recruit Player
RegisterNetEvent('FMGangsBoss:server:HireEmployee', function(recruit)
	local src = source
	local Player = ESX.GetPlayerFromId(src)
	local Target = ESX.GetPlayerFromId(recruit)
	if Player then
		if Target then
			TriggerEvent('For5M:SendLog', src, 'Boss Action', 'Employee hired | +' .. Target.fullname)
			Target.setGang(Player.gang.name, data.grade - 1)
			TriggerClientEvent(Config.showNotification, src, "You hired " .. (Target.fullname) .. " come " .. Player.PlayerData.job.label .. "", "success")
			TriggerClientEvent(Config.showNotification, Target.PlayerData.source,
				"You were hired as " .. Player.PlayerData.job.label .. "", "success")
		end
	end
end)

RegisterNetEvent('FMGangBoss:SetGang', function(id)
	local src = source
	local Employee = ESX.GetPlayerFromId(id)
	local Player = ESX.GetPlayerFromId(src)
	if Employee then
		TriggerEvent('For5M:SendLog', src, 'Boss Action', 'Employee hired | +' .. Employee.fullname)
		Employee.setGang(Player.gang.name, 1)
		TriggerClientEvent(Config.showNotification, src, "Employee hired!", "success")
	else
		TriggerClientEvent(Config.showNotification, src, "Civilian not in city.", "error")
	end
end)
