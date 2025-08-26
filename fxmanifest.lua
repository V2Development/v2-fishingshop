fx_version 'cerulean'
game 'rdr3'

rdr3_warning 'I acknowledge that this is a prerelease build of RedM, and I am aware my resources *will* become incompatible once RedM ships.'

author 'V2Development'
description 'MADE BY V2 DEVELOPMENT | RSG CORE FISHING SHOP'
version '1.3.0'

shared_script 'config.lua'

client_scripts {
    '@ox_lib/init.lua', -- ox_lib for context menus
    'client.lua'
}

server_script 'server.lua'

dependencies {
    'ox_lib',
    'ox_target'
}
