fx_version 'cerulean'
game 'gta5'

name 'elite-vehicle-repair'
description 'Repair vehicles using qb-target eye + repairkit'
author 'Arena.ai Agent Mode'
version '1.0.0'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'qb-core',
    'qb-target'
}
