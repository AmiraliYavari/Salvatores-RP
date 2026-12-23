fx_version 'bodacious'
game 'gta5'
lua54 'yes'

server_scripts {
	'@async/async.lua',
	'@oxmysql/lib/MySQL.lua',
	'@essentialmode/locale.lua',
	'Mustache.lua',
	'config.lu*',
	'common/main.lu*',
	'server/*.lua',
	'modules/**/config.lu*',
	'modules/**/config_server.lu*',
	'modules/**/common/**/*.lua',
	'modules/**/server/**/*.lua',
}

client_scripts {
	'@ox_lib/init.lua',
	'@essentialmode/locale.lua',
	'Mustache.lua',
	'config.lu*',
	'common/main.lu*',
	'client/*.lua',
	'modules/**/config.lu*',
	'modules/**/client/**/config.lua',
	'modules/**/common/**/*.lua',
	'modules/**/client/**/*.lua',
}
