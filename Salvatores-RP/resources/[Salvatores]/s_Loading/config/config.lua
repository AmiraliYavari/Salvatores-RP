Config                      = {}

Config.MaxNameLength        = 20 -- Max Name Length.
Config.EnableBlur           = true

Config.Notification         = function(message)
	if type == "success" then
		TriggerEvent('esx:showNotification', message)
	elseif type == "error" then
		TriggerEvent('esx:showNotification', message)
	elseif type == "info" then
		TriggerEvent('esx:showNotification', message)
	end
end