fx_version 'cerulean'
games { 'gta5' }
lua54 'yes'
version '1.1.74'
name 's_banking'

ui_page 'html/index.html'
shared_scripts {
	'@ox_lib/init.lua',
	'config.lua',
	'utils/*.lua',
	'locales/*.lua'
}
server_scripts {
	'@mysql-async/lib/MySQL.lua',
	'server/custom/**/**.lua',
	'server/modules/*.lua',
	'server/*.lua'
}
client_scripts {
	'client/custom/**/**.lua',
	'client/*.lua'
}
files {
	'html/index.html',
	'html/style.css',
	'html/*.js',
	'html/img/*.*'
}
escrow_ignore {
	'config.lua',
	'locales/*.lua',
	'client/custom/**/**.lua',
	'server/custom/**/**.lua',
	'server/custom/missions.lua',
}