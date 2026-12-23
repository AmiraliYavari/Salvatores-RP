fx_version 'adamant'
game 'gta5'

lua54 'yes'


client_scripts {
    "@gangs/Config.lua",
    'config.lua',
	'client/main.lua',
}

server_scripts {
    "@gangs/Config.lua",
    'config.lua',
    'server/server_hook.lua',
	'server/main.lua',

}

ui_page 'html/ui.html'

files {
	'html/ui.html',
    'html/app.css',
    'html/*.js',
    'html/*.png',
    'html/*.otf',
    'html/images/*.png'
}