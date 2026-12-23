fx_version 'cerulean'
game 'gta5'
author 'For5M'
shared_scripts {
	'Config.lua'	
}
server_scripts {
	'@oxmysql/lib/MySQL.lua',
    'server/*.lua', 
}
client_scripts {
    'client/*.lua',
}
ui_page {
	'web/ui.html'
}
files {
	'web/css/style.css',
    'web/css/Audiowide.ttf',
    'web/ui.html',
    'web/js/*.js',
	'web/img/*.png',
    'web/img/marker/*.png',
    'web/img/object/*.png',
    'web/img/ped/*.png',
    'web/img/blip/*.png',
    'web/img/flag/*.png',
} 