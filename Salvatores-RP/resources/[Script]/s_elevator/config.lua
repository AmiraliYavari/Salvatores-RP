Config = {}

Config.Setting = {
	key = 38, -- E

	texts = {
		open = '[E] - Elevator'
	},

	interact_dist = 1.5,

	elevators = {
		['medicst1_1'] = {
			{
				number = 0,   -- floor
				name = false, -- or false
				code = nil,   -- restrict floor by password
				pos = vec(-1027.41, -423.01, 33.27),
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(-1027.42, -423.16, 39.62),
			},
			{
				number = 2,
				name = false,
				code = nil,
				pos = vec(-1027.44, -423.04, 43.94),
			},
			{
				number = 3,
				name = false,
				code = nil,
				pos = vec(-1027.41, -422.99, 48.26),
			},
			{
				number = 4,
				name = false,
				code = nil,
				pos = vec(-1031.34, -443.94, 63.21),
			},
		},
		['fbist1_1'] = {
			{
				number = 0,
				name = false,
				code = nil,
				pos = vec(136.14, -761.60, 45.75),
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(136.16, -761.90, 242.14),
			},
		},
		['fbist1_2'] = {
			{
				number = 0,
				name = false,
				code = nil,
				pos = vec(138.98, -762.77, 45.74),
				key = { ["fbi"] = 0, }
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(115.22, -741.34, 258.14),
				key = { ["fbi"] = 0, }
			},
			{
				number = 3,
				name = false,
				code = nil,
				pos = vec(141.11, -735.79, 262.84),
				key = { ["fbi"] = 0, }
			},
		},
		['fbist2_1'] = {
			{
				number = 0,
				name = false,
				code = nil,
				pos = vec(2504.25, -433.37, 99.10),
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(2504.25, -433.43, 106.90),
			},
		},
		['fbist2_2'] = {
			{
				number = 0,
				name = false,
				code = nil,
				pos = vec(2504.5, -342.09, 94.09),
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(2504.66, -341.91, 101.89),
			},
			{
				number = 2,
				name = false,
				code = nil,
				pos = vec(2504.56, -341.95, 105.69),
			},
			{
				number = 3,
				name = false,
				code = nil,
				pos = vec(2512.18, -336.02, 115.59),
			},
		},
		['army'] = {
			{
				number = 0,
				name = false,
				code = nil,
				pos = vec(-2360.83, 3249.35, 32.81),
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(-2360.92, 3249.25, 92.90),
			},
			{
				number = 2,
				name = false,
				code = nil,
				pos = vec(-2171.95, 3264.36, 32.81),
			},
			{
				number = 3,
				name = false,
				code = nil,
				pos = vec(-1869.92, 2954.87, 32.81),
			},
		},
		['mtst1_1'] = {
			{
				number = 0,
				name = false,
				code = nil,
				pos = vec(613.07, -10.87, 75.05),
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(613.03, -11.1, 83.64),
			},
			{
				number = 2,
				name = false,
				code = nil,
				pos = vec(612.88, -11.09, 87.8),
			},
			{
				number = 3,
				name = false,
				code = nil,
				pos = vec(602.45, -18.36, 101.34),
			},
		},
		['secretbear'] = {
			{
				number = 0,
				name = false,
				code = nil,
				pos = vec(-45.55, -1290.08, 29.22),
			},
			{
				number = 1,
				name = false,
				code = nil,
				pos = vec(-1569.28, -3017.6, -74.41),
			},
		},
	},
}