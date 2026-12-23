ESX = nil


TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)


ESX.RegisterServerCallback('getUserPhoneNumber', function(source, cb, playerId)
  
    MySQL.Async.fetchScalar('SELECT phone FROM users WHERE identifier = @identifier', {
        ['@identifier'] = playerId
    }, function(phoneNumber)
        if phoneNumber then
 
            cb(phoneNumber)
        else

            cb(nil)
        end
    end)
end)
