fx_version 'cerulean'
game 'gta5'


client_scripts {
  'client/*.lu*',
}

server_scripts {
  '@mysql-async/lib/MySQL.lua',
  'server/*.lu*'
}

shared_script '@ox_lib/init.lua'
