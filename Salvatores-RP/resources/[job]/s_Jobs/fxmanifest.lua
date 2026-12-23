fx_version 'cerulean'
game 'gta5'
use_experimental_fxv2_oal 'yes'
lua54 'yes'


shared_scripts {
	'common/shared.lua',
	'locales/*.lua',
}

client_scripts {
	'@ox_lib/init.lua',

	-- Main
	'common/client/cl_shared.lua',
	'common/client/cl_object.lua',
	'common/client/cl_main.lua',
	'common/client/raycast.lua',
	'common/client/cl_actions.lua',

	-- Taxi
	'modules/taxi/client/*.lua',
	'modules/taxi/config.lua',
	-- Medic
	'modules/medic/client/*.lua',
	'modules/medic/config.lua',
	-- Weazel
	'modules/weazel/client/*.lua',
	'modules/weazel/config.lua',
	-- Mechanic
	'modules/mechanic/client/*.lua',
	'modules/mechanic/config.lua',
	----- [[ LEGALS ]]
	'modules/legals/config.lua',
	-- Police
	'modules/legals/police/client/*.lua',
	'modules/legals/police/config.lua',
	-- Sheriff
	'modules/legals/sheriff/client/*.lua',
	'modules/legals/sheriff/config.lua',
	-- Army
	'modules/legals/army/client/*.lua',
	'modules/legals/army/config.lua',
	-- MT
	'modules/legals/mt/client/*.lua',
	'modules/legals/mt/config.lua',
	-- FBI
	'modules/legals/fbi/client/*.lua',
	'modules/legals/fbi/config.lua',
	-- Government
	'modules/legals/government/client/*.lua',
	'modules/legals/government/config.lua',
	-- Justice
	'modules/legals/justice/client/*.lua',
	'modules/legals/justice/config.lua',
	-- Car Dealer
	'modules/cardealer/client/*.lua',
	'modules/cardealer/config.lua',
	-- Tuners
	'modules/tuners/client/*.lua',
	'modules/tuners/config.lua',
	-- Cerberus
	'modules/cerberus/client/*.lua',
	'modules/cerberus/config.lua',

	----- [[ CLUB ]]
	-- OClub
	'modules/club/oclub/client/*.lua',
	'modules/club/oclub/config.lua',
	-- Cat Cafe
	'modules/club/catcafe/client/*.lua',
	'modules/club/catcafe/config.lua',
	-- Bahamas
	'modules/club/bahamas/client/*.lua',
	'modules/club/bahamas/config.lua',
	-- Bean Machine
	'modules/club/bmachine/client/*.lua',
	'modules/club/bmachine/config.lua',
	-- Tequilala
	'modules/club/tequilala/client/*.lua',
	'modules/club/tequilala/config.lua',
	-- Vanilla
	'modules/club/vanilla/client/*.lua',
	'modules/club/vanilla/config.lua',
	-- Casino
	'modules/club/casino/client/*.lua',
	'modules/club/casino/config.lua',
	-- Lost
	'modules/club/lost/client/*.lua',
	'modules/club/lost/config.lua',
	-- Hookah
	'modules/club/hookah/client/*.lua',
	'modules/club/hookah/config.lua',
}



server_scripts {
	'@oxmysql/lib/MySQL.lua',

	-- Main
	'common/server/sv_shared.lua',
	'common/server/sv_object.lua',
	'common/server/sv_main.lua',
	'common/server/sv_actions.lua',

	-- Taxi
	'modules/taxi/config.lua',
	'modules/taxi/server/*.lua',
	-- Medic
	'modules/medic/config.lua',
	'modules/medic/server/*.lua',
	-- Weazel
	'modules/weazel/config.lua',
	'modules/weazel/server/*.lua',
	-- Mechanic
	'modules/mechanic/config.lua',
	'modules/mechanic/server/*.lua',
	----- [[ LEGALS ]]
	'modules/legals/config.lua',
	-- Police
	'modules/legals/police/config.lua',
	'modules/legals/police/server/*.lua',
	-- Sheriff
	'modules/legals/sheriff/config.lua',
	'modules/legals/sheriff/server/*.lua',
	-- Army
	'modules/legals/army/config.lua',
	'modules/legals/army/server/*.lua',
	-- MT
	'modules/legals/mt/config.lua',
	'modules/legals/mt/server/*.lua',
	-- FBI
	'modules/legals/fbi/config.lua',
	'modules/legals/fbi/server/*.lua',
	-- Government
	'modules/legals/government/config.lua',
	'modules/legals/government/server/*.lua',
	-- Justice
	'modules/legals/justice/config.lua',
	'modules/legals/justice/server/*.lua',
	-- Car Dealer
	'modules/cardealer/config.lua',
	'modules/cardealer/server/*.lua',
	-- Tuners
	'modules/tuners/config.lua',
	'modules/tuners/server/*.lua',
	-- Cerberus
	'modules/cerberus/config.lua',
	'modules/cerberus/server/*.lua',

	----- [[ CLUB ]]
	-- OClub
	'modules/club/oclub/config.lua',
	'modules/club/oclub/server/*.lua',
	-- Cat Cafe
	'modules/club/catcafe/config.lua',
	'modules/club/catcafe/server/*.lua',
	-- Bahamas
	'modules/club/bahamas/config.lua',
	'modules/club/bahamas/server/*.lua',
	-- Bean Machine
	'modules/club/bmachine/config.lua',
	'modules/club/bmachine/server/*.lua',
	-- Tequilala
	'modules/club/tequilala/config.lua',
	'modules/club/tequilala/server/*.lua',
	-- Vanilla
	'modules/club/vanilla/config.lua',
	'modules/club/vanilla/server/*.lua',
	-- Casino
	'modules/club/casino/config.lua',
	'modules/club/casino/server/*.lua',
	-- Lost
	'modules/club/lost/config.lua',
	'modules/club/lost/server/*.lua',
	-- Hookah
	'modules/club/hookah/config.lua',
	'modules/club/hookah/server/*.lua',
}


ui_page 'ui/index.html'
files {
	'ui/**.**',
}

escrow_ignore {
	'modules/**/config.lua',
	'common/server/sv_shared.lua',
	'common/server/sv_main.lua',
	'modules/**/server/*.lua',
	'locales/*.lua',
}
