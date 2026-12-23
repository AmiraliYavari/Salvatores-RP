fx_version 'cerulean'
game 'gta5'
lua54 'yes'
shared_scripts {
    '@ox_lib/init.lua',
    'locales/en.lua',
    'config/config.lua',
}
client_scripts {
    'client/*.lua'
}
server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'config/sv_config.lua',
    'config/sv_edit.lua',
    'server/*.lua'
}
ui_page 'web/build/index.html'
files {
    'web/build/index.html',
    'web/build/**/*'
}