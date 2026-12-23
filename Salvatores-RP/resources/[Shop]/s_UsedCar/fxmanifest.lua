fx_version 'adamant'
game 'gta5'
author 'atarevals'
description 'Used Vehicle Market'
version '1.1'
lua54 'yes'

client_scripts {
	'client/client.lua',
	'client/function_client.lua'
}


shared_scripts {
	'config.lua'
}

server_scripts {
	"@oxmysql/lib/MySQL.lua",
	'server/function_server.lua',
	'server/server.lua',
}

ui_page 'client/html/index.html'


files {
    'client/html/**'
}



escrow_ignore {
    "server/function_server.lua",
	'client/function_client.lua',
	'config.lua'
}
