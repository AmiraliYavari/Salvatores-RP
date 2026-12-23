fx_version 'cerulean'
game 'gta5'
author 'OrigenNetwork'
version '1.0.2'
shared_scripts {
	'@ox_lib/init.lua',
	'init.lua',
	'config/config.lua',
	'config/translations/*.lua',
}
client_scripts {
	'custom/client/*.lua',
	'client/*.lua',
}
server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'custom/server/*.lua',
    'server/server_config.lua',
    'server/door.lua',
    'server/main.lua',
}

ui_page 'ui/index.html'
files {
	'ui/*.*',
	'ui/**/*.*',
}
lua54 'yes'

escrow_ignore {
	'config/*.lua',
	'config/**/*.lua',
	'custom/**/*.lua',
}