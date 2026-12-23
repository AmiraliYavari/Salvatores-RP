fx_version 'cerulean'
game 'gta5'

ui_page 'ui/build/index.html'

files {
    'ui/build/*.*',
    'ui/build/**/*.*',
}

client_scripts {
    'config.lua',
    "client.lua"
}
server_scripts {
    'config.lua',
    'config_server.lua',
    "server.lua"
}
