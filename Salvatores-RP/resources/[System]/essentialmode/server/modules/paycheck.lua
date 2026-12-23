ESX.StartPayCheck = function()
	function payCheck()
		local xPlayers = ESX.GetPlayers()
		for i = 1, #xPlayers, 1 do
			local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
			local job     = xPlayer.job.grade_name
			local jsalary = xPlayer.job.grade_salary
			if jsalary > 0 then
				if job ~= 'nojob' then
					TriggerEvent('esx_society:getSociety', xPlayer.job.name, function(society)
						if society ~= nil then
							TriggerEvent('esx_addonaccount:getSharedAccount', society.account, function(account)
								if account.money >= jsalary then
									xPlayer.addBank(jsalary)
									account.removeMoney(jsalary)
									TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, _U('bank'), _U('received_paycheck'), _U('received_help', jsalary), 'CHAR_BANK_MAZE', 9)
								else
									if not ESX.BasicJobs[xPlayer.job.name] then
										xPlayer.addBank(jsalary)
										TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, _U('bank'), _U('received_paycheck'), _U('received_help', jsalary), 'CHAR_BANK_MAZE', 9)
									else
										TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, _U('bank'), _U('received_paycheck'), _U('company_nomoney'), 'CHAR_BANK_MAZE', 9)
									end
								end
							end)
						else
							xPlayer.addBank(jsalary)
							TriggerClientEvent('esx:showAdvancedNotification', xPlayer.source, _U('bank'), _U('received_paycheck'), _U('received_help', jsalary), 'CHAR_BANK_MAZE', 9)
						end
					end)
				end
			end
		end
		SetTimeout(Config.PaycheckInterval, payCheck)
	end

	SetTimeout(Config.PaycheckInterval, payCheck)
end

ESX.StartPayCheck()