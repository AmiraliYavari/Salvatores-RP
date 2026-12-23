fx_version 'cerulean'
game 'gta5'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/all.min.css',
    'html/app.js',

    'html/img/*.png',
    'html/img/*.jpg',
    'html/img/*.svg',

    'webfonts/*.woff2',
    'webfonts/*.ttf'
}

client_scripts {
    'config.lua',
    'client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'config.lua',
    'server.lua'
}