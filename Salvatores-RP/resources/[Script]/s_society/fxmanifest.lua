fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'Create By Haj.Mmd(Salatores)'

server_scripts {
	'@mysql-async/lib/MySQL.lua',
	'config.lua',
	'server/main.lua'
}

client_scripts {
	'config.lua',
	'client/main.lua'
}

dependencies {
	'essentialmode',
	'cron'
}

shared_scripts {
	'@ox_lib/init.lua'
}
