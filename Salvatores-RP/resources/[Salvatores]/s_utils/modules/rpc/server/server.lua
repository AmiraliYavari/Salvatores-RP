ESX.RegisterServerCallback('Discord:GetPlayersCount', function(source, cb)
    cb(#GetPlayers())
end)