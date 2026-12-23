fx_version 'cerulean'
game 'gta5'

server_scripts {
  '@mysql-async/lib/MySQL.lua',
  '@essentialmode/locale.lua',
  'config.lua',
  'locales/en.lua',
  'server/main.lua',
}

client_scripts {
  '@essentialmode/locale.lua',
  'config.lua',
  'locales/en.lua',
  'client/main.lua',
}