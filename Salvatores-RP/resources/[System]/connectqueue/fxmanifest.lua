fx_version 'cerulean'
game 'gta5'

server_scripts {
	'@mysql-async/lib/MySQL.lua',
	'server/sv_queue_config.lua',
	'connectqueue.lua',
	'server/sv_queue.lua'
}

client_script 'client/cl_queue.lua'