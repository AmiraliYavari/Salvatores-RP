fx_version 'cerulean'
game 'gta5'
ui_page 'html/index.html'

client_scripts {
    'Client/*.lua',
}

server_scripts {
	'@oxmysql/lib/MySQL.lua',
    'Server/**/*.lua',
}

shared_scripts {
    "Config.lua"
}

files {
    'html/index.html',
    'html/css/*.css',
    'html/*.css',
    'html/js/*.js',
    'html/js/*.js.map',
}

lua54 'yes'

escrow_ignore {
    '*.lua',
    'Server/**/*.lua',
    'Client/*.lua',
}