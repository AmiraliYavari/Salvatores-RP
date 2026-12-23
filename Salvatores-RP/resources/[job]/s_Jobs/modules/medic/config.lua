Shared.ambulance        = {
	label = 'EMS'
}

Shared.ambulance.config = {
	newLifeTimer     = 15 * 60 * 1000,
	respawnTimer     = 5 * 60 * 1000,
	extraTimeAdd     = 900000,
	customPlate      = true,
	platePrefix      = 'EMS',

	objects          = {
		{ label = 'Takht',       model = 'gr_prop_gr_campbed_01', grade = 13, freeze = true },
		{ label = 'Tablo 1',     model = 'prop_barrier_work04a',  grade = 13, freeze = true },
		{ label = 'Tablo 2',     model = 'prop_barrier_work06b',  grade = 13, freeze = true },
		{ label = 'Kale ghandi', model = 'prop_byard_net02',      grade = 13, freeze = true },
	},

	RespawnPoint     = {
		vec(-1040.32, -429.68, 33.27, 206.12), -- st 1
		vec(1733.72, 3644.91, 35.04, 31.31),   -- Administrative
		vec(-240.94, 6339.08, 32.42, 136.01),  -- st 3
	},

	anim             = {
		injure = {
			dict = 'missfbi5ig_0',
			name = 'lyinginpain_loop_steve',
		},
		revive = {
			sender = {
				dict1 = 'mini@cpr@char_a@cpr_def',
				dict2 = 'mini@cpr@char_a@cpr_str',
				anim1 = 'cpr_intro',
				anim2 = 'cpr_pumpchest',
				anim3 = 'cpr_success',
			},
			reciver = {
				dict1 = 'mini@cpr@char_b@cpr_def',
				dict2 = 'mini@cpr@char_b@cpr_str',
				anim1 = 'cpr_intro',
				anim2 = 'cpr_pumpchest',
				anim3 = 'cpr_success',
			}
		}
	},

	AfterDeathClothe = {
		skin_male = json.decode('{"pants_1":14,"helmet_2":0,"shoes_2":0,"tshirt_1":15,"torso_2":0,"torso_1":37,"shoes_1":6,"arms":99,"tshirt_2":0,"pants_2":1,"helmet_1":-1}'),
		skin_female = json.decode('{"pants_1":15,"helmet_2":0,"shoes_2":0,"tshirt_1":15,"torso_2":0,"torso_1":204,"shoes_1":16,"arms":8,"tshirt_2":0,"pants_2":0,"helmet_1":-1}')
	},
}

Shared.ambulance.Locale = 'medic'
Shared.ambulance.menu   = {
	{
		label = function()
			local tedad = ESX.AwaitServerCallback('request_medicjob:list')
			return 'Emergency List(' .. (tedad or 0) .. ')'
		end,
		cb = function()
			TriggerEvent('request_medicjob:openreqs')
		end
	},
	{ label = 'EMS Menu',     cb = openMedicEMS },
	{ label = 'Spawn Object', cb = openSpawnObject },
}

Shared.ambulance.zones = {
	bossAction = {
		vec(-1030.29, -446.31, 48.26), -- medic 1
		vec(1775.63, 3657.46, 40.40),  -- Administrative
		vec(-266.78, 6323.55, 32.43),  -- Palato
	},

	locker = {
		vec(-1021.42, -419.45, 39.62), -- medic 1
		vec(1776.74, 3646.91, 35.64),  -- Administrative
		vec(-259.91, 6330.15, 32.43),  -- palato
	},

	cloakroom = {
		vec(-1017.2, -427.34, 39.62), -- medic 1
		vec(1779.01, 3649.66, 35.64), -- Administrative
		vec(-256.31, 6327.03, 32.43), -- palato
	},

	vehicles = {
		{ -- medic 1
			spawner = vec(-1023.86, -418.5, 33.27),
			spawnPoint = vec(-1028.92, -430.46, 32.92, 27.54),
		},
		{ -- Administrative
			spawner = vec(1737.24, 3619.75, 35.13),
			spawnPoint = vec(1750.50, 3620.26, 34.94, 211.07),
		},
		{ -- palato
			spawner = vec(-244.91, 6332.73, 32.49),
			spawnPoint = vec(-241.52, 6335.76, 32.19, 225),
		},
	},

	vehicleDeleter = {
		vec(-1032.17, -409.4, 33.27),  --  medic 1
		vec(-1009.27, -416.05, 65.06), -- heli medic 1
		vec(-1029.09, -426.05, 65.06), -- heli medic 1/2
		vec(1757.48, 3624.18, 34.88),  -- Administrative
		vec(1747.59, 3642.61, 41.91),  -- heli Administrative
		vec(-241.52, 6335.76, 32.19),  -- palato
		vec(-244.82, 6322.07, 39.43),  -- palato heli
	},

	helicopters = {
		{ -- medic1
			spawner = vec(-1028.72, -441.68, 63.21),
			spawnPoint = vec(-1029.09, -426.05, 65.06, 28.37),
		},
		{ -- Administrative
			spawner = vec(1736.37, 3641.23, 40.07),
			spawnPoint = vec(1747.59, 3642.61, 41.91, 300.54),
		},
		{ -- palato
			spawner = vec(-248.68, 6313.88, 39.54),
			spawnPoint = vec(-244.82, 6322.07, 39.43, 134),
		},
	}
}

Shared.ambulance.healLocation = {
	{ coords = vec3(-1866.36, -327.16, 49.25), radius = 50 }, -- ST 1
	{ coords = vec3(1768.90, 3664.66, 35.64),  radius = 15 }, -- Administrative
	{ coords = vec3(-251.3, 6324.91, 32.87),   radius = 20 }, -- ST 3 Palato
}

Shared.ambulance.Surgery = {
	coords = {
		vec(-995.74, -426.82, 43.94)
	},
}

Shared.ambulance.Asghar = {
	Price = 150,
	ReviveTime = 15, -- seconds until you are revived
	Hospitals = {
		{            -- MD 1
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1036.22, -421.07, 39.62), heading = 297.11 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- Administrative
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(1765.83, 3664.27, 35.64), heading = 212.11 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- MD 3
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-255.857010, 6320.045898, 32.427299), heading = 225.52 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- SH 1
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(1837.13, 3677.12, 34.33), heading = 300.83 },
			},
			Access = {
				['sheriff'] = true,
			}
		},
		-- { -- PD 1
		-- 	Bed = { occupied = false },
		-- 	Peds = {
		-- 		pedHash = -730659924,
		-- 		reception = { coords = vec3(436.27, -973.56, 26.67), heading = 183.48 },
		-- 	},
		-- 	Access = {
		-- 		['police'] = true,
		-- 	}
		-- },
		{ -- PD 2
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec3(-1074.32, -822.21, 19.33), heading = 130.16 },
			},
			Access = {
				['police'] = true,
			}
		},
		{ -- MT 1
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(604.68, 11.56, 87.80), heading = 253.41 },
			},
			Access = {
				['mt'] = true,
			}
		},
		{ -- ARMY 1
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-2354.079346, 3264.339844, 32.810757), heading = 240.649780 },
			},
			Access = {
				['army'] = true,
			}
		},
		{ -- JOD 1
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-580.818665, -200.605942, 42.700935), heading = 212.992050 },
			},
			Access = {
				['justice'] = true,
			}
		},
		{ -- FBI 2
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(2507.007568, -354.893738, 101.893311), heading = 48.848808 },
			},
			Access = {
				['fbi'] = true,
			}
		},
		----------- GANG -----------
		{ -- CARTEL
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(1394.57, 1146.66, 114.41), heading = 88.84 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- BALLAS
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-682.18, -1446.61, 5.00), heading = 93.95 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- inferno
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(1244.84, -884.40, 75.11), heading = 169.55 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- MAFIA
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1538.63, 110.49, 56.78), heading = 94.86 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- ESIPALANG
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1801.77, 437.14, 128.71), heading = 3.96 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- LIQUIDE
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1108.14, -1637.56, 4.62), heading = 35.79 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- MANDEM
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1542.99, -248.92, 48.28), heading = 131.79 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- PGFM
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-114.11, 989.19, 235.75), heading = 106.67 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- mcsquad
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-856.37, -30.49, 40.56), heading = 33.63 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- oxy
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(578.16, 752.8, 203.17), heading = 334.61 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- assasins
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1576.29, -26.29, 56.89), heading = 273.55 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- msa
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-665.23, 880.06, 229.34), heading = 129.34 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- islandering
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1506.1, 854.71, 181.59), heading = 18.03 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- Avatar
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-3196.25, 797.83, 8.94), heading = 304.97 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- otf
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(24.75, 538.42, 176.02), heading = 216.07 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- violence
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1424.79, 431.6, 111.56), heading = 204.19 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- sanchez
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-77.33, 369.39, 112.46), heading = 63.56 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- krakenfamily
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(-1107.93, 343.42, 68.48), heading = 358.56 },
			},
			Access = {
				['all'] = true,
			}
		},
		{ -- hidden
			Bed = { occupied = false },
			Peds = {
				pedHash = -730659924,
				reception = { coords = vec(1002.67, -2530.64, 28.45), heading = 6.32 },
			},
			Access = {
				['all'] = true,
			}
		},
	}
}