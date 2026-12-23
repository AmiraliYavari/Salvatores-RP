fx_version 'bodacious'
game 'gta5'
lua54 'yes'

server_scripts {
	'@async/async.lua',
	'@oxmysql/lib/MySQL.lua',

	'locale.lua',
	'locales/en.lua',

	'config.lua',
	'config.weapons.lua',

	'server/modules/util.lua',
	'server/common.lua',
	'server/modules/callback.lua',
	'server/functions.lua',
	'server/modules/paycheck.lua',
	'server/main.lua',
	'server/modules/db.lua',
	'server/classes/player.lua',
	'server/classes/groups.lua',
	'server/player/login.lua',
	'server/modules/commands.lua',

	'shared/modules/math.lua',
	'shared/modules/timeout.lua',
	'shared/modules/table.lua',
	'shared/functions.lua',
	'shared/config.lua',
}

client_scripts {
	'@ox_lib/init.lua',

	'locale.lua',
	'locales/en.lua',

	'config.lua',
	'config.weapons.lua',

	'client/common.lua',
	'client/modules/callback.lua',
	'client/entityiter.lua',
	'client/functions.lua',
	'client/kit.lua',
	'client/modules/wrappers.lua',
	'client/main.lua',
	'client/modules/suggestions.lua',
	'client/modules/death.lua',
	'client/modules/scaleform.lua',
	'client/modules/streaming.lua',
	'client/modules/keymanager.lua',

	'shared/modules/math.lua',
	'shared/modules/timeout.lua',
	'shared/modules/table.lua',
	'shared/functions.lua',
	'shared/config.lua',
}

ui_page {
	'html/ui.html'
}

files {
	'html/ui.html',
	'html/sound.mp3',
	'html/css/*.css',
	'html/js/*.js',
	'html/fonts/pdown.ttf',
	'html/fonts/bankgothic.ttf',
	'html/img/accounts/bank.png',
	'html/img/accounts/black_money.png',
	'html/img/notificationImages/*.jpg',
}

exports {
	'getUser',
	'getSharedObject'
}

server_exports {
	'getSharedObject',
	'addAdminCommand',
	'addCommand',
	'addGroupCommand',
	'canGroupTarget',
	'log',
	'debugMsg',
}