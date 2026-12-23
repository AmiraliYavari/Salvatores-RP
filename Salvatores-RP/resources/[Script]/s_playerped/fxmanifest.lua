fx_version 'cerulean'
game 'gta5'

author 'PlayerPed'
description 'A player ped script'

shared_scripts {
    '@ox_lib/init.lua',
    'config/peds.lua'
}

client_script 'client/main.lua'

server_scripts {
    '@oxmysql/lib/MySQL.lua', 
    'server/main.lua'
}

files {
    'locales/en.json'
}

lua54 'yes'

dependency 'ox_lib'