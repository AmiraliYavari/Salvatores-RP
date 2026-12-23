fx_version "cerulean"
description "codem store"
author "canrow#8946"
version "1.4.0"
game "gta5"
lua54 'yes'

ui_page "resources/build/index.html"


shared_script "Settings.lua"

client_script "client.lua"

server_script "@oxmysql/lib/MySQL.lua"
server_script "server.lua"

files {
    "resources/build/index.html",
    "resources/build/**/*"
}

escrow_ignore { 
    "Settings.lua",
    "client.lua",
    "server.lua",
}
