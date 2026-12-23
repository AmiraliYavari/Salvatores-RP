fx_version 'cerulean'
game 'gta5'

server_scripts {
	'@essentialmode/locale.lua',
	'@mysql-async/lib/MySQL.lua',
	'locales/en.lua',
	'config.lua',
	'server/main.lua',
	'client/jobs/fueler.lua',
	'client/jobs/lumberjack.lua',
	'client/jobs/slaughterer.lua',
	'client/jobs/tailor.lua',
	'server/Fisher_sv.lua',
	'server/garbage.lua',
}

client_scripts {
	'@ox_lib/init.lua',
	'@essentialmode/locale.lua',
	'locales/en.lua',
	'config.lua',
	'client/jobs/fueler.lua',
	'client/jobs/lumberjack.lua',
	'client/jobs/slaughterer.lua',
	'client/jobs/tailor.lua',
	'client/main.lua',
	'client/jobs/miner.lua',
	'client/jobs/Fisher_cl.lua',
	'client/garbage/*.lua',
}
