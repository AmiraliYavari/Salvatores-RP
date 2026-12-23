ESX = exports['essentialmode']:getSharedObject()

ESX.RegisterServerCallback('s_helpmenu:GetHelp', function(source, cb)
    cb(helpConfig)
end)