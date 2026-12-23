lua54 'yes'
fx_version 'bodacious'
game 'gta5'

server_scripts {
	'config.lu*',
	'server/main.lu*'
}

client_script {
	'client/main.lu*',
	'config.lu*',
}

ui_page('html/index.html')

files {
	'html/index.html',
	'html/js/app.js',
	'html/css/style.css'
}
