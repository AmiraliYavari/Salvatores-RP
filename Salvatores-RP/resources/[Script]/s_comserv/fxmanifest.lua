fx_version 'bodacious'
game 'gta5'

lua54 'yes'

server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'config.lua',
	'server/main.lua'
}

client_scripts {
	'config.lua',
	'client/main.lua',
}

shared_script '@ox_lib/init.lua'