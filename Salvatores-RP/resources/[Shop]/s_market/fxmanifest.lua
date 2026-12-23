fx_version 'bodacious'
game 'gta5'

author 'Haj Mmd'
version '2.0.0'
description 'New Shop System With'

client_scripts {
    'client/main.lua',
    'client/shop.lua',
}

server_scripts {
    '@mysql-async/lib/MySQL.lua',
    'server/main.lua'
}

shared_script 'config.lua'

ui_page {
    'html/ui.html',
}

files {
    'html/style/*.css',
    'html/script/*.js',
    'html/*.html',
    'html/images/*.png',
    'html/images/*.svg',
    'html/fonts/*.otf',

}
