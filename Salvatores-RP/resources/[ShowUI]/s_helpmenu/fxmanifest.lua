fx_version 'cerulean'
game 'gta5'

ui_page 'ui/index.html'

files {
    'ui/**',
}

client_scripts {
    'client.lua',
}

server_scripts {
    '@mysql-async/lib/MySQL.lua',
    'config.lua',
    'server.lua'
}
