configchopshop = {}

configchopshop.ShowBlip = true
configchopshop.BlipName = "Chop Shop"
configchopshop.startCoolDownPlayerJoinig = false
configchopshop.Coords = vec4(2352.360107, 3132.749268, 47.858105, 81.234116)
configchopshop.clientCooldown = 900000 -- 15 minutes (900000)

configchopshop.VehicleBlacklist = {
    ['bmx'] = true,
    ['cruiser'] = true,
    ['fixter'] = true,
    ['scorcher'] = true,
    ['tribike'] = true,
    ['tribike2'] = true,
    ['tribike3'] = true,
}

aracParcaNokta = {
	{ -- front left door
		["marker-label"] = "Front Left Door",
		["kod-isim"] = "on_sol_kapi",
		["time"] = 20000,
		["progressbar-label"] = "",
		["parca-native-no"] = 0,
		["kordinat"] = {
			["x"] = 2352.28,
			["y"] = 3131.41,
			["z"] = 48.20,
			["h"] = 81.74,
		},
		["animasyon"] = {
			["seneryo"] = "true",
			["seneryo-anim"] = "WORLD_HUMAN_WELDING"
		},
		["prop"] = "prop_car_door_01",
		["entity-attach"] = {
			["bone"] = 57005,
			["xPos"] = 0.4,
			["yPos"] = 0,
			["zPos"] = 0,
			["xRot"] = 0,
			["yRot"] = 270.0,
			["zRot"] = 60.0,
		},
		["prop-anim"] = {
			["prop-dics"] = "anim@heists@narcotics@trash",
			["prop-name"] = "walk"
		}
	},
	{
		["marker-label"] = "Car Part Put In Box",
		["kod-isim"] = "on_sol_kapi_kutu",
		["time"] = 2500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@heists@load_box",
			["anim-name"] = "load_box_3"
		},
		["prop"] = "sil",
	},
	{ -- front right door
		["marker-label"] = "Front Right Door",
		["kod-isim"] = "on_sag_kapi",
		["time"] = 20000,
		["progressbar-label"] = "",
		["parca-native-no"] = 1,
		["kordinat"] = {
			["x"] = 2352.57,
			["y"] = 3134.06,
			["z"] = 48.20,
			["h"] = 99.50,
		},
		["animasyon"] = {
			["seneryo"] = true,
			["seneryo-anim"] = "WORLD_HUMAN_WELDING"
		},
		["prop"] = "prop_car_door_01",
		["entity-attach"] = {
			["bone"] = 57005,
			["xPos"] = 0.4,
			["yPos"] = 0,
			["zPos"] = 0,
			["xRot"] = 0,
			["yRot"] = 270.0,
			["zRot"] = 60.0,
		},
		["prop-anim"] = {
			["prop-dics"] = "anim@heists@narcotics@trash",
			["prop-name"] = "walk"
		}
	},
	{
		["marker-label"] = "Car Part Put In Box",
		["kod-isim"] = "on_sag_kapi_kutu",
		["time"] = 2500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@heists@load_box",
			["anim-name"] = "load_box_3"
		},
		["prop"] = "sil",
	},
	{ -- back left door
		["marker-label"] = "Back Left Door",
		["kod-isim"] = "arka_sol_kapi",
		["time"] = 20000,
		["progressbar-label"] = "",
		["parca-native-no"] = 2,
		["kordinat"] = {
			["x"] = 2353.23,
			["y"] = 3131.33,
			["z"] = 48.20,
			["h"] = 50.29,
		},
		["animasyon"] = {
			["seneryo"] = true,
			["seneryo-anim"] = "WORLD_HUMAN_WELDING"
		},
		["prop"] = "prop_car_door_01",
		["entity-attach"] = {
			["bone"] = 57005,
			["xPos"] = 0.4,
			["yPos"] = 0,
			["zPos"] = 0,
			["xRot"] = 0,
			["yRot"] = 270.0,
			["zRot"] = 60.0,
		},
		["prop-anim"] = {
			["prop-dics"] = "anim@heists@narcotics@trash",
			["prop-name"] = "walk"
		}
	},
	{
		["marker-label"] = "Car Part Put In Box",
		["kod-isim"] = "arka_sol_kapi_kutu",
		["time"] = 2500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@heists@load_box",
			["anim-name"] = "load_box_3"
		},
		["prop"] = "sil",
	},
	{ -- back right door
		["marker-label"] = "Back Right Door",
		["kod-isim"] = "arka_sag_kapi",
		["time"] = 20000,
		["progressbar-label"] = "",
		["parca-native-no"] = 3,
		["kordinat"] = {
			["x"] = 2353.60,
			["y"] = 3133.81,
			["z"] = 48.20,
			["h"] = 123.53,
		},
		["animasyon"] = {
			["seneryo"] = true,
			["seneryo-anim"] = "WORLD_HUMAN_WELDING",
		},
		["prop"] = "prop_car_door_01",
		["entity-attach"] = {
			["bone"] = 57005,
			["xPos"] = 0.4,
			["yPos"] = 0,
			["zPos"] = 0,
			["xRot"] = 0,
			["yRot"] = 270.0,
			["zRot"] = 60.0,
		},
		["prop-anim"] = {
			["prop-dics"] = "anim@heists@narcotics@trash",
			["prop-name"] = "walk"
		}
	},
	{
		["marker-label"] = "Car Part Put In Box",
		["kod-isim"] = "arka_sag_kapi_kutu",
		["time"] = 2500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@heists@load_box",
			["anim-name"] = "load_box_3"
		},
		["prop"] = "sil",
	},
	{ -- trunk
		["marker-label"] = "Trunk",
		["kod-isim"] = "bagaj",
		["time"] = 20000,
		["progressbar-label"] = "",
		["parca-native-no"] = 5,
		["kordinat"] = {
			["x"] = 2354.92,
			["y"] = 3132.28,
			["z"] = 48.20,
			["h"] = 82.67,
		},
		["animasyon"] = {
			["seneryo"] = true,
			["seneryo-anim"] = "PROP_HUMAN_BUM_BIN"
		},
		["prop"] = "prop_cs_cardbox_01",
		["entity-attach"] = {
			["bone"] = 28422,
			["xPos"] = 0.0,
			["yPos"] = -0.03,
			["zPos"] = 0.0,
			["xRot"] = 5.0,
			["yRot"] = 0.0,
			["zRot"] = 0.0,
		},
		["prop-anim"] = {
			["prop-dics"] = "anim@heists@box_carry@",
			["prop-name"] = "idle"
		}
	},
	{
		["marker-label"] = "Car Part Put In Box",
		["kod-isim"] = "bagaj_kutula",
		["time"] = 2500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@heists@load_box",
			["anim-name"] = "load_box_3"
		},
		["prop"] = "sil",
	},
	{ -- hood
		["marker-label"] = "Hood",
		["kod-isim"] = "on_kaput",
		["time"] = 20000,
		["progressbar-label"] = "",
		["parca-native-no"] = 4,
		["kordinat"] = {
			["x"] = 2349.64,
			["y"] = 3133.17,
			["z"] = 48.20,
			["h"] = 264.55,
		},
		["animasyon"] = {
			["seneryo"] = true,
			["seneryo-anim"] = "PROP_HUMAN_BUM_BIN"
		},
		["prop"] = "prop_cs_cardbox_01",
		["entity-attach"] = {
			["bone"] = 28422,
			["xPos"] = 0.0,
			["yPos"] = -0.03,
			["zPos"] = 0.0,
			["xRot"] = 5.0,
			["yRot"] = 0.0,
			["zRot"] = 0.0,
		},
		["prop-anim"] = {
			["prop-dics"] = "anim@heists@box_carry@",
			["prop-name"] = "idle"
		}
	},
	{
		["marker-label"] = "Car Part Put In Box",
		["kod-isim"] = "on_kaput_kutula",
		["time"] = 2500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@heists@load_box",
			["anim-name"] = "load_box_3"
		},
		["prop"] = "sil",
	},
	{ -- radio
		["marker-label"] = "Radio",
		["kod-isim"] = "radyo",
		["time"] = 20000,
		["progressbar-label"] = "",
		["parca-native-no"] = nil,
		["kordinat"] = {
			["x"] = 2352.29,
			["y"] = 3131.45,
			["z"] = 48.20,
			["h"] = 352.45,
		},
		["animasyon"] = {
			["seneryo"] = true,
			["seneryo-anim"] = "PROP_HUMAN_BUM_BIN"
		},
		["prop"] = "prop_cs_cardbox_01",
		["entity-attach"] = {
			["bone"] = 28422,
			["xPos"] = 0.0,
			["yPos"] = -0.03,
			["zPos"] = 0.0,
			["xRot"] = 5.0,
			["yRot"] = 0.0,
			["zRot"] = 0.0,
		},
		["prop-anim"] = {
			["prop-dics"] = "anim@heists@box_carry@",
			["prop-name"] = "idle"
		}
	},
	{
		["marker-label"] = "Car Part Put In Box",
		["kod-isim"] = "radyo_kutula",
		["time"] = 2500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@heists@load_box",
			["anim-name"] = "load_box_3"
		},
		["prop"] = "sil",
	},
	{ -- collect parts
		["marker-label"] = "Collect Car Parts",
		["kod-isim"] = "parcaları_al",
		["time"] = 12500,
		["progressbar-label"] = "",
		["kordinat"] = {
			["x"] = 2345.12,
			["y"] = 3129.69,
			["z"] = 48.20,
			["h"] = 162.02,
		},
		["animasyon"] = {
			["seneryo"] = false,
			["anim-disc"] = "anim@mp_fireworks",
			["anim-name"] = "place_firework_3_box"
		},
		["prop"] = "son",
	}
}
