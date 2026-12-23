Config        = {}
Config.Locale = 'en'

Config.Marker = {
	r = 250,
	g = 0,
	b = 0,
	a = 100, -- red color
	x = 1.0,
	y = 1.0,
	z = 1.5, -- tiny, cylinder formed circle
	DrawDistance = 5.0,
	Type = 1 -- default circle type, low draw distance due to indoors area
}

-- shop = circuit_trace

Shop          = {
	["shop1"] = {
		name             = "Shop 1/20 Robbery",
		position         = vec(27.901524, -1339.729614, 29.497023),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop2"] = {
		name             = "Shop 2/20 Robbery",
		position         = vec(-43.207966, -1748.646851, 29.421015),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop3"] = {
		name             = "Shop 3/20 Robbery",
		position         = vec(-1220.296509, -915.863892, 11.326184),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop4"] = {
		name             = "Shop 4/20 Robbery",
		position         = vec(-1479.054443, -374.998627, 39.163280),
		type             = 'shop',
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop5"] = {
		name             = "Shop 5/20 Robbery",
		position         = vec(-709.172241, -904.222412, 19.215590),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop6"] = {
		name             = "Shop 6/20 Robbery",
		position         = vec(1126.665283, -980.659180, 45.415665),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop7"] = {
		name             = "Shop 7/20 Robbery",
		position         = vec(378.023285, 332.900452, 103.566376),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop8"] = {
		name             = "Shop 8/20 Robbery",
		position         = vec(1160.075684, -314.131226, 69.205063),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop9"] = {
		name             = "Shop 9/20 Robbery",
		position         = vec(2549.798340, 384.891235, 108.622940),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop10"] = {
		name             = "Shop 10/20 Robbery",
		position         = vec(-3047.359619, 585.720032, 7.908929),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop11"] = {
		name             = "Shop 11/20 Robbery",
		position         = vec(-3249.619873, 1004.295532, 12.830707),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop12"] = {
		name             = "Shop 12/20 Robbery",
		position         = vec(-2959.407959, 387.569031, 14.043154),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop13"] = {
		name             = "Shop 13/20 Robbery",
		position         = vec(-1828.747314, 799.169434, 138.179672),
		type             = 'shop',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop14"] = {
		name             = "Shop 14/20 Robbery",
		position         = vec(546.320190, 2663.402344, 42.156490),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop15"] = {
		name             = "Shop 15/20 Robbery",
		position         = vec(1168.794312, 2717.995361, 37.157536),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop16"] = {
		name             = "Shop 16/20 Robbery",
		position         = vec(2673.172119, 3286.413818, 55.241169),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop17"] = {
		name             = "Shop 17/20 Robbery",
		position         = vec(1959.457642, 3748.523193, 32.343750),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop19"] = {
		name             = "Shop 19/20 Robbery",
		position         = vec(1707.468262, 4919.949707, 42.063679),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["shop20"] = {
		name             = "Shop 20/20 Robbery",
		position         = vec(1734.716064, 6420.524902, 35.037258),
		type             = 'shop2',
		reward           = {
			money = math.random(20000, 25000),
			xp = 35
		},
		cooldown         = 900, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 2, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["digitaldenshop_2"] = {
		name             = "DigitalDen 2 Robbery",
		position         = vec(-671.810486, -876.492737, 24.647755),
		type             = 'shop',
		reward           = {
			money = math.random(30000, 35000),
			xp = 35
		},
		cooldown         = 1200, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 3, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["digitaldenshop_3"] = {
		name             = "DigitalDen 3 Robbery",
		position         = vec(160.687271, 251.951126, 107.055069),
		type             = 'shop',
		reward           = {
			money = math.random(30000, 35000),
			xp = 35
		},
		cooldown         = 1200, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 3, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["digitaldenshop_5"] = {
		name             = "DigitalDen 5 Robbery",
		position         = vec(234.425552, -1479.047485, 29.292522),
		type             = 'shop',
		reward           = {
			money = math.random(30000, 35000),
			xp = 35
		},
		cooldown         = 1200, -- seconds
		secondsRemaining = 180, -- seconds
		MaxDistance      = 30,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 3, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('circuit_trace', {
				timer = 17000
			})
			cb(challenge)
		end,
	},
	["Bime"] = {
		name             = "Bime Robbery",
		position         = vec(-1055.052002, -231.291229, 44.021027),
		type             = 'big',
		reward           = {
			money = math.random(80000, 90000),
			xp = 75
		},
		cooldown         = 2700, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 6, jobs = { 'mt' } },
			requiredItem = {
				blowtorch = 1,
				lockpick = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('code_drop', {
				bit_speed = 1.1,
				spawn_interval = 600,
				target_score = 10,
				max_misses = 3
			})
			cb(challenge)
		end,
		blip             = {
			enable = true,
			sprite = 106,
			color = 1,
			scale = 0.7,
			shortRange = true
		}
	},
	["Maze"] = {
		name             = "MazeBank Robbery",
		position         = vec(-1308.494385, -812.904663, 17.148270),
		type             = 'big',
		reward           = {
			money = math.random(100000, 110000),
			xp = 110
		},
		cooldown         = 2700, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 8, jobs = { 'police' } },
			requiredItem = {
				blowtorch = 1,
				lockpick = 2
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('code_drop', {
				bit_speed = 1.0,
				spawn_interval = 600,
				target_score = 10,
				max_misses = 3
			})
			cb(challenge)
		end,
		blip             = {
			enable = true,
			sprite = 78,
			color = 1,
			scale = 0.7,
			shortRange = true
		}
	},
	["jewelry"] = {
		name             = "Jewelry Robbery",
		position         = vec(-630.937622, -229.260101, 38.057037),
		type             = 'big',
		reward           = {
			money = math.random(55000, 70000),
			xp = 70
		},
		cooldown         = 1200, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 4, jobs = { 'police' } },
			requiredItem = {
				blowtorch = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pattern_lock', {
				timer = 8000
			})
			cb(challenge)
		end,
		blip             = {
			enable = true,
			sprite = 617,
			color = 1,
			scale = 0.7,
			shortRange = true
		}
	},
	["jewelry2"] = {
		name             = "Jewelry Shams Robbery",
		position         = vec(2728.643799, 3475.973633, 55.691357),
		type             = 'smallbank2',
		reward           = {
			money = math.random(75000, 80000),
			xp = 75
		},
		cooldown         = 1200, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 5, jobs = { 'sheriff' } },
			requiredItem = {
				blowtorch = 2
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pattern_lock', {
				timer = 8000
			})
			cb(challenge)
		end,
		blip             = {
			enable = true,
			sprite = 617,
			color = 1,
			scale = 0.7,
			shortRange = true
		}
	},
	["fleecabank2"] = {
		name             = "Fleeca Bank 2 Robbery",
		position         = vec(312.758057, -288.635376, 54.143074),
		type             = 'smallbank',
		reward           = {
			money = math.random(55000, 65000),
			xp = 60
		},
		cooldown         = 1500, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 4, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 2
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pulse_sync', {
				rounds = 3,
				zone_width = 5,
				pulse_duration = 1500,
				delay_between = 1000
			})
			cb(challenge)
		end,
	},
	["fleecabank3"] = {
		name             = "Fleeca Bank 3 Robbery",
		position         = vec(-352.098236, -59.366989, 49.014858),
		type             = 'smallbank',
		reward           = {
			money = math.random(55000, 65000),
			xp = 60
		},
		cooldown         = 1500, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 4, jobs = { 'police' } },
			requiredItem = {
				lockpick = 2
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pulse_sync', {
				rounds = 3,
				zone_width = 5,
				pulse_duration = 1500,
				delay_between = 1000
			})
			cb(challenge)
		end,
	},
	["fleecabank4"] = {
		name             = "Fleeca Bank 4 Robbery",
		position         = vec(-1206.723267, -338.260742, 37.759312),
		type             = 'smallbank',
		reward           = {
			money = math.random(55000, 65000),
			xp = 60
		},
		cooldown         = 1500, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 4, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 2
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pulse_sync', {
				rounds = 3,
				zone_width = 5,
				pulse_duration = 1500,
				delay_between = 1000
			})
			cb(challenge)
		end,
	},
	["fleecabank5"] = {
		name             = "Fleeca Bank 5 Robbery",
		position         = vec(1173.026367, 2715.938965, 38.066311),
		type             = 'smallbank2',
		reward           = {
			money = math.random(55000, 65000),
			xp = 60
		},
		cooldown         = 1500, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 4, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 2
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pulse_sync', {
				rounds = 3,
				zone_width = 5,
				pulse_duration = 1500,
				delay_between = 1000
			})
			cb(challenge)
		end,
	},
	["fleecabank6"] = {
		name             = "Fleeca Bank 6 Robbery",
		position         = vec(-2953.127686, 484.546387, 15.675386),
		type             = 'smallbank2',
		reward           = {
			money = math.random(55000, 65000),
			xp = 60
		},
		cooldown         = 1500, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 4, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 2
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pulse_sync', {
				rounds = 3,
				zone_width = 5,
				pulse_duration = 1500,
				delay_between = 1000
			})
			cb(challenge)
		end,
	},
	["blainecountybank"] = {
		name             = "Blaine County Bank Robbery",
		position         = vec(-103.667282, 6477.752930, 31.626726),
		type             = 'smallbank2',
		reward           = {
			money = math.random(100000, 120000),
			xp = 150
		},
		cooldown         = 2700, -- seconds
		secondsRemaining = 400, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 6, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 3,
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('pulse_sync', {
				rounds = 2,
				zone_width = 3,
				pulse_duration = 1200,
				delay_between = 1000
			})
			cb(challenge)
		end,
	},
	["flatjewelry"] = {
		name             = "Flat Jewelry Robbery",
		position         = vec(855.824585, -2045.757812, 29.882944),
		type             = 'big',
		reward           = {
			money = math.random(90000, 120000),
			xp = 140
		},
		cooldown         = 3400, -- seconds
		secondsRemaining = 450, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 8, jobs = { 'police' } },
			requiredItem = {
				lockpick = 1,
				blowtorch = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('frequency_jam', {
				dials = 3,
				timer = 40000,
				precision = 3
			})
			cb(challenge)
		end,
		blip             = {
			enable = true,
			sprite = 617,
			color = 1,
			scale = 0.7,
			shortRange = true
		}
	},
	["pacificbank"] = {
		name             = "Pacific Bank Robbery",
		position         = vec(254.101410, 225.573334, 101.875725),
		type             = 'big',
		reward           = {
			money = math.random(190000, 220000),
			xp = 220
		},
		cooldown         = 3600, -- seconds
		secondsRemaining = 500, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 9, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 2,
				blowtorch = 1
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('frequency_jam', {
				dials = 3,
				timer = 30000,
				precision = 3
			})
			cb(challenge)
		end,
	},
	["mythic"] = {
		name             = "Mythic Robbery",
		position         = vec(2433.845703, 4968.738770, 42.347607),
		reward           = {
			item = {
				caffeine = 10,
				weapon_smg = 1,
				weapon_pistol = 1,
			},
			xp = 200
		},
		cooldown         = 3600, -- seconds
		secondsRemaining = 500, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 9, jobs = { 'sheriff' } },
			requiredItem = {
				lockpick = 1,
				phone = 1,
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('frequency_jam', {
				dials = 3,
				timer = 40000,
				precision = 3
			})
			cb(challenge)
		end,
		blip             = {
			enable = true,
			sprite = 78,
			color = 1,
			scale = 0.7,
			shortRange = true
		}
	},
	["shipment"] = {
		name             = "ShipMent Robbery",
		position         = vec(566.481323, -3124.852783, 18.76861),
		reward           = {
			money = math.random(270000, 300000),
			xp = 280
		},
		cooldown         = 3600, -- seconds
		secondsRemaining = 600, -- seconds
		MaxDistance      = 50,
		alertJobs        = { 'police', 'sheriff', 'fbi', 'justice', 'mt' },
		startCheck       = {
			militaryNeed = { count = 11, jobs = { 'mt' } },
			requiredItem = {
				lockpick = 1,
				phone = 1,
			}
		},
		hack             = function(cb)
			local challenge = false
			challenge = ESX.playMiniGame('frequency_jam', {
				dials = 2,
				timer = 20000,
				precision = 3
			})
			cb(challenge)
		end,
		blip             = {
			enable = true,
			sprite = 293,
			color = 1,
			scale = 0.7,
			shortRange = true
		}
	},



	-- Usage :

	-- ["Bime"] = {
	-- 	name             = "Bime Robbery",
	-- 	position         = vec3(-1053.147583, -232.889206, 44.021011),
	-- 	reward           = {
	-- 		item = {
	-- 			phone = 1,
	-- 			radio = 1,
	-- 		},
	-- 		money = math.random(100, 1000),
	-- 		xp = 50
	-- 	},
	-- 	cooldown         = 100, -- seconds
	-- 	secondsRemaining = 30, -- seconds
	-- 	MaxDistance      = 50,
	-- 	alertJobs        = { 'police', 'fbi', 'justice' },
	-- 	startCheck       = {
	-- 		militaryNeed = { count = 1, jobs = { 'police', 'fbi' } },
	-- 		requiredItem = {
	-- 			lockpick = 1
	-- 		}
	-- 	},
	-- 	hack             = function(cb)
	-- 		local challenge = false
	-- 		challenge = ESX.playMiniGame('key_drop', {
	-- 			score_limit = 3,
	-- 			miss_limit = 2,
	-- 			fall_delay = 2050,
	-- 			new_letter_delay = 2000
	-- 		})
	-- 		cb(challenge)
	-- 	end,
	-- 	blip             = {
	-- 		enable = true,
	-- 		sprite = 106,
	-- 		color = 1,
	-- 		scale = 0.7,
	-- 		shortRange = true
	-- 	}
	-- },
}
