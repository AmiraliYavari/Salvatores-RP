Citizen.CreateThread(function()

	TriggerEvent('chat:addSuggestion', '/reload', 'Restart Hud')

	TriggerEvent('chat:addSuggestion', '/fps', 'Fps Menu')

	TriggerEvent('chat:addSuggestion', '/gooni', 'Head Bag Menu')

	TriggerEvent('chat:addSuggestion', '/vr', 'Reset Voice')

	TriggerEvent('chat:addSuggestion', '/extratime', 'Adding Time To Death')

	TriggerEvent('chat:addSuggestion', '/pfix', 'Fix Bug Prop Attached')

	TriggerEvent('chat:addSuggestion', '/reloadphone', 'Reload Phone')

	TriggerEvent('chat:addSuggestion', '/record', 'Rockstar Editor Menu')

	TriggerEvent('chat:addSuggestion', '/f', 'Chat Daron Organi', {
		{ name = 'Matn', help = 'Message' }
	})

	TriggerEvent('chat:addSuggestion', '/dep', 'Chat Byn Organi', {
		{ name = 'Matn', help = 'Message' }
	})

	TriggerEvent('chat:addSuggestion', '/edivision', 'Add/Remove Division', {
		{ name = 'ID',       help = 'ID' },
		{ name = 'Division', help = 'Division' },
	})

	TriggerEvent('chat:addSuggestion', '/tabligh', 'Ersal Tabligh Be Weazel News', {
		{ name = "Message", help = "Matn Tabligh" }
	})

	TriggerEvent('chat:addSuggestion', '/ads', 'Namayesh List Tablighat')

	TriggerEvent('chat:addSuggestion', '/report', 'Gozaresh Player')

	TriggerEvent('chat:addSuggestion', '/closereport', 'Clese Report')

	TriggerEvent('chat:addSuggestion', '/ad', 'Action Haye Tablighat', {
		{ name = "id",     help = "Id tabligh ra vared konid" },
		{ name = "action", help = "view/accept/decline" }
	})

	TriggerEvent('chat:addSuggestion', '/me', 'Me', {
		{ name = 'Matn', help = 'Matn' }
	})

	TriggerEvent('chat:addSuggestion', '/do', 'Do', {
		{ name = 'Matn', help = 'Matn' }
	})

	TriggerEvent('chat:addSuggestion', '/g', 'Gang chat', {
		{ name = 'Matn', help = 'Matn' }
	})

	TriggerEvent('chat:addSuggestion', '/getcode', 'Login Site Code')

	TriggerEvent('chat:addSuggestion', '/radialmenu', 'END Menu')

	TriggerEvent('chat:addSuggestion', '/timeplay', 'View Time Play')
end)
