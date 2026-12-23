fx_version 'cerulean'

game 'gta5'


version '1.5.4'

ui_page 'html/ui.html'

client_scripts {
	"@gangs/Config.lua",
	'shared/config.lua',
	'client.lua',
}

server_scripts {
	"@gangs/Config.lua",
	'@oxmysql/lib/MySQL.lua',
	'shared/config.lua',
	'server.lua',
}

files {
	'html/*.*',
	'html/fonts/*.woff',
	'html/img/*.png',
	'html/img/*.jpg',
	'html/img/*.gif',
}
lua54 'yes'

escrow_ignore {
	'shared/*.lua'
}

