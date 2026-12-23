fx_version 'bodacious'
game 'gta5'
lua54 'yes'
server_scripts {
	"@oxmysql/lib/MySQL.lua",
	"config.lua",
	"server/server.lua",
}

client_scripts {
	'@ox_lib/init.lua',
	"config.lua",
	"client/client.lua"
}