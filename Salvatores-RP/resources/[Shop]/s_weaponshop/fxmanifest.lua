fx_version 'adamant'
game 'gta5'
lua54 'yes'
Author 'ThaC'
description "CodeM mWeaponShop"

shared_script{
	'@essentialmode/locale.lua',
	'locales/en.lua',
	'shared/config.lua',
}

client_scripts {
    'shared/config.lua',
    'client/*.lua',
}

server_scripts {
	'@mysql-async/lib/MySQL.lua',
    'shared/config.lua',
    'server/*.lua', 
} 

ui_page {
    'html/index.html',
}
files {
    'html/*.*',
	'html/fonts/*.ttf',
    'html/fonts/*.otf',
    'html/images/*.png',
}
