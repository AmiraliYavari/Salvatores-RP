fx_version 'adamant'
game 'gta5'
lua54 'yes'

shared_script {
	'config/config.lua',
}

server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'server/main.lua'
}

client_scripts {
	'client/main.lua'
}

ui_page 'html/index.html'

files {
	'html/index.html',
	'html/js/*.js',
	'html/css/style.css',
	'config/translation.js'
}

escrow_ignore {
	'config/*.lua',
	'client/*.lua',
	'server/*.lua',
}