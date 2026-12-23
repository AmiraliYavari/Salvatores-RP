function ExecuteSql(query)
    local IsBusy = true
    local result = nil
    if Config.Mysql == "oxmysql" then
        if MySQL == nil then
            exports.oxmysql:execute(query, function(data)
                result = data
                IsBusy = false
            end)
        else
            MySQL.query(query, {}, function(data)
                result = data
                IsBusy = false
            end)
        end
    elseif Config.Mysql == "ghmattimysql" then
        exports.ghmattimysql:execute(query, {}, function(data)
            result = data
            IsBusy = false
        end)
    elseif Config.Mysql == "mysql-async" then   
        MySQL.Async.fetchAll(query, {}, function(data)
            result = data
            IsBusy = false
        end)
    end
    while IsBusy do
        Citizen.Wait(0)
    end
    return result
end

function AddExpiredCarToOwnerDatabase(ad)
    ExecuteSql("INSERT INTO `owned_vehicles` SET owner = '"..ad.owner.."', vehicle = '"..ad.vehicle_data.."', plate = '"..ad.plate.."'  ")
end

function UpdateCash(identifier, cash)
	local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
    local NewCash = cash / 100 * Config.Commission_Percentage
    local WithComssion = cash - NewCash
	if xPlayer then  
		xPlayer.addBank(WithComssion)
		TriggerClientEvent("ataCarMarket:Notify", xPlayer.source, Config.Local['1'] .. NewCash)
	else
        local result = ExecuteSql('UPDATE users SET bank = bank + @bank WHERE identifier = @identifier', {
            ['@bank'] = WithComssion,
            ['@identifier'] = identifier
        })
	end
end