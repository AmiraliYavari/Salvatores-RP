fx_version 'bodacious'
game 'gta5'

ui_page "html/index.html"

client_scripts {
    "client/main.lua",
	"config.lua",
}


server_scripts{
    "server/main.lua",
    "@mysql-async/lib/MySQL.lua",
    "config.lua",
}
files {
    'html/index.html',
    'html/css/main.css',
    'html/css/RadialMenu.css',
    'html/js/*.js',
}

export 'SetClipboard'