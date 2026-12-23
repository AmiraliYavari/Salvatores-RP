ESX                           = {}
ESX.PlayerData                = {}
ESX.PlayerLoaded              = false
ESX.UI                        = {}
ESX.UI.HUD                    = {}
ESX.UI.HUD.RegisteredElements = {}
ESX.UI.Menu                   = {}
ESX.UI.Menu.RegisteredTypes   = {}
ESX.UI.Menu.Opened            = {}
ESX.Game                      = {}
ESX.Game.Utils                = {}
ESX.Scaleform                 = {}
ESX.Scaleform.Utils           = {}
ESX.Streaming                 = {}
ESX.CheckPoints               = {}
ESX.resourceBlips             = {}

AddEventHandler('esx:getSharedObject', function(cb)
	cb(ESX)
end)

function getSharedObject()
	return ESX
end

exports('getSharedObject', getSharedObject)