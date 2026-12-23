Config = {}

Config.CanJail = {
    -- { coords = vec(472.32, -1000.23, 24.91),             distance = 5.0, radius = 25.0, unjail = vec(489.58, -1002.21, 27.83) },             -- pd 1
    { coords = vec(-1089.06, -824.73, 3.68),             distance = 5.0, radius = 35.0, unjail = vec(-1112.87, -848.55, 13.44) },             -- pd 2
    { coords = vec(1843.16, 3675.97, 34.33),             distance = 5.0, radius = 30.0, unjail = vec(1821.45, 3694.35, 34.18) },             -- sheriff sandy
    { coords = vec(-445.584564, 6015.209961, 27.581507), distance = 5.0, radius = 20.0, unjail = vec(-432.046967, 6011.539062, 31.48932) },  -- sheriff paleto

    { coords = vec(-544.73, -182.49, 38.22),             distance = 5.0, radius = 15.0, unjail = vec(-553.26, -239.27, 36.90) },             -- Justice St1

    { coords = vec3(627.44, 0.42, 75.04),                distance = 5.0, radius = 25.0, unjail = vec3(636.26, -6.32, 82.68) },               -- Metropolitan

    { coords = vec(2507.51, -351.32, 105.69),            distance = 5.0, radius = 20.0, unjail = vec(2504.81, -384.02, 94.12) },             -- fbi birun shahr
    { coords = vec(1690.669556, 2591.352051, 45.914448), distance = 5.0, radius = 25.0, unjail = vec(1846.195923, 2585.877197, 45.672054) }, -- zendan markazi
}

Config.Admin = {
    coords = { x = 1669.23, y = 2565.97, z = 45.56 },
    heading = 268.21,
    distance = 150.0
}

Config.Unjails = {
    admin = { x = 1846.06, y = 2585.83, z = 45.67 }, heading = 319.42
}

Config.cutscene = {
    cuff = vec(405.9, -999.5, -100.0),
    guardModel = 'csb_cop',
    guardCoords = vec(405.6, -1000.9, -100.0, 2.9),
    clotheModel = 'prop_cs_t_shirt_pile',
    clotheCoords = vec(402.36, -1001.24, -98.0, 356.4),
    clotheCoords2 = vec(402.7, -1000.0, -99.0, 183.02),
    camCoords = vec(402.9, -1002.5, -99.0),
    camRot = vec(0.0, 0.0, 0.0),
    stopTurn = vec(405.9, -997.4, -99, 97.76),
    enterCoords = vec(402.86, -996.55, -99.0),
    stopNLook = vec(403.66, -1001.99, -99.0, 188.08),
    computerCoords = vec(401.48, -1001.83, -99.0, 1.97),
    pointCoords = vec(402.08, -1001.8, -99.0, 357.9),
    enterHeadings = { Front = 178.32, Side = 264.63 },
    grabCoords = vec(403.19, -997.42, -99.0, 12.43),
    walkCoords = vec(406.04, -997.09, -99.0),
    police2Coords = vec(497.05, -1021.52, 28.03, 0.41),
    spawnCoords2 = vec(496.65, -1020.39, 27.99, 353.8),
    riotCoords = vec(496.21, -1000.39, 27.36, 358.99),
    behindRiotCoords = vec(495.53, -1005.96, 27.74, 353.07),
    camCoords2 = vec(503.74, -1024.76, 30.32),
    camCoords3 = vec(505.57, -1006.08, 29.67),
    camRot2 = vec(-10.0, 0.0, 30.0),
    camRot3 = vec(-10.0, 0.0, 70.0),
}
