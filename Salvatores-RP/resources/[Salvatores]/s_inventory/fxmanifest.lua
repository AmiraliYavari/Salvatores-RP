fx_version 'cerulean'
game 'gta5'
version '2.3'

shared_scripts {
	'config/*.lua',
	'locales/*.lua',

}

client_scripts {
	'@ox_lib/init.lua',
	'locales/*.lua',
	'client/*.lua',
	'editable/editableclient.lua',
	'editable/utilityclient.lua',
	'editable/status.lua',
	'editable/weapon.lua',
	'editable/clientexport.lua',
	'editable/itemasclothingdisabled.lua',

}
server_scripts {
	'locales/*.lua',
	'@oxmysql/lib/MySQL.lua',
	'server/main.lua',
	'config/*.lua',
	'editable/utilityserver.lua',
	'editable/serverexport.lua',
	'server/weapon_server.lua',
	'migrate/*.lua',
	'editable/discordlog.lua',
	'editable/editableserver.lua',
	'editable/itemasclothingenabled.lua',

}

ui_page "html/index.html"
files {
	'config/*.js',
	'html/index.html',
	'html/js/*.*',
	'html/js/**/*.js',
	'html/css/**/*.css',
	'html/fonts/*.TTF',
	'html/fonts/*.*',
	'html/sound/*.*',
	'html/templateimages/**/*.svg',
	'html/templateimages/*.png',
	'html/itemimages/*.png',
	'html/itemimages/*.PNG',
}

escrow_ignore {
	'editable/*.lua',
	'config/*.lua',
	'locales/*.lua',
	'server/weapon_server.lua',
	'migrate/*.lua',
}


lua54 'yes'


exports {
	'SharedWeapons',
	'GetItemList',
	'HasItem',
	'getUserInventory',
	'GetClientPlayerInventory',
	'isOpen',
	'CloseInventory',
	'OpenInventory'
}


dependencies {
	'/server:4752',
	'/onesync',

}
