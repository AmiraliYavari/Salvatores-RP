fx_version 'cerulean'
game 'gta5' 

client_scripts {
    'client/main.lua',
}

server_scripts { 
    '@mysql-async/lib/MySQL.lua',
    'server/main.lua',
}

server_exports {
	'BanThis'
}
