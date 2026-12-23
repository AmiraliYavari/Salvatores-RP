Shared.weazel = {
	label = 'Weazel News'
}

Shared.weazel.config = {
	adsprice = 600,
	customPlate = true,
	platePrefix = 'WZ',

	objects = {
		{ label = "Light 1",                model = 'xm_prop_base_tripod_lampa', grade = 5, freeze = true },
		{ label = "Light 2",                model = 'prop_studio_light_02',      grade = 5, freeze = true },
		{ label = "Light stand",            model = 'xm_prop_base_tripod_lampb', grade = 5, freeze = true },
		{ label = "Board",                  model = 'prop_scrim_02',             grade = 5, freeze = true },
		{ label = "Camera Stand",           model = 'prop_tv_cam_02',            grade = 5, freeze = true },
		{ label = "TV Stand",               model = 'prop_tv_stand_01',          grade = 5, freeze = true },
		{ label = "Chair 1",                model = 'v_ilev_chair02_ped',        grade = 5, freeze = true },
		{ label = "Chair 2",                model = 'ex_mp_h_stn_chairstrip_01', grade = 5, freeze = true },
		{ label = "Chair 4",                model = 'vw_prop_vw_offchair_03',    grade = 5, freeze = true },
		{ label = "worklight",              model = 'prop_worklight_01a',        grade = 5, freeze = true },
		{ label = "lights 3",               model = 'prop_air_lights_04a',       grade = 5, freeze = true },
		{ label = "lights 4",               model = 'prop_air_lights_05a',       grade = 5, freeze = true },
		{ label = "news",                   model = 'ng_proc_paper_news_quik',   grade = 5, freeze = true },
		{ label = "sofacorn",               model = 'apa_mp_h_stn_sofacorn_05',  grade = 5, freeze = true },
		{ label = "v_ilev_fos_mic",         model = 'v_ilev_fos_mic',            grade = 5, freeze = true },
		{ label = "v_ilev_mm_screen",       model = 'v_ilev_mm_screen',          grade = 5, freeze = true },
		{ label = "ind_prop_dlc_flag_02",   model = 'ind_prop_dlc_flag_02',      grade = 5, freeze = true },
		{ label = "prop_parasol_02_c",      model = 'prop_parasol_02_c',         grade = 5, freeze = true },
		{ label = "prop_table_01",          model = 'prop_table_01',             grade = 5, freeze = true },
		{ label = "prop_yaught_chair_01",   model = 'prop_yaught_chair_01',      grade = 5, freeze = true },
		{ label = "prop_air_lights_02a",    model = 'prop_air_lights_02a',       grade = 5, freeze = true },
		{ label = "prop_air_conelight",     model = 'prop_air_conelight',        grade = 5, freeze = true },
		{ label = "prop_mp_barrier_02",     model = 'prop_mp_barrier_02',        grade = 5, freeze = true },
		{ label = "prop_premier_fence_02",  model = 'prop_premier_fence_02',     grade = 5, freeze = true },
		{ label = "prop_ld_greenscreen_01", model = 'prop_ld_greenscreen_01',    grade = 5, freeze = true },
		{ label = "prop_satdish_3_b",       model = 'prop_satdish_3_b',          grade = 5, freeze = true },
		{ label = "prop_walllight_ld_01",   model = 'prop_walllight_ld_01',      grade = 5, freeze = true },
	},
}

Shared.weazel.Locale = 'weazel'
Shared.weazel.lastRequestData = {}
Shared.weazel.menu = {
	{
		label = 'Camera',
		cb = function()
			ExecuteCommand("cam")
		end
	},
	{
		label = 'Mic 1',
		cb = function()
			ExecuteCommand("bmic")
		end
	},
	{
		label = 'Mic 2',
		cb = function()
			ExecuteCommand("mic")
		end
	},
	{
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 126, color2 = 126 })
		end
	},
	{ label = 'Spawn Object', cb = openSpawnObject },
}

Shared.weazel.zones = {
	bossAction = {
		vec(-574.696289, -938.838379, 28.817646), -- weazel st1
	},

	cloakroom = {
		vec(-558.921631, -878.213135, 25.237352), -- weazel st1
	},

	locker = {
		vec(-556.908142, -882.103638, 25.237352), -- weazel st1
	},

	vehicles = {
		{ -- weazel st1
			spawner    = vec(-560.842041, -887.093384, 25.196787),
			spawnPoint = vec(-549.543396, -898.879211, 24.173485, 183.396042),
		},
	},

	helicopters = {
		{ -- weazel st1
			spawner    = vec(-569.129578, -925.062317, 36.834614),
			spawnPoint = vec(-583.431946, -930.583801, 36.834614, 92.254395),
		},
	},

	vehicleDeleter = {
		vec(-549.543396, -898.879211, 24.173485), -- weazel 1
		vec(-583.431946, -930.583801, 36.83461), -- weazel 1 heli
	},
}
