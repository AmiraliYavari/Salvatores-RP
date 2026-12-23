-- Dumping database structure for esse
CREATE DATABASE IF NOT EXISTS `esse` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `esse`;

-- Dumping structure for table esse.addon_account
CREATE TABLE IF NOT EXISTS `addon_account` (
  `name` varchar(60) NOT NULL,
  `label` varchar(100) NOT NULL,
  `shared` int(11) NOT NULL,
  PRIMARY KEY (`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.addon_account: ~15 rows (approximately)
INSERT INTO `addon_account` (`name`, `label`, `shared`) VALUES
	('society_ambulance', 'Ambulance', 1),
	('society_army', 'Army', 1),
	('society_catcafe', 'Cat Cafe', 1),
	('society_cia', 'CIA', 1),
	('society_fbi', 'FBI', 1),
	('society_government', 'Government', 1),
	('society_justice', 'justice', 1),
	('society_mechanic', 'Mechanic', 1),
	('society_nojob', 'Nojob', 1),
	('society_oclub', 'Ocean Club', 1),
	('society_police', 'Police', 1),
	('society_sheriff', 'Sheriff', 1),
	('society_taxi', 'Taxi', 1),
	('society_weazel', 'Weazel', 1),
	('society_workshop', 'WorkShop', 1);

-- Dumping structure for table esse.addon_account_data
CREATE TABLE IF NOT EXISTS `addon_account_data` (
  `account_name` varchar(100) DEFAULT NULL,
  `money` int(11) NOT NULL,
  `owner` varchar(100) DEFAULT NULL,
  UNIQUE KEY `index_addon_account_data_account_name_owner` (`account_name`,`owner`) USING BTREE,
  KEY `index_addon_account_data_account_name` (`account_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.addon_account_data: ~35 rows (approximately)
INSERT INTO `addon_account_data` (`account_name`, `money`, `owner`) VALUES
	('society_ambulance', 1221737, NULL),
	('society_dadgostari', 9, NULL),
	('society_cafe', 0, NULL),
	('society_nightclub', 10000000, NULL),
	('society_police', 49155694, NULL),
	('society_sheriff', 1011704, NULL),
	('society_taxi', 4115724, NULL),
	('society_vigne', 10000000, NULL),
	('society_fbi', 7440852, NULL),
	('society_nojob', 0, NULL),
	('society_offclubdj', 0, NULL),
	('society_offdadgostari', 0, NULL),
	('society_offfood', 0, NULL),
	('society_offpolice', 0, NULL),
	('society_offsheriff', 0, NULL),
	('society_offtaxi', 0, NULL),
	('society_offweazel', 0, NULL),
	('society_reporter', 0, NULL),
	('society_slaughterer', 0, NULL),
	('society_tailor', 0, NULL),
	('society_weazel', 625124, NULL),
	('society_streetclub', 702392770, NULL),
	('society_bahamas', 30530000, NULL),
	('society_casino', 9795380, NULL),
	('society_semsary', 0, NULL),
	('society_cia', 0, NULL),
	('society_sf', 0, NULL),
	('society_mechanic', 25169883, NULL),
	('society_cardealer', 99693375, NULL),
	('society_government', 1511370, NULL),
	('society_army', 4198913, NULL),
	('society_justice', 2710200, NULL),
	('society_oclub', 305113, NULL),
	('society_workshop', 0, NULL),
	('society_catcafe', 669060, NULL);

-- Dumping structure for table esse.ak4y_vipsystemv2
CREATE TABLE IF NOT EXISTS `ak4y_vipsystemv2` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(255) NOT NULL DEFAULT '0',
  `coinAmount` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- Dumping data for table esse.ak4y_vipsystemv2: ~0 rows (approximately)

-- Dumping structure for table esse.ak4y_vipsystemv2_codes
CREATE TABLE IF NOT EXISTS `ak4y_vipsystemv2_codes` (
  `code` varchar(255) DEFAULT NULL,
  `coinAmount` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- Dumping data for table esse.ak4y_vipsystemv2_codes: ~0 rows (approximately)

-- Dumping structure for table esse.ata_carmarket
CREATE TABLE IF NOT EXISTS `ata_carmarket` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ad_data` longtext DEFAULT NULL,
  `expired` int(11) NOT NULL,
  `created` int(11) NOT NULL,
  `vehicle_data` longtext DEFAULT NULL,
  `plate` varchar(12) NOT NULL,
  `owner` varchar(46) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- Dumping data for table esse.ata_carmarket: ~0 rows (approximately)

-- Dumping structure for table esse.bank_cards
CREATE TABLE IF NOT EXISTS `bank_cards` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(50) NOT NULL DEFAULT '0',
  `cardNumber` varchar(50) NOT NULL DEFAULT '0',
  `ownerName` varchar(50) NOT NULL DEFAULT '0',
  `valid` varchar(50) NOT NULL DEFAULT '0',
  `cardType` varchar(50) NOT NULL DEFAULT '0',
  `active` int(11) NOT NULL DEFAULT 0,
  `passCode` varchar(50) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=398 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.bank_cards: ~0 rows (approximately)

-- Dumping structure for table esse.bank_history
CREATE TABLE IF NOT EXISTS `bank_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(50) DEFAULT '',
  `amount` int(11) NOT NULL DEFAULT 0,
  `type` varchar(50) DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5325 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.bank_history: ~0 rows (approximately)

-- Dumping structure for table esse.bank_process
CREATE TABLE IF NOT EXISTS `bank_process` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(50) NOT NULL DEFAULT '',
  `type` varchar(50) NOT NULL DEFAULT '',
  `icon` varchar(50) NOT NULL DEFAULT '',
  `text` text NOT NULL,
  `created` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5325 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.bank_process: ~0 rows (approximately)

-- Dumping structure for table esse.banlist
CREATE TABLE IF NOT EXISTS `banlist` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Steam` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `License` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `IP` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `Discord` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `Xbox` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `Live` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `Tokens` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '[]',
  `Reason` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `isBanned` int(11) NOT NULL DEFAULT 0,
  `Expire` int(11) NOT NULL DEFAULT 0,
  `Admin` varchar(50) DEFAULT 'Unknown',
  KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=1783 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table esse.banlist: ~0 rows (approximately)

-- Dumping structure for table esse.codemradar
CREATE TABLE IF NOT EXISTS `codemradar` (
  `citizenname` varchar(50) DEFAULT NULL,
  `officername` varchar(50) DEFAULT NULL,
  `time` varchar(50) DEFAULT NULL,
  `location` varchar(50) DEFAULT NULL,
  `description` varchar(50) DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `image` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- Dumping data for table esse.codemradar: ~0 rows (approximately)

-- Dumping structure for table esse.codem_new_clothingsitem
CREATE TABLE IF NOT EXISTS `codem_new_clothingsitem` (
  `identifier` char(50) DEFAULT NULL,
  `inventory` longtext DEFAULT NULL,
  UNIQUE KEY `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- Dumping data for table esse.codem_new_clothingsitem: ~0 rows (approximately)

-- Dumping structure for table esse.codem_new_stash
CREATE TABLE IF NOT EXISTS `codem_new_stash` (
  `stashname` char(50) DEFAULT NULL,
  `inventory` longtext DEFAULT NULL,
  UNIQUE KEY `stashname` (`stashname`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- Dumping data for table esse.codem_new_stash: ~0 rows (approximately)

-- Dumping structure for table esse.codem_new_vehicleandglovebox
CREATE TABLE IF NOT EXISTS `codem_new_vehicleandglovebox` (
  `plate` char(50) DEFAULT NULL,
  `trunk` longtext DEFAULT NULL,
  `glovebox` longtext DEFAULT NULL,
  UNIQUE KEY `plate` (`plate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- Dumping data for table esse.codem_new_vehicleandglovebox: ~0 rows (approximately)

-- Dumping structure for table esse.datastore
CREATE TABLE IF NOT EXISTS `datastore` (
  `name` varchar(60) NOT NULL,
  `label` varchar(100) NOT NULL,
  `shared` int(11) NOT NULL,
  PRIMARY KEY (`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.datastore: ~0 rows (approximately)
INSERT INTO `datastore` (`name`, `label`, `shared`) VALUES
	('property', 'Property', 0);

-- Dumping structure for table esse.datastore_data
CREATE TABLE IF NOT EXISTS `datastore_data` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  `owner` varchar(60) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_datastore_data_name_owner` (`name`,`owner`),
  KEY `index_datastore_data_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci;

-- Dumping data for table esse.datastore_data: ~0 rows (approximately)

-- Dumping structure for table esse.divisions
CREATE TABLE IF NOT EXISTS `divisions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_name` varchar(255) DEFAULT NULL,
  `division_name` varchar(255) DEFAULT NULL,
  `skin_male` longtext NOT NULL DEFAULT '{}',
  `skin_female` longtext NOT NULL DEFAULT '{}',
  `vehicles` longtext NOT NULL DEFAULT '[]',
  `heli` longtext NOT NULL DEFAULT '[]',
  `items` longtext NOT NULL DEFAULT '[]',
  `others` longtext NOT NULL DEFAULT '[]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=186 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.divisions: ~0 rows (approximately)

-- Dumping structure for table esse.dpkeybinds
CREATE TABLE IF NOT EXISTS `dpkeybinds` (
  `id` varchar(50) DEFAULT NULL,
  `keybind1` varchar(50) DEFAULT 'num4',
  `emote1` varchar(255) DEFAULT '',
  `keybind2` varchar(50) DEFAULT 'num5',
  `emote2` varchar(255) DEFAULT '',
  `keybind3` varchar(50) DEFAULT 'num6',
  `emote3` varchar(255) DEFAULT '',
  `keybind4` varchar(50) DEFAULT 'num7',
  `emote4` varchar(255) DEFAULT '',
  `keybind5` varchar(50) DEFAULT 'num8',
  `emote5` varchar(255) DEFAULT '',
  `keybind6` varchar(50) DEFAULT 'num9',
  `emote6` varchar(255) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Dumping data for table esse.dpkeybinds: ~0 rows (approximately)

-- Dumping structure for table esse.duckcad_data
CREATE TABLE IF NOT EXISTS `duckcad_data` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `secondryid` int(11) NOT NULL,
  `steam` text NOT NULL,
  `reason` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `author` text NOT NULL,
  `deleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.duckcad_data: ~0 rows (approximately)

-- Dumping structure for table esse.farms
CREATE TABLE IF NOT EXISTS `farms` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(60) DEFAULT NULL,
  `type` varchar(50) NOT NULL,
  `index` int(11) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.farms: ~0 rows (approximately)

-- Dumping structure for table esse.gangs
CREATE TABLE IF NOT EXISTS `gangs` (
  `name` varchar(254) DEFAULT NULL,
  `label` varchar(254) DEFAULT NULL,
  `disband` int(11) DEFAULT 0,
  `logo` longtext DEFAULT NULL,
  `webhook` longtext DEFAULT NULL,
  `expire` int(255) DEFAULT 0,
  `expire_day` int(255) DEFAULT 0,
  `level` int(255) DEFAULT 0,
  `xp` int(255) DEFAULT 0,
  `point` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.gangs: ~1 rows (approximately)
INSERT INTO `gangs` (`name`, `label`, `disband`, `logo`, `webhook`, `expire`, `expire_day`, `level`, `xp`, `point`) VALUES
	('nogang', 'Nogang', 0, 'https://media.discordapp.net/attachments/813604209462214676/858319794900959232/unknown.png?width=1201&height=676&ex=66c48919&is=66c33799&hm=e95ded7afbabbf9ab358c1dcefef1e3109a0d64d08a21c05423cd5c940c94e15&', NULL, 0, 0, 0, 0, 0);

-- Dumping structure for table esse.gangs_data
CREATE TABLE IF NOT EXISTS `gangs_data` (
  `gang_name` longtext DEFAULT NULL,
  `blip` longtext DEFAULT NULL,
  `boss` longtext DEFAULT NULL,
  `locker` longtext DEFAULT NULL,
  `armory` longtext DEFAULT NULL,
  `veh` longtext DEFAULT NULL,
  `vehspawn` longtext DEFAULT NULL,
  `heli` longtext DEFAULT NULL,
  `helispawn` longtext DEFAULT NULL,
  `boat` longtext DEFAULT NULL,
  `boatspawn` longtext DEFAULT NULL,
  `deletecars` longtext DEFAULT NULL,
  `craft` longtext DEFAULT NULL,
  `shop` longtext DEFAULT NULL,
  `flag` longtext DEFAULT NULL,
  `bots` longtext DEFAULT NULL,
  `others` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.gangs_data: ~0 rows (approximately)

-- Dumping structure for table esse.gang_grades
CREATE TABLE IF NOT EXISTS `gang_grades` (
  `gang_name` longtext DEFAULT NULL,
  `grade` int(11) DEFAULT NULL,
  `name` longtext DEFAULT NULL,
  `label` longtext DEFAULT NULL,
  `clothes` longtext DEFAULT NULL,
  `access` longtext DEFAULT '{"setclothe":false,"putitem":false,"garage":false,"takeitem":false,"bossaction":false,"heli":false,"boat":false}',
  `salary` int(255) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.gang_grades: ~1 rows (approximately)
INSERT INTO `gang_grades` (`gang_name`, `grade`, `name`, `label`, `clothes`, `access`, `salary`) VALUES
	('nogang', 0, 'nogang', 'Nogang', '{}', '{}', 0);

-- Dumping structure for table esse.global_blips
CREATE TABLE IF NOT EXISTS `global_blips` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL DEFAULT 'blip',
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `streetName` varchar(50) NOT NULL DEFAULT '0',
  `sprite` smallint(6) NOT NULL DEFAULT 0,
  `scale` float NOT NULL DEFAULT 0,
  `alpha` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `color` smallint(6) NOT NULL DEFAULT 0,
  `ticked` bit(1) NOT NULL DEFAULT b'0',
  `outline` bit(1) NOT NULL DEFAULT b'0',
  `display` tinyint(3) NOT NULL DEFAULT 0,
  `identifier` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.global_blips: ~8 rows (approximately)
INSERT INTO `global_blips` (`id`, `name`, `x`, `y`, `z`, `streetName`, `sprite`, `scale`, `alpha`, `color`, `ticked`, `outline`, `display`, `identifier`) VALUES
	(2, 'Bahamas', -1389.83, -612.288, 42.244, 'Marathon Ave', 93, 0.6, 255, 50, b'0', b'0', 2, NULL),
	(3, 'Street Club', 114.888, -1294.19, 34.0099, 'Olympic Fwy', 121, 0.6, 255, 50, b'0', b'0', 2, NULL),
	(6, 'Car Shop', -45.2037, -1098.15, 34.1631, 'Power St', 326, 0.63, 255, 13, b'0', b'0', 2, NULL),
	(9, 'Ocean Club', -1833.67, -1211.58, 12.0518, 'Red Desert Ave', 438, 0.64, 255, 27, b'0', b'0', 2, NULL),
	(10, 'Keshti', -2031.52, -1027.46, -24.2513, 'Red Desert Ave', 455, 1, 255, 0, b'0', b'0', 2, NULL),
	(26, 'Cat Cafe', -590.072, -1059.57, 32.3776, 'Calais Ave', 621, 0.78, 255, 8, b'0', b'0', 2, NULL),
	(37, 'Drugs Craft', 1406.8, 3655.93, 37.7699, 'Marina Dr', 514, 0.54, 255, 1, b'0', b'1', 2, NULL),
	(38, 'White Widow', 197.119, -245.287, 64.7377, 'Power St', 469, 0.91, 255, 15, b'0', b'0', 2, NULL);

-- Dumping structure for table esse.houses
CREATE TABLE IF NOT EXISTS `houses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(50) DEFAULT NULL,
  `object_id` int(11) DEFAULT NULL,
  `owner` varchar(120) DEFAULT NULL,
  `owner_name` varchar(80) DEFAULT NULL,
  `renter` varchar(120) DEFAULT NULL,
  `renter_name` varchar(80) DEFAULT NULL,
  `name` longtext DEFAULT '',
  `description` longtext DEFAULT NULL,
  `region` varchar(70) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `keys` longtext NOT NULL DEFAULT '[]',
  `permissions` longtext DEFAULT '[]',
  `metadata` longtext NOT NULL DEFAULT '[]',
  `sale` longtext DEFAULT '[]',
  `rental` longtext DEFAULT '[]',
  `last_enter` int(11) DEFAULT NULL,
  `creator` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.houses: ~0 rows (approximately)

-- Dumping structure for table esse.houses_bills
CREATE TABLE IF NOT EXISTS `houses_bills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `house_id` int(11) NOT NULL,
  `period` varchar(50) NOT NULL DEFAULT '',
  `type` varchar(50) DEFAULT NULL,
  `total` float DEFAULT 0,
  `paid` tinyint(1) DEFAULT 0,
  `details` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_period_per_house_type` (`house_id`,`period`,`type`)
) ENGINE=InnoDB AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.houses_bills: ~0 rows (approximately)

-- Dumping structure for table esse.houses_furniture
CREATE TABLE IF NOT EXISTS `houses_furniture` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `house_id` int(11) NOT NULL,
  `position` longtext DEFAULT NULL,
  `model` varchar(70) DEFAULT NULL,
  `stored` int(11) DEFAULT 0,
  `metadata` longtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.houses_furniture: ~0 rows (approximately)

-- Dumping structure for table esse.houses_furniture_list
CREATE TABLE IF NOT EXISTS `houses_furniture_list` (
  `model` varchar(80) NOT NULL,
  `label` varchar(80) DEFAULT NULL,
  `price` int(11) DEFAULT 0,
  `deliverySize` int(11) DEFAULT 1,
  `tag` varchar(50) DEFAULT NULL,
  `isOutdoor` int(11) DEFAULT 1,
  `isIndoor` int(11) DEFAULT 1,
  `interactableName` varchar(50) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL,
  PRIMARY KEY (`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.houses_furniture_list: ~445 rows (approximately)
INSERT INTO `houses_furniture_list` (`model`, `label`, `price`, `deliverySize`, `tag`, `isOutdoor`, `isIndoor`, `interactableName`, `metadata`) VALUES
	('apa_mp_h_acc_rugwooll_03', 'Wool Rug', 450, 2, 'decorations', 0, 1, NULL, NULL),
	('apa_mp_h_bed_chestdrawer_02', 'Modern Chest of Drawers (Dark)', 7800, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
	('apa_mp_h_bed_double_09', 'Double Bed (Black Upholstered)', 3800, 3, 'bed', 0, 1, NULL, NULL),
	('apa_mp_h_bed_wide_05', 'Wide Bed (Red Frame)', 2800, 3, 'bed', 0, 1, NULL, NULL),
	('apa_mp_h_bed_with_table_02', 'Double Bed with Built-in Table', 4500, 3, 'bed', 0, 1, NULL, NULL),
	('apa_mp_h_din_table_01', 'Glass Dining Table', 7000, 3, 'table', 1, 1, NULL, NULL),
	('apa_mp_h_stn_chairarm_01', 'Modern Armchair (Mustard)', 2000, 2, 'chair', 0, 1, NULL, NULL),
	('apa_mp_h_stn_chairstrip_03', 'Armchair (Red Fabric)', 2000, 3, 'chair', 0, 1, NULL, NULL),
	('apa_mp_h_stn_chairstrip_08', 'Armchair (Cyan Fabric)', 2000, 3, 'chair', 0, 1, NULL, NULL),
	('apa_mp_h_stn_sofacorn_01', 'Corner Sofa (L-Shaped, Cream)', 4950, 3, 'sofa', 1, 1, NULL, NULL),
	('apa_mp_h_stn_sofacorn_08', 'Corner Sofa (Beige, Cushioned)', 4400, 3, 'sofa', 0, 1, NULL, NULL),
	('apa_mp_h_stn_sofacorn_09', 'Corner Sofa (Dark, Modern)', 5500, 3, 'sofa', 0, 1, NULL, NULL),
	('apa_mp_h_str_shelffloorm_02', 'Floor Standing Shelf (Wood & Black)', 8000, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
	('apa_mp_h_str_sideboardl_11', 'Low Sideboard (Dark Wood)', 10000, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
	('apa_mp_h_str_sideboardl_13', 'Low Sideboard (White & Gray)', 12000, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
	('apa_mp_h_str_sideboardl_14', 'Low Sideboard (White & Wood)', 11500, 3, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
	('apa_mp_h_tab_sidelrg_02', 'Modern Curved Chaise Lounger', 3500, 2, 'table', 1, 1, NULL, NULL),
	('bkr_prop_biker_chairstrip_01', 'Leather Club Armchair (Brown)', 650, 3, 'chair', 1, 1, NULL, NULL),
	('bkr_prop_biker_garage_locker_01', 'Open Biker Locker', 4200, 3, 'storage', 1, 1, 'wardrobe', NULL),
	('bkr_prop_gunlocker_01a', 'Gun Locker Cabinet', 9200, 3, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
	('ex_mp_h_off_sofa_003', 'Executive Sofa (Charcoal)', 3200, 3, 'sofa', 0, 1, NULL, NULL),
	('ex_mp_h_off_sofa_02', 'Executive Sofa (Gray)', 3200, 3, 'sofa', 1, 1, NULL, NULL),
	('ex_prop_exec_bed_01', 'Executive Bed (Beige Upholstery)', 1100, 3, 'bed', 0, 1, NULL, NULL),
	('gr_prop_gr_rsply_crate04a', 'Green Crate', 7200, 3, 'storage', 1, 1, 'storage', '{"weight":15000,"slots":8}'),
	('h4_mp_h_yacht_sofa_01', 'Yacht Sofa (White & Brown)', 7500, 3, 'sofa', 0, 1, NULL, NULL),
	('h4_mp_h_yacht_strip_chair_01', 'Yacht Lounge Chair (White)', 1400, 3, 'chair', 1, 1, NULL, NULL),
	('h4_prop_h4_glass_disp_01a', 'Glass Display Pedestal', 1000, 2, 'decorations', 1, 1, NULL, NULL),
	('hei_heist_bed_double_08', 'Modern Double Bed (Dark Gray)', 3700, 3, 'bed', 0, 1, NULL, NULL),
	('hei_heist_din_chair_02', 'Dining Chair (Red Plastic)', 350, 2, 'chair', 1, 1, NULL, NULL),
	('hei_heist_stn_sofacorn_05', 'Corner Sofa (Dark Blue)', 3900, 3, 'sofa', 0, 1, NULL, NULL),
	('hei_heist_stn_sofacorn_06', 'Corner Sofa (Green Cushions)', 3700, 3, 'sofa', 0, 1, NULL, NULL),
	('hei_prop_yah_lounger', 'Rattan Lounger (Dark Frame)', 600, 3, 'chair', 1, 1, NULL, NULL),
	('hei_prop_yah_seat_01', 'Rattan Chair (Single, Narrow)', 650, 2, 'chair', 1, 1, NULL, NULL),
	('hei_prop_yah_seat_02', 'Rattan Chair (Wide Seat)', 800, 2, 'chair', 1, 1, NULL, NULL),
	('hei_prop_yah_seat_03', 'Rattan Chair (Armrests)', 950, 3, 'chair', 1, 1, NULL, NULL),
	('hei_prop_yah_table_01', 'Yacht Dining Table (Wooden)', 500, 1, 'table', 1, 1, NULL, NULL),
	('hei_prop_yah_table_02', 'Yacht Table (With Cloth)', 550, 2, 'table', 1, 1, NULL, NULL),
	('hei_prop_yah_table_03', 'Yacht Table (Blue Legs)', 1000, 3, 'table', 1, 1, NULL, NULL),
	('m23_2_prop_m32_weaponcrate_01a', 'Weapon Wooden Crate', 6800, 2, 'storage', 1, 1, 'storage', '{"weight":8000,"slots":7}'),
	('prop_airhockey_01', 'Air Hockey Table', 0, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_amp_01', 'Guitar Amplifier', 1200, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_armchair_01', 'Upholstered Armchair (Brown Fabric)', 650, 2, 'chair', 0, 1, NULL, NULL),
	('prop_barbell_01', 'Dumbbell 30kg', 180, 1, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_02', 'Barbell 110kg', 770, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_100kg', 'Barbell 100kg', 700, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_10kg', 'Barbell 10kg', 200, 1, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_20kg', 'Barbell 20kg', 260, 1, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_30kg', 'Barbell 30kg', 330, 1, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_40kg', 'Barbell 40kg', 390, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_50kg', 'Barbell 50kg', 440, 1, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_60kg', 'Barbell 60kg', 510, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_barbell_80kg', 'Barbell 80kg', 600, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_basketball_net', 'Basketball Hoop', 1850, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_bbq_1', 'BBQ', 4800, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bbq_3', 'Brick BBQ', 5500, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bbq_4', 'BBQ', 900, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bbq_5', 'BBQ', 4500, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_beach_fire', 'Beach Campfire', 300, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_beach_lilo_02', 'Inflatable Pool Mattress', 240, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_beach_parasol_05', 'Beach Parasol (Striped)', 400, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_beach_ring_01', 'Inflatable Swim Ring', 200, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_beach_sandcas_04', 'Sandcastle', 100, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_01a', 'Metal Bench (Classic)', 440, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_01b', 'Metal Bench (Classic Blue)', 460, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_01c', 'Metal Bench (Green)', 420, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_02', 'Metal Park Bench', 400, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_03', 'Industrial Metal Bench', 550, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_04', 'Wooden Bench', 850, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_06', 'Garden Bench (Slatted)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_07', 'Minimalist Park Bench', 500, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_08', 'Wooden Bench (Concrete legs)', 950, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_10', 'Bus Stop Bench', 400, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bench_11', 'Heavy Duty Bench', 500, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_beware_dog_sign', 'Dog Sign', 130, 1, 'decorations', 1, 0, NULL, NULL),
	('prop_bin_01a', 'Standard Trash Can', 180, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_02a', 'Trash Can (Blue)', 120, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_03a', 'Black Garbage Bin', 10, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_04a', 'Commercial Trash Bin (Closed)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_05a', 'Dumpster Bin (Blue)', 280, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_06a', 'Industrial Garbage Bin', 180, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_07a', 'Metal Trash Can (Empty)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_07b', 'Metal Trash Can (Closed)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_07c', 'Trash Can (Half-closed)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_07d', 'Graffiti Trash Can', 200, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_08a', 'Tall Public Bin', 300, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_08open', 'Tall Public Bin (Open)', 300, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_09a', 'Tall Trash Can (With Lid)', 80, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_10a', 'Bin (Dark Blue)', 200, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_10b', 'Bin (Red)', 200, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_11a', 'Street Bin (Yellow)', 160, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_11b', 'Street Bin (Green)', 160, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_12a', 'City Trash Can (Metal Base)', 400, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_delpiero', 'Del Perro Promenade Trash Bin', 500, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_bin_delpiero_b', 'Del Perro Trash Bin (Decorative)', 400, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_cabinet_01', 'White Cabinet (Tall, Drawers)', 7000, 2, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
	('prop_cabinet_02b', 'Filing Cabinet (3 Drawers, Beige)', 6000, 2, 'storage', 0, 1, 'storage', '{"slots":10,"weight":10000}'),
	('prop_cctv_cam_04c', 'CCTV Camera (Ceiling Dome)', 12000, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_cctv_cam_05a', 'CCTV Camera (Ceiling Tube)', 13000, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_cctv_cam_06a', 'CCTV Camera (Wall Box)', 14000, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_chair_01a', 'Metal Chair (Blue Frame)', 250, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_01b', 'Plastic Chair (Worn Red)', 280, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_02', 'Wicker Chair (Dark)', 380, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_03', 'Antique Dining Chair (Round Back)', 220, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_04a', 'Modern Chair (Striped Back)', 740, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_04b', 'Modern Chair (Flat Back)', 700, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_05', 'Classic Wicker Chair', 470, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_06', 'Dining Chair (Dark Red)', 290, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_07', 'Vintage Wooden Chair', 220, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_08', 'Plastic Chair (White Legs)', 200, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_09', 'Rattan Chair (Green Weave)', 300, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chair_10', 'Ornate Armchair (Vintage)', 300, 2, 'chair', 1, 1, NULL, NULL),
	('prop_chateau_chair_01', 'Antique Chateau Armchair', 290, 2, 'chair', 1, 1, NULL, NULL),
	('prop_clown_chair', 'Circus-Style Wooden Chair', 190, 1, 'chair', 1, 1, NULL, NULL),
	('prop_copier_01', 'Office Copier (Open Tray)', 700, 3, 'electronic', 0, 1, NULL, NULL),
	('prop_couch_01', 'Two-Seat Sofa (Pillows)', 1500, 3, 'sofa', 1, 0, NULL, NULL),
	('prop_couch_03', 'Rustic Couch (Beige Cushions)', 1300, 3, 'sofa', 1, 0, NULL, NULL),
	('prop_couch_lg_02', 'Modern Couch (Wood Trim)', 2500, 3, 'sofa', 1, 1, NULL, NULL),
	('prop_couch_lg_05', 'Fabric Couch (Gray/Brown)', 2700, 3, 'sofa', 1, 0, NULL, NULL),
	('prop_couch_lg_06', 'Vintage Couch (Red/Brown)', 1700, 3, 'sofa', 1, 0, NULL, NULL),
	('prop_couch_lg_07', 'Couch with Pillows (Gray/Orange)', 2900, 3, 'sofa', 0, 1, NULL, NULL),
	('prop_couch_lg_08', 'Modern Couch (Brown/Gray)', 4100, 3, 'sofa', 0, 1, NULL, NULL),
	('prop_couch_sm1_07', 'L-Shaped Sofa (Left Side)', 490, 2, 'sofa', 0, 1, NULL, NULL),
	('prop_couch_sm2_07', 'L-Shaped Sofa (Right Side)', 490, 2, 'sofa', 0, 1, NULL, NULL),
	('prop_couch_sm_02', 'Compact Couch (Brown Fabric)', 720, 2, 'sofa', 1, 1, NULL, NULL),
	('prop_couch_sm_05', 'Compact Couch (Beige Fabric)', 900, 3, 'sofa', 1, 1, NULL, NULL),
	('prop_couch_sm_06', 'Compact Sofa (Gray)', 700, 3, 'sofa', 1, 1, NULL, NULL),
	('prop_couch_sm_07', 'Vintage Leather Sofa', 2000, 3, 'sofa', 1, 1, NULL, NULL),
	('prop_cs_keyboard_01', 'Keyboard (Black)', 480, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_cs_tv_stand', 'TV Stand with Screen', 2000, 3, 'electronic', 1, 1, NULL, NULL),
	('prop_dart_bd_01', 'Dartboard (Wood Backing)', 400, 1, 'recreation', 1, 1, NULL, NULL),
	('prop_dart_bd_cab_01', 'Dartboard with Cabinet', 550, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_doghouse_01', 'Wooden Doghouse', 750, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_dyn_pc', 'Desktop Computer (Tower)', 2000, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_exer_bike_01', 'Exercise Bike (Stationary)', 1600, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_fan_01', 'Oscillating Fan (Floor)', 400, 2, 'electronic', 1, 1, NULL, NULL),
	('prop_fax_01', 'Office Fax Machine', 400, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_fbi3_coffee_table', 'Modern Coffee Table (White Frame)', 1200, 1, 'table', 1, 1, NULL, NULL),
	('prop_ff_shelves_01', 'Warehouse Shelving Unit (Metal)', 10000, 3, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
	('prop_fib_ashtray_01', 'FIB Ashtray (Wall-Mounted)', 25, 1, 'decorations', 1, 1, NULL, NULL),
	('prop_flamingo', 'Pink Flamingo (Lawn Ornament)', 400, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_folder_02', 'Magazine Holder (Black)', 40, 1, 'decorations', 1, 1, NULL, NULL),
	('prop_foodprocess_01', 'Blender / Food Processor', 170, 1, 'kitchen', 0, 1, NULL, NULL),
	('prop_fountain2', 'Stone Fountain (Round)', 8500, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_fridge_03', 'Tall Fridge (Closed)', 8500, 3, 'kitchen', 0, 1, 'storage', '{"weight":8000,"slots":8}'),
	('prop_game_clock_01', 'Wall Clock (White Face)', 100, 1, 'decorations', 0, 1, NULL, NULL),
	('prop_game_clock_02', 'Wall Clock (Black Face)', 120, 1, 'decorations', 0, 1, NULL, NULL),
	('prop_gazebo_01', 'Gazebo Tent (Open Sides)', 3800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_gazebo_02', 'Gazebo Tent (Side Walls)', 3800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_gazebo_03', 'Gazebo Tent (No Walls)', 3800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_gc_chair02', 'Basic Chair (Plastic Seat)', 195, 2, 'chair', 1, 1, NULL, NULL),
	('prop_ghettoblast_01', 'Boombox Radio (Retro)', 1500, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_gnome1', 'Garden Gnome (Smiling)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_gnome2', 'Garden Gnome (Lantern)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_gnome3', 'Garden Gnome (Digging)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_gravestones_10a', 'Gravestone Statue (Angel Wings)', 6000, 3, 'decorations', 1, 0, NULL, NULL),
	('prop_handdry_01', 'Wall Cabinet (White, Small)', 60, 1, 'decorations', 1, 1, NULL, NULL),
	('prop_hottub2', 'Wooden Hot Tub (Lid Closed)', 9000, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_inout_tray_02', 'Stacked Document Trays (3x)', 80, 1, 'decorations', 1, 1, NULL, NULL),
	('prop_kayak_01b', 'Inflatable Kayak (Yellow)', 400, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_kettle', 'Electric Kettle (Silver)', 140, 1, 'kitchen', 0, 1, NULL, NULL),
	('prop_keyboard_01a', 'Keyboard (White)', 480, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_kitch_juicer', 'Electric Juicer', 200, 1, 'kitchen', 0, 1, NULL, NULL),
	('prop_kitch_pot_fry', 'Frying Pan (Shallow)', 60, 1, 'kitchen', 1, 1, NULL, NULL),
	('prop_kitch_pot_lrg2', 'Cooking Pot (Large)', 80, 1, 'kitchen', 1, 1, NULL, NULL),
	('prop_knife', 'Kitchen Knife (Used)', 50, 1, 'kitchen', 1, 1, NULL, NULL),
	('prop_laptop_01a', 'Laptop (Open, Green Wallpaper)', 3200, 1, 'electronic', 1, 1, 'device', NULL),
	('prop_ld_farm_table01', 'Low Farmhouse Table (Dark Wood)', 1500, 3, 'table', 1, 1, NULL, NULL),
	('prop_ld_farm_table02', 'Low Farm Table (Dark Wood)', 1400, 2, 'table', 1, 1, NULL, NULL),
	('prop_lime_jar', 'Jar of Lime', 35, 1, 'kitchen', 1, 1, NULL, NULL),
	('prop_micro_01', 'Microwave (Basic, White)', 850, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_micro_02', 'Microwave (Digital, White)', 950, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_micro_04', 'Microwave (Wooden Casing)', 800, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_monitor_01c', 'Monitor (Windows XP Style)', 2000, 1, 'electronic', 0, 1, 'device', NULL),
	('prop_monitor_01d', 'Monitor (Gameshow Display)', 2200, 1, 'electronic', 0, 1, 'device', NULL),
	('prop_monitor_li', 'Monitor (Lifeinvader UI)', 2200, 1, 'electronic', 0, 1, 'device', NULL),
	('prop_monitor_w_large', 'Wide Office Monitor', 3100, 1, 'electronic', 0, 1, 'device', NULL),
	('prop_mouse_02', 'Mouse (Standard, Right)', 90, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_muscle_bench_01', 'Workout Bench (Flat)', 600, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_muscle_bench_03', 'Workout Bench (Inclined)', 1200, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_muscle_bench_05', 'Workout Machine (Arms & Pull)', 1500, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_office_desk_01', 'Office Desk (Drawers, Gray)', 1850, 2, 'table', 1, 1, NULL, NULL),
	('prop_office_phone_tnt', 'Office Telephone (TNT Model)', 200, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_off_chair_01', 'Office Chair (High Back)', 650, 2, 'chair', 1, 1, NULL, NULL),
	('prop_off_chair_03', 'Office Chair (Padded, Gray)', 300, 2, 'chair', 1, 1, NULL, NULL),
	('prop_off_chair_04', 'Office Chair (Worn Fabric)', 300, 2, 'chair', 1, 1, NULL, NULL),
	('prop_off_chair_04b', 'Office Chair (Low Back, Gray)', 350, 2, 'chair', 1, 1, NULL, NULL),
	('prop_off_chair_05', 'Office Chair (Mesh Armrests)', 450, 2, 'chair', 1, 1, NULL, NULL),
	('prop_old_deck_chair', 'Folding Lounge Chair (Blue)', 160, 2, 'chair', 1, 1, NULL, NULL),
	('prop_old_wood_chair', 'Wooden Armchair (Gray, Aged)', 160, 2, 'chair', 1, 1, NULL, NULL),
	('prop_old_wood_chair_lod', 'Old Wooden Chair (LOD)', 180, 2, 'chair', 1, 1, NULL, NULL),
	('prop_palm_med_01a', 'Palm Tree (Tall, Full)', 3250, 3, 'plant', 1, 0, NULL, NULL),
	('prop_palm_med_01b', 'Palm Tree (Tall, Curved)', 3100, 3, 'plant', 1, 0, NULL, NULL),
	('prop_palm_med_01c', 'Palm Tree (Medium Height, Wide)', 3000, 3, 'plant', 1, 0, NULL, NULL),
	('prop_palm_med_01d', 'Palm Tree (Leaning Right)', 2300, 3, 'plant', 1, 0, NULL, NULL),
	('prop_palm_sm_01a', 'Palm Tree (Small Decorative)', 3000, 3, 'plant', 1, 0, NULL, NULL),
	('prop_palm_sm_01d', 'Palm Tree (Small, Dense)', 2400, 3, 'plant', 1, 0, NULL, NULL),
	('prop_palm_sm_01e', 'Palm Tree (Small, Thin)', 3000, 3, 'plant', 1, 0, NULL, NULL),
	('prop_palm_sm_01f', 'Palm Tree (Small, Thick)', 2800, 3, 'plant', 1, 0, NULL, NULL),
	('prop_parasol_01', 'Parasol (Light Gray Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_01b_lod', 'Parasol (Dark Base, Lod Style)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_01_b', 'Parasol (Dark Blue Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_01_c', 'Parasol (Brown, Weathered)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_01_lod', 'Parasol (Light Gray, Lod Style)', 850, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_02', 'Parasol (White, Tilted)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_02_b', 'Parasol (Green Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_02_c', 'Parasol (Dark Blue Fabric)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_03', 'Parasol (Blue, Wide)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_03_b', 'Parasol (Yellow with Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_03_c', 'Parasol (Green with Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_04c', 'Parasol (Red/White Sprunk Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_parasol_04d', 'Parasol (Green/White Sprunk Branding)', 600, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_patio_lounger1', 'Patio Lounger (Beige Cushion)', 900, 3, 'chair', 1, 1, NULL, NULL),
	('prop_patio_lounger1b', 'Patio Lounger (No Cushion)', 800, 2, 'chair', 1, 1, NULL, NULL),
	('prop_patio_lounger1_table', 'Patio Table (Wooden)', 900, 1, 'table', 1, 1, NULL, NULL),
	('prop_patio_lounger_2', 'Green Patio Lounger (Foldable)', 800, 3, 'chair', 1, 1, NULL, NULL),
	('prop_patio_lounger_3', 'Patio Lounger (White)', 500, 3, 'chair', 1, 1, NULL, NULL),
	('prop_pc_02a', 'Old PC Tower (Beige)', 1600, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_picnictable_01', 'Wooden Picnic Table (Standard)', 680, 3, 'table', 1, 1, NULL, NULL),
	('prop_picnictable_01_lod', 'Wooden Picnic Table (LOD)', 500, 3, 'table', 1, 1, NULL, NULL),
	('prop_picnictable_02', 'Wooden Picnic Table (Red Accents)', 900, 3, 'table', 1, 1, NULL, NULL),
	('prop_plant_interior_05a', 'Rectangular Interior Planter', 600, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_01a', 'Indoor Plant (Short, Round Pot)', 360, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_01b', 'Indoor Plant (Tall, Brown Pot)', 340, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_02a', 'Topiary Ball (Square Pot)', 420, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_02b', 'Topiary Ball (Round Pot)', 460, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_03a', 'Indoor Fern (Stone Pot)', 330, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_03b', 'Indoor Plant (Tall, White Pot)', 285, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_03c', 'Indoor Plant (Pointed, Tall)', 250, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_04a', 'Wide Indoor Plant (Low Pot)', 310, 2, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_04b', 'Indoor Bush (Flat Base)', 340, 2, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_04c', 'Leafy Plant (Round Pot)', 120, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_05a', 'Wicker Planter with Flowers', 590, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_05b', 'Basket Plant (Rectangular)', 400, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_06a', 'Rectangular Planter (Tall Grass)', 550, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_06b', 'Planter with Dense Shrub', 700, 3, 'plant', 1, 1, NULL, NULL),
	('prop_plant_int_06c', 'Boxwood Hedge Planter', 500, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pooltable_02', 'Modern Pool Table (Gray Trim)', 3300, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_pooltable_3b', 'Pool Table (Purple)', 3600, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_portable_hifi_01', 'Portable Hi-Fi (Boombox)', 330, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_pot_03', 'Cooking Pot (Medium Size)', 60, 1, 'kitchen', 1, 1, NULL, NULL),
	('prop_pot_plant_01a', 'Indoor Plant (White Pot, Small)', 200, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_01b', 'Indoor Plant (Dark Pot, Spiked Leaves)', 280, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_01c', 'Indoor Plant (Tall, Curved Leaves)', 290, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_01d', 'Fan Palm (Short, Black Pot)', 340, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_01e', 'Fan Palm (Small, Gray Pot)', 300, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_02a', 'Round Pot with Shrub (Stone)', 390, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_02b', 'Planter with Flowers (Round, Tall)', 450, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_02c', 'Planter with Pink Flowers (Round)', 450, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_02d', 'Small Shrub in Round Pot', 350, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_03a', 'Cone Topiary (White Pot)', 550, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_03b', 'Shrub in Terracotta Pot', 480, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_03c', 'Topiary (Pedestal Pot)', 430, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_04a', 'Window Box Planter (Shrubs)', 365, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_04b', 'Ornamental Plant (Yellow Pot)', 620, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_04c', 'Ornamental Palm (Wide Pot)', 500, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_05a', 'Long Thin Plant (White Base)', 220, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_05b', 'Tall Cone Topiary (Gray Pot)', 530, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_05c', 'Rectangular Marble Planter', 850, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_05d', 'Round Stone Planter (Decorative)', 800, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_05d_l1', 'Stone Planter with Flowers', 900, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_6a', 'Hanging Fern Basket', 600, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_bh1', 'Small Bush in Ceramic Pot', 330, 3, 'plant', 1, 1, NULL, NULL),
	('prop_pot_plant_inter_03a', 'Indoor Tall Plant (Minimalist)', 360, 3, 'plant', 1, 1, NULL, NULL),
	('prop_printer_01', 'Office Printer (Closed Lid)', 450, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_proxy_chateau_table', 'Wooden Round Table (Chateau Style)', 800, 3, 'table', 1, 1, NULL, NULL),
	('prop_punch_bag_l', 'Punching Bag (Hanging)', 1800, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_recyclebin_01a', 'Recycle Bin (Blue)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_recyclebin_02a', 'Recycle Bin (Red Ã¢â‚¬â€œ Mixed Plastic)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_recyclebin_02b', 'Recycle Bin (Yellow Ã¢â‚¬â€œ Cans Only)', 300, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_recyclebin_03_a', 'Classic Bin', 200, 2, 'outdoor', 1, 0, NULL, NULL),
	('prop_rub_binbag_01', 'Black Garbage Bag (Full)', 10, 2, 'decorations', 1, 1, NULL, NULL),
	('prop_rub_cabinet02', 'Wooden Shelf (Open, Aged)', 6100, 3, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
	('prop_rub_matress_01', 'Mattress (Old, Dirty)', 750, 2, 'bed', 1, 1, NULL, NULL),
	('prop_rub_table_01', 'Old Wooden Table (Worn)', 350, 2, 'table', 1, 1, NULL, NULL),
	('prop_rub_table_02', 'Rustic Wooden Table (Damaged)', 310, 3, 'table', 1, 1, NULL, NULL),
	('prop_rus_olive', 'Bushy Olive Shrub', 430, 3, 'plant', 1, 1, NULL, NULL),
	('prop_rus_olive_l2', 'Olive Tree (Large)', 800, 3, 'plant', 1, 0, NULL, NULL),
	('prop_rus_olive_wint', 'Winter Olive Tree', 2200, 3, 'plant', 1, 0, NULL, NULL),
	('prop_sapling_break_01', 'Young Sapling Tree (Thin)', 2100, 3, 'plant', 1, 0, NULL, NULL),
	('prop_sapling_break_02', 'Tall Sapling (Pointed)', 2400, 2, 'plant', 1, 1, NULL, NULL),
	('prop_shower_rack_01', 'Shower Rack (3 Shelves)', 80, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_shrub_rake', 'Garden Rake (Green)', 90, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_sink_02', 'Metal Sink (Wall Mounted)', 300, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_sink_05', 'Bathroom Sink (Rounded)', 280, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_sink_06', 'Bathroom Sink (Tall Pedestal)', 250, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_skid_chair_01', 'Camping Chair (Dark Green)', 430, 2, 'chair', 1, 1, NULL, NULL),
	('prop_skid_chair_02', 'Camping Chair (Blue Fabric)', 430, 2, 'chair', 1, 1, NULL, NULL),
	('prop_skid_chair_03', 'Camping Chair (Plaid)', 430, 2, 'chair', 1, 1, NULL, NULL),
	('prop_skid_tent_01', 'Camping Tent (Folded)', 800, 3, 'outdoor', 1, 0, NULL, NULL),
	('prop_soap_disp_01', 'Wall Soap Dispenser', 220, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_sol_chair', 'Classic Armchair (Leather, Worn)', 1650, 3, 'chair', 1, 1, NULL, NULL),
	('prop_speaker_01', 'Speaker Panel (Vertical, LED)', 1450, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_speaker_02', 'Tall Wooden Speaker (Hi-Fi)', 1200, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_speaker_06', 'Large Black Speaker', 2000, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_speaker_07', 'Party Speaker (Dual)', 550, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_speedball_01', 'Speedball Lamp (Modern)', 1400, 2, 'recreation', 1, 1, NULL, NULL),
	('prop_sponge_01', 'Cleaning Sponge (Yellow)', 20, 1, 'decorations', 1, 1, NULL, NULL),
	('prop_sports_clock_01', 'Wall Clock (Sport Design)', 130, 1, 'decorations', 0, 1, NULL, NULL),
	('prop_stickbfly', 'Butterfly Decoration (Purple)', 90, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_stickhbird', 'Bird Decoration (Small, Brown)', 90, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_stoneshroom1', 'Mushroom Decoration (Purple Glow)', 120, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_stoneshroom2', 'Mushroom Decoration (Blue Glow)', 120, 1, 'outdoor', 1, 0, NULL, NULL),
	('prop_stool_01', 'Bar Stool (Metal)', 280, 1, 'chair', 1, 1, NULL, NULL),
	('prop_suitcase_01', 'Suitcase (Black)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
	('prop_suitcase_01b', 'Suitcase (Brown)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
	('prop_suitcase_01c', 'Suitcase (Red)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
	('prop_suitcase_01d', 'Suitcase (Dark Gray)', 5500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
	('prop_suitcase_02', 'Double Suitcase (Stacked)', 3500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":5}'),
	('prop_suitcase_03', 'Double Suitcase (Red + Black)', 3500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":3}'),
	('prop_suitcase_03b', 'Double Suitcase (Black)', 3500, 1, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":3}'),
	('prop_tablesmall_01', 'Low Wooden Table (Small)', 2000, 2, 'table', 1, 1, NULL, NULL),
	('prop_table_01', 'Coffee Table (Wooden)', 3400, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_01_chr_a', 'Wooden Chair (With Armrests)', 350, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_01_chr_b', 'Wooden Chair (No Armrests)', 320, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_02', 'Round Table (Wood + Iron Base)', 1200, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_02_chr', 'Wooden Chair (Dark Wood)', 300, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_03', 'Plastic Table (White)', 950, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_03b', 'Plastic Table (Square, White)', 600, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_03b_chr', 'Plastic Chair (Wide Back, White)', 220, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_03b_cs', 'Plastic Table (Square, White)', 600, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_03_chr', 'Plastic Chair (Armrest, White)', 220, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_04', 'Dining Bench (Dark Frame)', 3000, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_04_chr', 'Dining Chair (Metal Frame)', 380, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_05', 'Round Dining Table (Wicker)', 720, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_05_chr', 'Wicker Chair (Dining)', 330, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_06', 'Modern Dining Table (Metal Legs)', 1400, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_06_chr', 'Chair (Thin Metal Frame)', 650, 2, 'chair', 1, 1, NULL, NULL),
	('prop_table_07', 'Round Table with Pole', 620, 2, 'table', 1, 1, NULL, NULL),
	('prop_table_08', 'Old Wooden Table with Cover', 500, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_para_comb_01', 'Parasol Table (Wood, Red Canopy)', 1200, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_para_comb_03', 'Parasol Table (Blue Canopy)', 1200, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_para_comb_04', 'Parasol Table (Gray Fabric)', 1300, 3, 'table', 1, 1, NULL, NULL),
	('prop_table_tennis', 'Table Tennis Table (Foldable)', 2100, 3, 'table', 1, 1, NULL, NULL),
	('prop_toaster_01', 'Toaster (Stainless)', 400, 1, 'kitchen', 0, 1, NULL, NULL),
	('prop_toaster_02', 'Toaster (White)', 330, 1, 'kitchen', 0, 1, NULL, NULL),
	('prop_toilet_01', 'Toilet (Standard)', 350, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_toilet_02', 'Toilet (Modern)', 500, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_toilet_brush_01', 'Toilet Brush (Holder)', 25, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_toilet_soap_02', 'Toilet Soap (With Dish)', 30, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_toilet_soap_04', 'Soap Dispenser (Pink)', 50, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_toothpaste_01', 'Toothpaste Tube', 20, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_towel_01', 'Towel Stack (White)', 40, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_trev_tv_01', 'CRT TV (Wooden Frame)', 140, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_01', 'TV (Black Screen)', 680, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_02', 'TV', 550, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_03', 'CRT TV (Dark Gray)', 150, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_04', 'CRT TV (Retro, Gray)', 120, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_05', 'Vintage TV (Antenna)', 700, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_06', 'CRT TV (Angled Edges)', 200, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_07', 'CRT TV (Beveled Frame)', 180, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_cabinet_03', 'TV Cabinet (Open Shelves)', 6900, 2, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":10}'),
	('prop_tv_cabinet_04', 'TV Cabinet (Bookshelf Style)', 6400, 2, 'storage', 1, 1, 'storage', '{"weight":10000,"slots":10}'),
	('prop_tv_cabinet_05', 'TV Cabinet (Curved Front)', 6200, 2, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
	('prop_tv_flat_01', 'Flat TV (Modern, On Stand)', 3700, 2, 'electronic', 0, 1, NULL, NULL),
	('prop_tv_flat_02', 'Flat TV (Modern, Wide)', 3000, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_tv_flat_02b', 'Flat TV (Wide, Black Frame)', 1300, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_tv_flat_03', 'Flat TV (Modern Stand)', 1500, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_tv_flat_03b', 'Flat TV (Stand, No Logo)', 4000, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_tv_flat_michael', 'Flat TV (Michael\'s Room)', 3800, 1, 'electronic', 0, 1, NULL, NULL),
	('prop_tv_stand_01', 'TV Stand (Trust Poster)', 2200, 3, 'electronic', 1, 1, NULL, NULL),
	('prop_tv_test', 'Test TV (Boxy, Placeholder)', 900, 1, 'electronic', 1, 1, NULL, NULL),
	('prop_t_sofa_02', 'Double Bed (White Frame)', 2100, 3, 'bed', 1, 1, NULL, NULL),
	('prop_ven_market_table1', 'Market Table (Foldable)', 1300, 2, 'table', 1, 1, NULL, NULL),
	('prop_waiting_seat_01', 'Waiting Seat (Brown Leather)', 500, 2, 'chair', 1, 1, NULL, NULL),
	('prop_wall_light_06a', 'Ceiling Light (Glass Dome)', 500, 1, 'light', 1, 1, NULL, NULL),
	('prop_washer_02', 'Washing Machine (Modern)', 2400, 2, 'electronic', 0, 1, NULL, NULL),
	('prop_washer_03', 'Washing Machine (Vintage)', 2000, 2, 'electronic', 0, 1, NULL, NULL),
	('prop_watercooler', 'Water Cooler (Plastic Jug)', 1100, 1, 'kitchen', 1, 1, NULL, NULL),
	('prop_weight_bench_02', 'Weight Bench (Barbell)', 1900, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_weight_rack_02', 'Weight Rack (Dumbbells)', 2400, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_weight_squat', 'Squat Rack (Weights)', 1100, 3, 'recreation', 1, 1, NULL, NULL),
	('prop_w_fountain_01', 'Public Sink (Stainless, Wide)', 180, 1, 'bathroom', 0, 1, NULL, NULL),
	('prop_yacht_table_01', 'Yacht Table (Dark Wicker)', 640, 1, 'table', 1, 1, NULL, NULL),
	('prop_yacht_table_02', 'Yacht Table (Gray Wicker)', 550, 2, 'table', 1, 1, NULL, NULL),
	('prop_yacht_table_03', 'Yacht Table (Black Wicker)', 1000, 3, 'table', 1, 1, NULL, NULL),
	('prop_yaught_chair_01', 'Yacht Chair (Single, Black)', 850, 2, 'chair', 1, 1, NULL, NULL),
	('prop_yaught_sofa_01', 'Yacht Sofa (2-Seat, Black)', 1900, 3, 'sofa', 1, 1, NULL, NULL),
	('p_dinechair_01_s', 'Ornate Wooden Chair (Carved)', 400, 2, 'chair', 1, 1, NULL, NULL),
	('p_lestersbed_s', 'Worn Wooden Bed (Blanket)', 1500, 3, 'bed', 0, 1, NULL, NULL),
	('p_new_j_counter_03', 'Store Counter', 9000, 2, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
	('p_v_43_safe_s', 'Vault Safe (Industrial)', 40000, 3, 'storage', 1, 1, 'safe', '{"weight":30000,"slots":12}'),
	('sf_mp_h_yacht_armchair_03', 'Yacht Armchair (White)', 1100, 2, 'chair', 1, 1, NULL, NULL),
	('sf_prop_sf_bed_dog_01a', 'Dog Bed (Grey)', 340, 2, 'decorations', 0, 1, NULL, NULL),
	('sf_prop_sf_bed_dog_01b', 'Dog Bed (Brown)', 330, 2, 'decorations', 0, 1, NULL, NULL),
	('sum_mp_h_yacht_bed_01', 'Yacht Bed (Single, Brown)', 3600, 3, 'bed', 0, 1, NULL, NULL),
	('sum_mp_h_yacht_bed_02', 'Yacht Bed (Double, Gray)', 4000, 3, 'bed', 0, 1, NULL, NULL),
	('v_club_officechair', 'Office Chair (Boss Style)', 950, 2, 'chair', 1, 1, NULL, NULL),
	('v_club_roc_eq1', 'Club Speaker (Wall Mount 1)', 300, 1, 'electronic', 1, 1, NULL, NULL),
	('v_club_roc_eq2', 'Club Speaker (Wall Mount 2)', 450, 1, 'electronic', 1, 1, NULL, NULL),
	('v_club_vu_bear', 'Teddy Bear (Pink, Plush)', 110, 1, 'recreation', 1, 1, NULL, NULL),
	('v_corp_bk_chair3', 'Desk Chair (Gray, No Arms)', 200, 2, 'chair', 1, 1, NULL, NULL),
	('v_corp_cd_chair', 'Desk Chair (Red)', 240, 1, 'chair', 1, 1, NULL, NULL),
	('v_corp_offchair', 'Office Chair (Slim Back)', 800, 2, 'chair', 1, 1, NULL, NULL),
	('v_ilev_liconftable_sml', 'Coffee Table (Modern, Black)', 8000, 3, 'table', 1, 1, NULL, NULL),
	('v_ilev_m_sofa', 'L-Shaped Sofa (Modern)', 4500, 3, 'sofa', 1, 1, NULL, NULL),
	('v_ind_rc_lowtable', 'Wooden Coffee Table (Low)', 800, 1, 'table', 1, 1, NULL, NULL),
	('v_med_fabricchair1', 'Fabric Armchair (Green)', 590, 2, 'chair', 1, 1, NULL, NULL),
	('v_res_cakedome', 'Decorative Cake Dome (Glass)', 75, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_d_bed', 'Iron Bed (Red Floral)', 1300, 3, 'bed', 0, 1, NULL, NULL),
	('v_res_fh_bedsideclock', 'Alarm Clock (Black/White)', 100, 1, 'decorations', 0, 1, NULL, NULL),
	('v_res_foodjara', 'Food Jar (Chilli)', 45, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_foodjarb', 'Food Jar (Rice)', 40, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_fridgemodsml', 'Fridge (Double Door, Water Dispenser)', 9900, 3, 'kitchen', 0, 1, 'storage', '{"weight":8000,"slots":8}'),
	('v_res_mbath', 'Bathtub (Modern Oval)', 600, 3, 'bathroom', 0, 1, NULL, NULL),
	('v_res_mbbed', 'Double Bed (Red Blanket)', 1800, 3, 'bed', 0, 1, NULL, NULL),
	('v_res_mbdresser', 'Dresser (Ornate Wood)', 3100, 3, 'table', 1, 1, NULL, NULL),
	('v_res_mbsink', 'Bathroom Sink (Wall Mount)', 400, 1, 'bathroom', 0, 1, NULL, NULL),
	('v_res_mconsolemod', 'TV Console (Ornate Wood)', 5500, 3, 'storage', 1, 1, 'storage', '{"weight":20000,"slots":15}'),
	('v_res_mdbed', 'Double Bed (Red Blanket)', 2300, 3, 'bed', 0, 1, NULL, NULL),
	('v_res_mflowers', 'Flowers in Vase (White & Pink)', 520, 2, 'plant', 1, 1, NULL, NULL),
	('v_res_mknifeblock', 'Knife Block (Wood)', 110, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_mmug', 'Mug (Stoneware)', 20, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_monitorsquare', 'Monitor (Square)', 2000, 1, 'electronic', 0, 1, 'device', NULL),
	('v_res_monitorwidelarge', 'Monitor (Wide)', 3000, 1, 'electronic', 0, 1, 'device', NULL),
	('v_res_mousemat', 'Mouse with Mat', 110, 1, 'electronic', 0, 1, NULL, NULL),
	('v_res_mplatesml', 'Dinner Plate (Blue Border)', 20, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_msonbed', 'Single Bed (Dark, Unmade)', 1700, 3, 'bed', 0, 1, NULL, NULL),
	('v_res_m_armoire', 'Armoire (Classic, Closed)', 7000, 3, 'storage', 1, 1, 'wardrobe', NULL),
	('v_res_m_armoirmove', 'Armoire (Single, Moveable)', 6200, 3, 'storage', 1, 1, 'wardrobe', NULL),
	('v_res_m_l_chair1', 'Armchair (Vintage, Orange)', 640, 2, 'chair', 1, 1, NULL, NULL),
	('v_res_paperfolders', 'Stack of Folders', 45, 1, 'decorations', 1, 1, NULL, NULL),
	('v_res_pcheadset', 'PC Headset (Lying)', 190, 1, 'electronic', 0, 1, NULL, NULL),
	('v_res_pcspeaker', 'Tower Speaker (Standing)', 300, 1, 'electronic', 0, 1, NULL, NULL),
	('v_res_pctower', 'PC Tower (Black)', 2000, 1, 'electronic', 0, 1, NULL, NULL),
	('v_res_pestle', 'Mortar and Pestle (Stone)', 50, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_printer', 'Printer (Multifunction)', 550, 1, 'electronic', 0, 1, NULL, NULL),
	('v_res_r_perfume', 'Perfume Bottle (Green)', 300, 1, 'decorations', 1, 1, NULL, NULL),
	('v_res_tre_bed1', 'Double Bed (White Frame)', 2500, 3, 'bed', 0, 1, NULL, NULL),
	('v_res_tre_bed1_messy', 'Double Bed (Messy Blanket)', 2200, 3, 'bed', 0, 1, NULL, NULL),
	('v_res_tre_bedsidetable', 'Nightstand (Single Drawer)', 5500, 1, 'storage', 1, 1, 'storage', '{"slots":10,"weight":10000}'),
	('v_res_tre_chair', 'Chair (White Wooden)', 400, 1, 'chair', 1, 1, NULL, NULL),
	('v_res_tre_fridge', 'Fridge (Retro)', 7800, 2, 'kitchen', 0, 1, 'storage', '{"weight":8000,"slots":8}'),
	('v_res_tre_lightfan', 'Ceiling Fan (Wooden)', 800, 2, 'light', 1, 1, NULL, NULL),
	('v_res_tt_bed', 'Bed (Simple, Plaid)', 1200, 3, 'bed', 0, 1, NULL, NULL),
	('v_res_tt_bowlpile02', 'Stack of Plates', 40, 1, 'kitchen', 1, 1, NULL, NULL),
	('v_res_vacuum', 'Vacuum Cleaner (Upright)', 1250, 1, 'electronic', 0, 1, NULL, NULL),
	('v_ret_gc_chair03', 'Office Chair (Black Leather)', 800, 2, 'chair', 1, 1, NULL, NULL),
	('v_ret_gc_shred', 'Shredder (Office)', 480, 1, 'electronic', 0, 1, NULL, NULL),
	('v_ret_mirror', 'Wall Mirror (Gold Frame)', 300, 1, 'decorations', 0, 1, NULL, NULL),
	('v_ret_ps_flowers_01', 'Flowers in Vase (Yellow)', 550, 2, 'plant', 1, 1, NULL, NULL),
	('v_ret_ps_flowers_02', 'Flowers in Vase (Pink)', 500, 2, 'plant', 1, 1, NULL, NULL),
	('v_ret_ta_paproll', 'Toilet Paper Roll (Dark Texture)', 15, 1, 'decorations', 1, 1, NULL, NULL),
	('xm_lab_chairarm_03', 'Office Chair (Wood Frame)', 550, 2, 'chair', 1, 1, NULL, NULL),
	('xm_prop_lab_desk_02', 'Modern Desk (Black&Wooden)', 3600, 3, 'table', 1, 1, NULL, NULL),
	('zprop_bin_01a_old', 'Classic Bin (Mesh)', 280, 2, 'outdoor', 1, 0, NULL, NULL);

-- Dumping structure for table esse.items
CREATE TABLE IF NOT EXISTS `items` (
  `name` varchar(50) NOT NULL,
  `label` varchar(255) NOT NULL,
  `limit` int(11) NOT NULL DEFAULT -1,
  `rare` int(11) NOT NULL DEFAULT 0,
  `can_remove` int(11) NOT NULL DEFAULT 1,
  `kg` decimal(20,6) DEFAULT 1.000000,
  `desc` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;

-- Dumping data for table esse.items: ~305 rows (approximately)
INSERT INTO `items` (`name`, `label`, `limit`, `rare`, `can_remove`, `kg`, `desc`) VALUES
	('bandage', 'Bandage', 20, 0, 1, 1.000000, NULL),
	('medikit', 'Medikit', 25, 0, 1, 2.000000, NULL),
	('gazbottle', 'Ghooti gaz', 11, 0, 1, 1.000000, NULL),
	('fixtool', 'Abzar e tamir', 6, 0, 1, 1.000000, NULL),
	('carotool', 'Abzar e badane', 4, 0, 1, 1.000000, NULL),
	('fixkit', 'Kit Tamir', 5, 0, 1, 1.000000, NULL),
	('bread', 'Noon', 20, 0, 1, 0.500000, NULL),
	('water', 'Ab', 15, 0, 1, 0.500000, NULL),
	('cannabis', 'Hashish', 50, 0, 1, 1.000000, NULL),
	('marijuana', 'Marijuana', 250, 0, 1, 1.000000, NULL),
	('coca', 'Tokhm Kokayin', 150, 0, 1, 1.000000, NULL),
	('cocaine', 'Kokayin', 100, 0, 1, 1.000000, NULL),
	('ephedra', 'Ephedra', 25, 0, 1, 1.000000, NULL),
	('ephedrine', 'Ephedrine', 25, 0, 1, 1.000000, NULL),
	('poppy', 'KhashKhaash', 100, 0, 1, 1.000000, NULL),
	('opium', 'Teryak', 100, 0, 1, 1.000000, NULL),
	('meth', 'Shishe', 100, 0, 1, 1.000000, NULL),
	('heroine', 'Heroine', 10, 0, 1, 1.000000, NULL),
	('beer', 'Beer', 2, 0, 1, 1.000000, NULL),
	('tequila', 'Tequila', 10, 0, 1, 1.000000, NULL),
	('vodka', 'Vodka', 6, 0, 1, 1.000000, NULL),
	('crack', 'Crack', 25, 0, 1, 1.000000, NULL),
	('drugtest', 'Test Mavad', 10, 0, 1, 1.000000, NULL),
	('breathalyzer', 'Test Alchol', 10, 0, 1, 1.000000, NULL),
	('fakepee', 'Fake Pee', 5, 0, 1, 1.000000, NULL),
	('pcp', 'PCP', 25, 0, 1, 1.000000, NULL),
	('dabs', 'Dabs', 50, 0, 1, 1.000000, NULL),
	('painkiller', 'Painkiller', 10, 0, 1, 1.000000, NULL),
	('narcan', 'Narcan', 10, 0, 1, 1.000000, NULL),
	('gps', 'GPS', 1, 0, 1, 1.000000, NULL),
	('cocacola', 'Coca Cola', 5, 0, 1, 0.600000, NULL),
	('fanta', 'Fanta', 5, 0, 1, 1.000000, NULL),
	('sprite', 'Sprite', 5, 0, 1, 1.000000, NULL),
	('loka', 'Abmive', -1, 0, 1, 1.000000, NULL),
	('cheesebows', 'Snack', -1, 0, 1, 1.000000, NULL),
	('chips', 'Chips', 5, 0, 1, 1.000000, NULL),
	('marabou', 'Shokolat', 5, 0, 1, 1.000000, NULL),
	('pizza', 'Pitza', 8, 0, 1, 1.000000, NULL),
	('burger', 'Burger', 2, 0, 1, 1.000000, NULL),
	('macka', 'Sandwitch', 5, 0, 1, 1.000000, NULL),
	('cigarett', 'Cigar', 2, 0, 1, 1.000000, NULL),
	('lighter', 'Fandak', 1, 0, 1, 1.000000, NULL),
	('lotteryticket', 'Blit Bakht Azmayi', -1, 0, 1, 1.000000, NULL),
	('alive_chicken', 'Morgh zende', 20, 0, 1, 1.000000, NULL),
	('slaughtered_chicken', 'Morgh', 20, 0, 1, 1.000000, NULL),
	('packaged_chicken', 'Morgh baste bandi shode', 100, 0, 1, 1.000000, NULL),
	('fish', 'Mahi', 100, 0, 1, 1.000000, NULL),
	('stone', 'Sang', 10, 0, 1, 1.000000, NULL),
	('washed_stone', 'Sange boresh khorde', 30, 0, 1, 1.000000, NULL),
	('copper', 'Mes', 50, 0, 1, 1.000000, NULL),
	('iron', 'Ahan', 15, 0, 1, 1.000000, NULL),
	('gold', 'Tala', 15, 0, 1, 1.000000, NULL),
	('diamond', 'Diamond', 5, 0, 1, 1.000000, NULL),
	('wood', 'Choob', 150, 0, 1, 1.000000, NULL),
	('cutted_wood', 'Choobe boresh khorde', 20, 0, 1, 1.000000, NULL),
	('packaged_plank', 'Choobe baste bandi shode', 100, 0, 1, 1.000000, NULL),
	('petrol', 'Benzin', 24, 0, 1, 1.000000, NULL),
	('petrol_raffin', 'Rafin', 24, 0, 1, 1.000000, NULL),
	('essence', 'Asans', 24, 0, 1, 1.000000, NULL),
	('wool', 'Pashm', 40, 0, 1, 1.000000, NULL),
	('fabric', 'Parche', 80, 0, 1, 1.000000, NULL),
	('clothe', 'Lebas', 40, 0, 1, 1.000000, NULL),
	('phone', 'Goshi', 1, 0, 1, 1.200000, NULL),
	('blowtorch', 'Blowtorch', 3, 0, 1, 6.000000, NULL),
	('capsul', 'Capsul', 3, 0, 1, 1.000000, NULL),
	('lockpick', 'Lock Pick', 2, 0, 1, 1.000000, NULL),
	('mattezakhim', 'Matte Zakhim', 3, 0, 1, 1.000000, NULL),
	('carokit', 'Kit e badane', 3, 0, 1, 1.000000, NULL),
	('yusuf', 'Skin Talaee', 1, 0, 1, 1.000000, NULL),
	('grip', 'Grip', 3, 0, 1, 1.000000, NULL),
	('flashlight', 'FlashLight', 3, 0, 1, 1.000000, NULL),
	('silencer', 'Silencer', 3, 0, 1, 1.000000, NULL),
	('clip', 'Kheshab', 6, 0, 1, 1.500000, NULL),
	('bag', 'Bag', 1, 0, 1, 1.000000, NULL),
	('blank_plate', 'Blank License Plate', -1, 0, 1, 1.000000, NULL),
	('jewels', 'Javaher', 250, 0, 1, 1.000000, NULL),
	('c4_bank', 'Bombe C4', 1, 0, 1, 1.000000, NULL),
	('rasperry', 'Abzare Hack ', 1, 0, 1, 1.000000, NULL),
	('jager', 'Jager', 5, 0, 1, 1.000000, NULL),
	('rhum', 'Rhum', 5, 0, 1, 1.000000, NULL),
	('whisky', 'Whisky', 2, 0, 1, 1.000000, NULL),
	('tequila', 'Tequila', 5, 0, 1, 1.000000, NULL),
	('martini', 'Martini blanc', 5, 0, 1, 1.000000, NULL),
	('soda', 'Soda', 5, 0, 1, 1.000000, NULL),
	('jusfruit', 'Jus de fruits', 5, 0, 1, 1.000000, NULL),
	('icetea', 'Ice Tea', 5, 0, 1, 1.000000, NULL),
	('energy', 'Energy Drink', 5, 0, 1, 1.000000, NULL),
	('drpepper', 'Dr. Pepper', 5, 0, 1, 1.000000, NULL),
	('limonade', 'Limonade', 5, 0, 1, 1.000000, NULL),
	('bolcacahuetes', 'Bol de cacahuÃƒÆ’Ã†â€™Ãƒâ€ Ã¢â‚¬â„¢ÃƒÆ’Ã¢â‚¬Â ÃƒÂ¢Ã¢â€šÂ¬Ã¢â€žÂ¢ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã‚Â ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â‚¬Å¡Ã‚Â¬ÃƒÂ¢Ã¢â‚¬Å¾Ã‚Â¢ÃƒÆ’Ã†â€™Ãƒâ€ Ã¢â‚¬â„¢ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â‚¬Å¡Ã‚Â¬Ãƒâ€šÃ‚Â ÃƒÆ’Ã†â€™Ãƒâ€šÃ‚Â¢ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡Ãƒâ€šÃ‚Â¬ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¾Ãƒ', 5, 0, 1, 1.000000, NULL),
	('bolnoixcajou', 'Bol de noix de cajou', 5, 0, 1, 1.000000, NULL),
	('bolpistache', 'Bol de pistaches', 5, 0, 1, 1.000000, NULL),
	('bolchips', 'Bol de chips', 5, 0, 1, 1.000000, NULL),
	('saucisson', 'Saucisson', 5, 0, 1, 1.000000, NULL),
	('grapperaisin', 'Grappe de raisin', 5, 0, 1, 1.000000, NULL),
	('jagerbomb', 'jagerbomb', 5, 0, 1, 1.000000, NULL),
	('golem', 'Golem', 5, 0, 1, 1.000000, NULL),
	('whiskycoca', 'Whisky-coca', 5, 0, 1, 1.000000, NULL),
	('vodkaenergy', 'Vodka-energy', 5, 0, 1, 1.000000, NULL),
	('drill', 'Drill', 1, 0, 1, 1.000000, NULL),
	('thermite', 'Bomb Thermite', 5, 0, 1, 1.000000, NULL),
	('lokalizator', 'GPS barai tagib mashin', 1, 0, 1, 1.000000, NULL),
	('gym_membership', 'Karte ozviat', -1, 0, 1, 1.000000, NULL),
	('lokalizator', 'GPS barai tagib mashin', 1, 0, 1, 1.000000, NULL),
	('ampol', 'AmpolKhodkoshi', 5, 0, 1, 1.000000, NULL),
	('contract', 'sanad', 5, 0, 1, 1.000000, NULL),
	('bitcoinitem', 'Bitcoin', 50, 0, 1, 1.000000, NULL),
	('scope', 'Scope', 2, 0, 1, 1.000000, NULL),
	('radblack', 'RadBlack', 1, 0, 1, 1.000000, NULL),
	('mokamelhp', 'mokamelhp', 1, 0, 1, 1.000000, NULL),
	('tintgreen', 'skin sabz', 2, 0, 1, 1.000000, NULL),
	('tintgold', 'skin talayi', 2, 0, 1, 1.000000, NULL),
	('tintpink', 'skin sorati', 2, 0, 1, 1.000000, NULL),
	('tintcream', 'skin cream', 2, 0, 1, 1.000000, NULL),
	('tintblack', 'skin black', 2, 0, 1, 1.000000, NULL),
	('tintorange', 'skin narenji', 2, 0, 1, 1.000000, NULL),
	('tintplat', 'skin plat', 2, 0, 1, 1.000000, NULL),
	('shisha', 'Shisha', 1, 0, 1, 1.000000, NULL),
	('weed_seed', 'Bazr', 50, 0, 1, 1.000000, NULL),
	('notepad', 'Notepad', 5, 0, 1, 1.000000, NULL),
	('ice_tea', 'Ice Tea', 2, 0, 1, 1.000000, NULL),
	('mohito', 'Mohito', 2, 0, 1, 1.000000, NULL),
	('gheyme', 'Gheyme', 2, 0, 1, 1.000000, NULL),
	('ghorme', 'Ghorme', 2, 0, 1, 1.000000, NULL),
	('w', 'Kabab', 2, 0, 1, 1.000000, NULL),
	('sib_zamini', 'Sib_zamini', 2, 0, 1, 1.000000, NULL),
	('shake_shokolat', 'Shake_shokolat', 2, 0, 1, 1.000000, NULL),
	('doogh_abali', 'Doogh_abali', 2, 0, 1, 1.000000, NULL),
	('nooshabe', 'Nooshabe', 2, 0, 1, 1.000000, NULL),
	('doogh_alis', 'Doogh_alis', 2, 0, 1, 1.000000, NULL),
	('ice_cappucino', 'Ice_cappucino', 2, 0, 1, 1.000000, NULL),
	('ice_tea', 'Ice Tea', 2, 0, 1, 1.000000, NULL),
	('mohito', 'Mohito', 2, 0, 1, 1.000000, NULL),
	('gheyme', 'Gheyme', 2, 0, 1, 1.000000, NULL),
	('kabab', 'Kabab', 2, 0, 1, 1.000000, NULL),
	('sib_zamini', 'Sib_zamini', 2, 0, 1, 1.000000, NULL),
	('shake_shokolat', 'Shake_shokolat', 2, 0, 1, 1.000000, NULL),
	('doogh_abali', 'Doogh_abali', 2, 0, 1, 1.000000, NULL),
	('nooshabe', 'Nooshabe', 2, 0, 1, 1.000000, NULL),
	('doogh_alis', 'Doogh_alis', 2, 0, 1, 1.000000, NULL),
	('ice_cappucino', 'Ice_cappucino', 2, 0, 1, 1.000000, NULL),
	('ice_tea', 'Ice Tea', 2, 0, 1, 1.000000, NULL),
	('milk', 'Shir', 100, 0, 1, 1.000000, NULL),
	('ammonia', 'Amoniaco', 200, 0, 1, 1.000000, NULL),
	('labcard', 'Tarjeta de Acceso', 200, 0, 1, 1.000000, NULL),
	('sacid', 'Benzoato de Sodio', 200, 0, 1, 1.000000, NULL),
	('weed', 'Shahdane', 50, 0, 1, 1.000000, NULL),
	('packagedweed', 'Mariguana Baste Bandi Shode', 200, 0, 1, 1.000000, NULL),
	('packagedmeth', 'Shishe Daste Bandi Shode', 200, 0, 1, 1.000000, NULL),
	('packagedcoca', 'Cocaina Daste Bandi Shode', 200, 0, 1, 1.000000, NULL),
	('sorted_money', 'Dinero Cortado', 200, 0, 1, 1.000000, NULL),
	('radio', 'Radio', 2, 0, 1, 1.500000, NULL),
	('kheshabmm', '9mm', 6, 0, 1, 1.000000, NULL),
	('kheshabacp', '45acp', 6, 0, 1, 1.000000, NULL),
	('kheshabrifle', '7.62mm', 6, 0, 1, 1.000000, NULL),
	('kheshabsniper', '300magnum', 6, 0, 1, 1.000000, NULL),
	('leather_deer_bad', 'Charme Aho ( Bad )', 500, 0, 1, 1.000000, NULL),
	('leather_deer_good', 'Charme Aho ( Khob )', 500, 0, 1, 1.000000, NULL),
	('leather_deer_perfect', 'Charme Aho ( Awli )', 500, 0, 1, 1.000000, NULL),
	('leather_boar_bad', 'Charme Gorbe ( Bad )', 500, 0, 1, 1.000000, NULL),
	('leather_boar_good', 'Charme Gorbe ( Khob )', 500, 0, 1, 1.000000, NULL),
	('leather_boar_perfect', 'Charme Gorbe ( Awli )', 500, 0, 1, 1.000000, NULL),
	('leather_mlion_bad', 'Charme Sosk ( Bad )', 500, 0, 1, 1.000000, NULL),
	('leather_mlion_good', 'Charme Sosk ( Khob )', 500, 0, 1, 1.000000, NULL),
	('leather_mlion_perfect', 'Charme Sosk ( Awli )', 500, 0, 1, 1.000000, NULL),
	('leather_coyote_bad', 'Charme Gorg ( Bad )', 500, 0, 1, 1.000000, NULL),
	('leather_coyote_good', 'Charme Gorg ( Khob )', 500, 0, 1, 1.000000, NULL),
	('leather_coyote_perfect', 'Charme Gorg ( Awli )', 500, 0, 1, 1.000000, NULL),
	('leather_rabbit_bad', 'Charme Khargosh ( Bad )', 500, 0, 1, 1.000000, NULL),
	('leather_rabbit_good', 'Charme Khargosh ( Khob )', 500, 0, 1, 1.000000, NULL),
	('leather_rabbit_perfect', 'Charme Khargosh ( Awli )', 500, 0, 1, 1.000000, NULL),
	('leather_cormorant_bad', 'Poste Parande ( Bad )', 500, 0, 1, 1.000000, NULL),
	('leather_cormorant_good', 'Poste Parande ( Khob )', 500, 0, 1, 1.000000, NULL),
	('leather_cormorant_perfect', 'Poste Parande ( Awli )', 500, 0, 1, 1.000000, NULL),
	('deer_horn', 'Shakh Gavazn', 500, 0, 1, 1.000000, NULL),
	('animal_bait', 'Tomeye Heyvanat', 500, 0, 1, 1.000000, NULL),
	('cookedMeat', 'Goshte Pokhte', 500, 0, 1, 1.000000, NULL),
	('meat', 'Gosht', 500, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_bad', 'Poste Oghab ( Bad )', 500, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_good', 'Poste Oghab ( Khob )', 500, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_perfect', 'Poste Oghab ( Awli )', 500, 0, 1, 1.000000, NULL),
	('armor', 'Armor', 1, 0, 1, 1.000000, NULL),
	('coal', 'Zoghal', 20, 0, 1, 1.000000, NULL),
	('chicken_burger', 'Chicken Burger', 2, 0, 1, 1.000000, NULL),
	('hamburger', 'Hamberger', 2, 0, 1, 1.000000, NULL),
	('vegan_burger', 'Vegan Burger', 2, 0, 1, 1.000000, NULL),
	('american_burger', 'American Burger', 2, 0, 1, 1.000000, NULL),
	('small_burger', 'Small Burger', 2, 0, 1, 1.000000, NULL),
	('panbe', 'Gole Panbe', 100, 0, 1, 1.000000, NULL),
	('panbee', 'Panbe', 100, 0, 1, 1.000000, NULL),
	('moz', 'Moz', 5, 0, 1, 1.000000, NULL),
	('apple', 'Sib', 5, 0, 1, 1.000000, NULL),
	('porteghal', 'Porteghal', 5, 0, 1, 1.000000, NULL),
	('sodiom', 'sodiom', 200, 0, 1, 1.000000, NULL),
	('amoniac', 'amoniac', 100, 0, 1, 1.000000, NULL),
	('handcuff', 'DastBand', 5, 0, 1, 1.200000, NULL),
	('handcuffkey', 'Kelid Dastband', 2, 0, 1, 0.500000, NULL),
	('desomorphine', 'desomorphine', 2, 0, 1, 1.000000, NULL),
	('ecstasy', 'ecstasy', 2, 0, 1, 1.000000, NULL),
	('mushroom', 'Mushroom', 15, 0, 1, 1.000000, NULL),
	('lsdd', 'LSD', 2, 0, 1, 1.000000, NULL),
	('accesscard', 'Access Card', 3, 0, 1, 1.000000, NULL),
	('tyre', 'Charkh Mashin', 30, 0, 1, 1.000000, NULL),
	('door', 'Dar Mashin', 30, 0, 1, 1.000000, NULL),
	('battery', 'Battery', 2, 0, 1, 1.000000, NULL),
	('muffler', 'Muffler', 2, 0, 1, 1.000000, NULL),
	('hood', 'Hood', 2, 0, 1, 1.000000, NULL),
	('trunk', 'Trunk', 2, 0, 1, 1.000000, NULL),
	('doors', 'Doors', 2, 0, 1, 1.000000, NULL),
	('engine', 'Engine', 2, 0, 1, 1.000000, NULL),
	('waterpump', 'Water Pump', 2, 0, 1, 1.000000, NULL),
	('oilpump', 'Oil Pump', 2, 0, 1, 1.000000, NULL),
	('speakers', 'Speakers', 6, 0, 1, 1.000000, NULL),
	('rims', 'Rims', 4, 0, 1, 1.000000, NULL),
	('subwoofer', 'Subwoofer', 3, 0, 1, 1.000000, NULL),
	('steeringwheel', 'Steering Wheel', 5, 0, 1, 1.000000, NULL),
	('xp', 'XP', -1, 0, 0, 1.000000, NULL),
	('carfullup', 'Vehicle Full Upgrade', 1, 0, 1, 1.000000, NULL),
	('casino_chips', 'Casino Chips', 50000, 0, 1, 1.000000, NULL),
	('energy', 'Energy', 3, 0, 1, 1.000000, NULL),
	('ice', 'ice', 2, 0, 1, 1.000000, NULL),
	('gunchest', 'Cheste Guns', 1, 0, 1, 1.000000, NULL),
	('drugchest', 'Cheste Drugs', 1, 0, 1, 1.000000, NULL),
	('dirtymoney', 'Pol Kasif', -1, 0, 1, 1.000000, NULL),
	('silver', 'Silver Coins', -1, 0, 1, 1.000000, NULL),
	('hammer', 'Hammer', -1, 0, 1, 1.000000, NULL),
	('minichest', 'Mini Chest', -1, 0, 1, 1.000000, NULL),
	('goldsilver', 'Gold Coins', -1, 0, 1, 1.000000, NULL),
	('coral', 'Coral', -1, 0, 1, 1.000000, NULL),
	('silver', 'Silver Coins', -1, 0, 1, 1.000000, NULL),
	('oxygen_mask', 'Oxygen Mask', -1, 0, 1, 1.000000, NULL),
	('hammer', 'Hammer', -1, 0, 1, 1.000000, NULL),
	('minichest', 'Mini Chest', -1, 0, 1, 1.000000, NULL),
	('goldsilver', 'Gold Coins', -1, 0, 1, 1.000000, NULL),
	('coral', 'Coral', -1, 0, 1, 1.000000, NULL),
	('hammer', 'Chakosh', -1, 0, 1, 1.000000, NULL),
	('eclip', 'Kheshab Ezafe', 1, 0, 1, 1.000000, NULL),
	('boombox', 'BoomBox', 1, 0, 1, 1.000000, NULL),
	('headbag', 'Gooni', 1, 0, 1, 1.000000, NULL),
	('lsd', 'LSD', 1, 0, 1, 1.000000, NULL),
	('kheshabmk2', 'Kheshab Mk2', 6, 0, 1, 1.000000, NULL),
	('araghsagi', 'Aragh Sagi', 6, 0, 1, 1.000000, NULL),
	('lazania', 'Lazania', 6, 0, 1, 1.000000, NULL),
	('morfin', 'Morfin', 10, 0, 1, 1.000000, NULL),
	('tokhmsharbati', 'Tokhme Sharbati', 6, 0, 1, 1.000000, NULL),
	('omlet', 'Omlet', 6, 0, 1, 1.000000, NULL),
	('propranol', 'Propranol', 6, 0, 1, 1.000000, NULL),
	('multivitamin', 'Multivitamin', 6, 0, 1, 1.000000, NULL),
	('leather_deer_bad', 'Bad deer leather', 1, 0, 1, 1.000000, NULL),
	('leather_deer_good', 'Good deer leather', 1, 0, 1, 1.000000, NULL),
	('leather_deer_perfect', 'Perfect deer leather', 1, 0, 1, 1.000000, NULL),
	('leather_boar_bad', 'Bad boar leather', 1, 0, 1, 1.000000, NULL),
	('leather_boar_good', 'Good boar leather', 1, 0, 1, 1.000000, NULL),
	('leather_boar_perfect', 'Perfect boar leather', 1, 0, 1, 1.000000, NULL),
	('leather_mlion_bad', 'Bad mountain lion leather', 1, 0, 1, 1.000000, NULL),
	('leather_mlion_good', 'Good mountain lion leather', 1, 0, 1, 1.000000, NULL),
	('leather_mlion_perfect', 'Perfect mountain lion leather', 1, 0, 1, 1.000000, NULL),
	('leather_coyote_bad', 'Bad coyote leather', 1, 0, 1, 1.000000, NULL),
	('leather_coyote_good', 'Good coyote leather', 1, 0, 1, 1.000000, NULL),
	('leather_coyote_perfect', 'Perfect coyote leather', 1, 0, 1, 1.000000, NULL),
	('leather_rabbit_bad', 'Bad rabbit leather', 1, 0, 1, 1.000000, NULL),
	('leather_rabbit_good', 'Good rabbit leather', 1, 0, 1, 1.000000, NULL),
	('leather_rabbit_perfect', 'Perfect rabbit leather', 1, 0, 1, 1.000000, NULL),
	('leather_cormorant_bad', 'Bad cormorant leather', 1, 0, 1, 1.000000, NULL),
	('leather_cormorant_good', 'Good cormorant leather', 1, 0, 1, 1.000000, NULL),
	('leather_cormorant_perfect', 'Perfect cormorant leather', 1, 0, 1, 1.000000, NULL),
	('deer_horn', 'Deer Horn', 1, 0, 1, 1.000000, NULL),
	('animal_bait', 'Animal bait', 1, 0, 1, 1.000000, NULL),
	('cookedMeat', 'Cooked Meat', 1, 0, 1, 1.000000, NULL),
	('meat', 'Fresh meat', 1, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_bad', 'Bad chickenhawl leather', 1, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_good', 'Good chickenhawk leather', 1, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_perfect', 'Perfect chickenhawk leather', 1, 0, 1, 1.000000, NULL),
	('leather_deer_bad', 'Bad deer leather', 1, 0, 1, 1.000000, NULL),
	('leather_deer_good', 'Good deer leather', 1, 0, 1, 1.000000, NULL),
	('leather_deer_perfect', 'Perfect deer leather', 1, 0, 1, 1.000000, NULL),
	('leather_boar_bad', 'Bad boar leather', 1, 0, 1, 1.000000, NULL),
	('leather_boar_good', 'Good boar leather', 1, 0, 1, 1.000000, NULL),
	('leather_boar_perfect', 'Perfect boar leather', 1, 0, 1, 1.000000, NULL),
	('leather_mlion_bad', 'Bad mountain lion leather', 1, 0, 1, 1.000000, NULL),
	('leather_mlion_good', 'Good mountain lion leather', 1, 0, 1, 1.000000, NULL),
	('leather_mlion_perfect', 'Perfect mountain lion leather', 1, 0, 1, 1.000000, NULL),
	('leather_coyote_bad', 'Bad coyote leather', 1, 0, 1, 1.000000, NULL),
	('leather_coyote_good', 'Good coyote leather', 1, 0, 1, 1.000000, NULL),
	('leather_coyote_perfect', 'Perfect coyote leather', 1, 0, 1, 1.000000, NULL),
	('leather_rabbit_bad', 'Bad rabbit leather', 1, 0, 1, 1.000000, NULL),
	('leather_rabbit_good', 'Good rabbit leather', 1, 0, 1, 1.000000, NULL),
	('leather_rabbit_perfect', 'Perfect rabbit leather', 1, 0, 1, 1.000000, NULL),
	('leather_cormorant_bad', 'Bad cormorant leather', 1, 0, 1, 1.000000, NULL),
	('leather_cormorant_good', 'Good cormorant leather', 1, 0, 1, 1.000000, NULL),
	('leather_cormorant_perfect', 'Perfect cormorant leather', 1, 0, 1, 1.000000, NULL),
	('deer_horn', 'Deer Horn', 1, 0, 1, 1.000000, NULL),
	('animal_bait', 'Animal bait', 1, 0, 1, 1.000000, NULL),
	('cookedMeat', 'Cooked Meat', 1, 0, 1, 1.000000, NULL),
	('meat', 'Fresh meat', 1, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_bad', 'Bad chickenhawl leather', 1, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_good', 'Good chickenhawk leather', 1, 0, 1, 1.000000, NULL),
	('leather_chickenhawk_perfect', 'Perfect chickenhawk leather', 1, 0, 1, 1.000000, NULL),
	('sim_card', 'Sim Card', -1, 0, 1, 1.000000, NULL),
	('idcard', 'ID Card', 1, 1, 1, 0.100000, NULL),
	('clipx', 'kheshab x2', -1, 0, 1, 1.000000, NULL),
	('bank_card', 'Card Banki', 1, 0, 1, 0.100000, NULL),
	('chargingcable', 'Kabel Charge', 1, 0, 1, 1.000000, NULL),
	('iron_piece', 'Khorde Ahan', 25, 0, 1, 1.000000, NULL),
	('gold_piece', 'khorde Tala', 25, 0, 1, 1.000000, NULL);

-- Dumping structure for table esse.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `name` varchar(50) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `whitelisted` tinyint(1) NOT NULL DEFAULT 0,
  `expire_time` datetime DEFAULT NULL,
  `vehicles` longtext DEFAULT '[]',
  `heli` longtext DEFAULT '[]',
  PRIMARY KEY (`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.jobs: ~31 rows (approximately)
INSERT INTO `jobs` (`name`, `label`, `whitelisted`, `expire_time`, `vehicles`, `heli`) VALUES
	('ambulance', 'Ambulance', 1, NULL, '[{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"46WNJ467","modSideSkirt":-1,"modEngine":3,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1230579450,"color2":134,"fuelLevel":28.9,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modRoof":-1,"pearlescentColor":156,"tyreSmokeColor":[255,255,255],"wheels":6,"modAPlate":-1,"Ccolor2":false,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"modGrille":-1,"livery":0,"modXenon":false,"windowTint":1,"wheelColor":156,"extras":{"1":true,"2":false,"3":false},"modOrnaments":-1,"modTrimA":-1,"modRightFender":-1,"dirtLevel":0.0,"modTrimB":-1,"modArmor":4},"label":"BMW KM1000"},{"data":{"modHorns":-1,"engineHealth":946.2,"plate":"48HQV981","modSideSkirt":-1,"modEngine":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1468262987,"color2":0,"fuelLevel":40.6,"modSeats":-1,"bodyHealth":986.2,"modSuspension":-1,"modFrontWheels":-1,"color1":111,"modArmor":-1,"modTrimB":-1,"tyreSmokeColor":[255,255,255],"wheels":3,"modAPlate":-1,"modRightFender":-1,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"modGrille":-1,"modRoof":-1,"modXenon":false,"windowTint":1,"wheelColor":0,"extras":{"3":false,"2":false},"modDoorSpeaker":-1,"modTrimA":-1,"Ccolor2":false,"dirtLevel":5.0,"pearlescentColor":0,"livery":-1},"label":"Virgilio"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"23EPT660","modSideSkirt":-1,"modEngine":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1134744007,"color2":111,"fuelLevel":54.3,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":111,"modRoof":-1,"pearlescentColor":0,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"Ccolor2":false,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"modGrille":-1,"modTrimA":-1,"modXenon":false,"livery":1,"wheelColor":156,"extras":{"11":false,"6":true,"7":false,"8":false},"modOrnaments":-1,"windowTint":-1,"modRightFender":-1,"dirtLevel":8.0,"modTrunk":-1,"modArmor":-1},"label":"Ambulance 2"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"21QEP236","modSideSkirt":-1,"modEngine":3,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1933959130,"color2":134,"fuelLevel":69.9,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modRoof":-1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"modRightFender":-1,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"livery":4,"windowTint":1,"modXenon":false,"modTrunk":-1,"wheelColor":156,"extras":{"1":false,"3":true,"4":false},"modOrnaments":-1,"modTrimA":-1,"modWindows":-1,"dirtLevel":1.0,"pearlescentColor":156,"modArmor":4},"label":"Urus"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"20KME531","modSideSkirt":-1,"modEngine":3,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"pearlescentColor":112,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1171614426,"color2":28,"fuelLevel":28.9,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":112,"modTrimA":-1,"modEngineBlock":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"modRightFender":-1,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"modGrille":-1,"modRoof":-1,"modXenon":false,"livery":0,"wheelColor":156,"extras":{"1":false},"modOrnaments":-1,"windowTint":1,"Ccolor2":false,"dirtLevel":1.0,"modTrimB":-1,"modArmor":4},"label":"Ambulance"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1953971833,"color2":134,"fuelLevel":47.3,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"plate":"65UJO534","livery":7,"tyreSmokeColor":[255,255,255],"dirtLevel":5.0,"extras":{"5":true,"6":true,"3":true,"4":true,"1":true,"2":true,"7":true,"9":false},"modRightFender":-1,"modFrontBumper":-1,"modSeats":-1,"modSmokeEnabled":false,"modGrille":-1,"modEngine":-1,"modXenon":false,"modTrimA":-1,"wheelColor":156,"modAPlate":-1,"modDoorSpeaker":-1,"windowTint":-1,"Ccolor2":false,"wheels":0,"modEngineBlock":-1,"modTrunk":-1},"label":"fchal"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1888892171,"color2":134,"fuelLevel":72.6,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modEngine":-1,"modTrimA":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":3.0,"modAPlate":-1,"Ccolor2":false,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"modTank":-1,"modTrimB":-1,"modXenon":false,"pearlescentColor":156,"wheelColor":156,"extras":{"2":false,"3":true,"4":false},"modOrnaments":-1,"windowTint":-1,"modWindows":-1,"wheels":0,"livery":1,"plate":"29ZWI198"},"label":"POLDUBS"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1150262759,"color2":80,"fuelLevel":61.5,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":32,"modTrimB":-1,"pearlescentColor":0,"tyreSmokeColor":[255,255,255],"dirtLevel":5.0,"extras":{"5":true,"2":true,"1":true,"4":true},"modWindows":-1,"modFrontBumper":-1,"modSeats":-1,"modSmokeEnabled":false,"livery":2,"modGrille":-1,"modXenon":false,"modAPlate":-1,"wheelColor":16,"modDoorSpeaker":-1,"modRightFender":-1,"windowTint":-1,"plate":"65CPD018","wheels":0,"modTrimA":-1,"modEngine":-1},"label":"sunsetfbi"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"livery":4,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1340458072,"color2":134,"fuelLevel":78.8,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modAerials":-1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":1.0,"modAPlate":-1,"modTransmission":-1,"modRightFender":-1,"Ccolor2":false,"modOrnaments":-1,"plate":"84LGE829","modTank":-1,"modXenon":false,"extras":{"3":true,"1":false,"9":false,"7":false,"8":false},"wheelColor":156,"modTrimA":-1,"modEngine":-1,"windowTint":-1,"modBackWheels":-1,"wheels":0,"pearlescentColor":156,"modTrimB":-1},"label":"pdd"}]', '[{"data":{"livery":3,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"modEngineBlock":-1,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"86KPE511","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modTrimB":-1,"modSpeakers":-1,"modSmokeEnabled":false,"model":198223837,"modPlateHolder":-1,"modWindows":-1,"modArchCover":-1,"modSpoilers":-1,"modStruts":-1,"neonEnabled":[false,false,false,false],"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":9.0,"Ccolor2":false,"color2":134,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"1":true,"2":true,"7":true},"modTransmission":2,"modTank":-1,"modEngine":3,"modExhaust":-1,"modGrille":-1,"engineHealth":1000.0,"windowTint":1,"color1":134,"modRightFender":-1,"modHood":-1,"plateIndex":4,"modRoof":-1,"modLivery":-1,"Ccolor1":false,"modFender":-1,"wheelColor":0,"pearlescentColor":134,"modAPlate":-1,"modVanityPlate":-1,"fuelLevel":41.7,"modFrame":-1,"modHydrolic":-1,"modDoorSpeaker":-1},"label":"buzzard"}]'),
	('army', 'Army', 1, NULL, '[{"label":"FChal","data":{"modWindows":-1,"modLivery":-1,"color1":134,"modAerials":-1,"modShifterLeavers":-1,"modDashboard":-1,"dirtLevel":3.0,"Ccolor2":false,"modTurbo":1,"Ccolor1":false,"modEngine":3,"bodyHealth":1000.0,"modSmokeEnabled":false,"modDial":-1,"modTank":-1,"modSpoilers":-1,"modTrimA":-1,"neonColor":[255,0,255],"modBackWheels":-1,"modFrame":-1,"neonEnabled":[false,false,false,false],"wheels":0,"modGrille":-1,"modEngineBlock":-1,"fuelLevel":22.7,"modArmor":4,"modSideSkirt":-1,"modSteeringWheel":-1,"extras":{"3":true,"2":true,"9":false,"1":true,"7":true,"6":true,"5":true,"4":true},"modRoof":-1,"modSeats":-1,"plate":"26XHI320","modBrakes":2,"windowTint":1,"modAPlate":-1,"tyreSmokeColor":[255,255,255],"modTrunk":-1,"modFrontWheels":-1,"plateIndex":4,"modAirFilter":-1,"modFrontBumper":-1,"modFender":-1,"modXenon":false,"modTransmission":2,"modArchCover":-1,"modStruts":-1,"color2":134,"modVanityPlate":-1,"xenonColor":255,"modHorns":-1,"modExhaust":-1,"pearlescentColor":156,"modOrnaments":-1,"modPlateHolder":-1,"model":-1953971833,"modRightFender":-1,"modSpeakers":-1,"engineHealth":1000.0,"modSuspension":-1,"modTrimB":-1,"modHydrolic":-1,"modHood":-1,"wheelColor":156,"livery":5,"modRearBumper":-1,"modDoorSpeaker":-1}},{"label":"Bezn 6x6","data":{"modWindows":-1,"modLivery":-1,"color1":134,"modAerials":-1,"modShifterLeavers":-1,"modDashboard":-1,"dirtLevel":6.0,"Ccolor2":false,"modTurbo":1,"Ccolor1":false,"modEngine":3,"bodyHealth":1000.0,"modSmokeEnabled":false,"modDial":-1,"modTank":-1,"modFrontWheels":-1,"modTrimA":-1,"neonColor":[255,0,255],"modBackWheels":-1,"modFrame":-1,"neonEnabled":[false,false,false,false],"pearlescentColor":156,"modGrille":-1,"modEngineBlock":-1,"fuelLevel":65.0,"modArmor":4,"modSideSkirt":-1,"modSteeringWheel":-1,"extras":{"3":true,"2":true,"4":true},"modRoof":-1,"modSeats":-1,"plate":"62QBV748","modBrakes":2,"windowTint":1,"modAPlate":-1,"tyreSmokeColor":[255,255,255],"wheelColor":156,"modTransmission":2,"plateIndex":4,"modRearBumper":-1,"modFrontBumper":-1,"modFender":-1,"xenonColor":255,"color2":134,"modAirFilter":-1,"modStruts":-1,"modVanityPlate":-1,"wheels":0,"modHorns":-1,"model":1888892171,"modExhaust":-1,"engineHealth":1000.0,"modOrnaments":-1,"modPlateHolder":-1,"modTrimB":-1,"modRightFender":-1,"modSpeakers":-1,"modXenon":false,"modSuspension":-1,"modTrunk":-1,"livery":8,"modHood":-1,"modHydrolic":-1,"modSpoilers":-1,"modArchCover":-1,"modDoorSpeaker":-1}},{"label":"Urus","data":{"modWindows":-1,"modLivery":-1,"color1":134,"modAerials":-1,"modShifterLeavers":-1,"modDashboard":-1,"dirtLevel":2.0,"Ccolor2":false,"modTurbo":1,"Ccolor1":false,"modEngine":3,"bodyHealth":1000.0,"modSmokeEnabled":false,"modDial":-1,"modTank":-1,"modSpoilers":-1,"modTrimA":-1,"neonColor":[255,0,255],"modBackWheels":-1,"modFrame":-1,"neonEnabled":[false,false,false,false],"wheels":0,"modGrille":-1,"modEngineBlock":-1,"fuelLevel":65.0,"modArmor":4,"modSideSkirt":-1,"modSteeringWheel":-1,"extras":{"3":true,"1":true,"4":true},"modRoof":-1,"modSeats":-1,"plate":"67EYC631","modBrakes":2,"windowTint":1,"modAPlate":-1,"tyreSmokeColor":[255,255,255],"modTrunk":-1,"modHydrolic":-1,"plateIndex":4,"modRearBumper":-1,"modFrontBumper":-1,"modFender":-1,"modAirFilter":-1,"modTransmission":2,"modArchCover":-1,"modStruts":-1,"color2":134,"modVanityPlate":-1,"xenonColor":255,"pearlescentColor":156,"modExhaust":-1,"engineHealth":1000.0,"modOrnaments":-1,"modPlateHolder":-1,"model":-1933959130,"modRightFender":-1,"modSpeakers":-1,"modXenon":false,"modSuspension":-1,"modHorns":-1,"modTrimB":-1,"modHood":-1,"modFrontWheels":-1,"wheelColor":156,"livery":8,"modDoorSpeaker":-1}},{"data":{"modWindows":-1,"modLivery":-1,"color1":152,"modArchCover":-1,"modVanityPlate":-1,"modDashboard":-1,"dirtLevel":10.0,"livery":-1,"modTurbo":false,"Ccolor1":false,"modEngine":-1,"bodyHealth":1000.0,"modSmokeEnabled":false,"modDial":-1,"modTank":-1,"modSpoilers":-1,"modTrimA":-1,"neonColor":[255,0,255],"modBackWheels":-1,"modFrame":-1,"neonEnabled":[false,false,false,false],"pearlescentColor":18,"modGrille":-1,"modEngineBlock":-1,"fuelLevel":59.8,"modArmor":-1,"modSideSkirt":-1,"modSteeringWheel":-1,"extras":[],"modRoof":-1,"modSeats":-1,"plate":"41UPY233","modBrakes":-1,"windowTint":-1,"modTrimB":-1,"tyreSmokeColor":[255,255,255],"wheelColor":152,"model":2071877360,"plateIndex":0,"modHydrolic":-1,"modFrontBumper":-1,"modFender":-1,"Ccolor2":false,"modTransmission":-1,"xenonColor":255,"modAirFilter":-1,"modRearBumper":-1,"modRightFender":-1,"modHorns":-1,"modAPlate":-1,"modExhaust":-1,"modXenon":false,"modSpeakers":-1,"modShifterLeavers":-1,"modAerials":-1,"modStruts":-1,"modOrnaments":-1,"engineHealth":1000.0,"modSuspension":-1,"wheels":3,"color2":152,"modHood":-1,"modFrontWheels":-1,"modTrunk":-1,"modPlateHolder":-1,"modDoorSpeaker":-1},"label":"insurgent"}]', '[]'),
	('bahamas', 'Bahamas', 1, NULL, '[]', '[]'),
	('cafe', 'Cafe', 1, NULL, '[]', '[]'),
	('catcafe', 'Cat Cafe', 0, NULL, '[]', '[]'),
	('fbi', 'FBI', 1, NULL, '[{"data":{"modTransmission":-1,"modXenon":false,"model":-1530607804,"bodyHealth":1000.0,"modEngineBlock":-1,"modSeats":-1,"modArmor":-1,"modBrakes":-1,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":112,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"1":true,"4":true,"3":true,"7":true},"color2":112,"modFrame":-1,"modAirFilter":-1,"wheelColor":0,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"81PZN297","fuelLevel":76.6,"modArchCover":-1,"livery":6,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":7.0,"modLivery":-1,"color1":112,"modSpoilers":-1,"modDashboard":-1,"neonColor":[255,0,255],"modEngine":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modRearBumper":-1,"modGrille":-1,"modFender":-1,"modHood":-1,"modExhaust":-1,"tyreSmokeColor":[255,255,255],"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modSideSkirt":-1,"modVanityPlate":-1,"modAPlate":-1},"label":"pf 1"},{"data":{"modTransmission":2,"modVanityPlate":-1,"model":1888892171,"bodyHealth":1000.0,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"4":true,"3":false,"2":false},"color2":134,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"68FJY810","fuelLevel":75.5,"modArchCover":-1,"livery":5,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":13.0,"modLivery":-1,"color1":134,"modSideSkirt":-1,"modEngine":3,"neonColor":[255,0,255],"modArmor":4,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modRearBumper":-1,"tyreSmokeColor":[255,255,255],"modFender":-1,"modTrunk":-1,"modExhaust":-1,"modXenon":false,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modDashboard":-1,"modGrille":-1,"modAPlate":-1},"label":"poldubs"},{"data":{"modTransmission":2,"modXenon":false,"model":1127131465,"bodyHealth":1000.0,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":3,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"12":true},"color2":1,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"68ILU959","fuelLevel":76.8,"modArchCover":-1,"livery":-1,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"neonColor":[255,0,255],"dirtLevel":11.0,"modExhaust":-1,"color1":1,"modDashboard":-1,"modVanityPlate":-1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"modGrille":-1,"modFender":-1,"modTrunk":-1,"modLivery":-1,"modEngine":3,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modSideSkirt":-1,"modTank":-1,"modAPlate":-1},"label":"FBI"},{"data":{"modTransmission":2,"modXenon":false,"model":-1647941228,"bodyHealth":1000.0,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":3,"wheels":3,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"12":false,"10":true},"tyreSmokeColor":[255,255,255],"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"83RFO052","fuelLevel":58.9,"modArchCover":-1,"livery":-1,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"neonColor":[255,0,255],"dirtLevel":7.0,"modExhaust":-1,"color1":0,"modVanityPlate":-1,"modDashboard":-1,"modTank":-1,"modArmor":4,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"color2":0,"modFender":-1,"modHood":-1,"modLivery":-1,"modSideSkirt":-1,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modEngine":3,"modGrille":-1,"modAPlate":-1},"label":"FBI 2"},{"data":{"modTransmission":2,"modXenon":false,"model":-1953971833,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modArmor":4,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"9":false,"1":true,"7":true,"6":true,"5":true,"4":true,"3":true,"2":true},"modGrille":-1,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"49TII409","fuelLevel":67.9,"modArchCover":-1,"livery":2,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":5.0,"modLivery":-1,"color1":134,"bodyHealth":1000.0,"modDashboard":-1,"modVanityPlate":-1,"modSpoilers":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modRearBumper":-1,"tyreSmokeColor":[255,255,255],"modFender":-1,"modHood":-1,"modExhaust":-1,"modEngine":3,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"neonColor":[255,0,255],"color2":134,"modAPlate":-1},"label":"fcahl"},{"data":{"modTransmission":2,"modXenon":false,"model":129664328,"bodyHealth":1000.0,"modEngineBlock":-1,"modSeats":-1,"modArmor":4,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":0,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"9":false,"8":false,"7":false,"6":true,"1":false,"10":false,"12":false,"11":false,"5":false,"4":false,"3":false,"2":false},"tyreSmokeColor":[255,255,255],"modFrame":-1,"modAirFilter":-1,"wheelColor":0,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"60FEH898","fuelLevel":47.4,"modArchCover":-1,"livery":3,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":6.0,"modExhaust":-1,"color1":0,"modVanityPlate":-1,"modDashboard":-1,"modSideSkirt":-1,"modSpoilers":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"color2":62,"modFender":-1,"modHood":-1,"modLivery":-1,"modEngine":3,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"neonColor":[255,0,255],"modGrille":-1,"modAPlate":-1},"label":"Ford"},{"data":{"modTransmission":2,"modVanityPlate":-1,"model":-1134744007,"bodyHealth":1000.0,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":0,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"11":false,"8":false,"7":false,"6":true},"tyreSmokeColor":[255,255,255],"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"44NNY641","fuelLevel":55.8,"modArchCover":-1,"livery":3,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"neonColor":[255,0,255],"dirtLevel":4.0,"modExhaust":-1,"color1":111,"color2":111,"modSideSkirt":-1,"modArmor":4,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"modGrille":-1,"modFender":-1,"modTrunk":-1,"modLivery":-1,"modXenon":false,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modEngine":3,"modTank":-1,"modAPlate":-1},"label":"Van"},{"data":{"modTransmission":-1,"modXenon":false,"model":-1340458072,"bodyHealth":1000.0,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"1":false,"8":true,"7":false,"3":false,"9":false},"modGrille":-1,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"62LSL840","fuelLevel":26.4,"modArchCover":-1,"livery":7,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":5.0,"modLivery":-1,"color1":134,"modVanityPlate":-1,"modArmor":-1,"modSideSkirt":-1,"modAerials":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"tyreSmokeColor":[255,255,255],"modFender":-1,"modHood":-1,"modExhaust":-1,"modEngine":-1,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"neonColor":[255,0,255],"color2":134,"modAPlate":-1},"label":"Charger"},{"data":{"modTransmission":2,"modVanityPlate":-1,"model":926227921,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":0,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"11":true,"10":true,"1":true,"6":true},"tyreSmokeColor":[255,255,255],"modFrame":-1,"modAirFilter":-1,"wheelColor":0,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"82MAL924","fuelLevel":50.1,"modArchCover":-1,"livery":3,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"neonColor":[255,0,255],"dirtLevel":0.0,"modExhaust":-1,"color1":0,"modEngine":3,"modXenon":false,"modGrille":-1,"bodyHealth":1000.0,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"color2":0,"modFender":-1,"modTrunk":-1,"modLivery":-1,"modDashboard":-1,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modArmor":4,"modTank":-1,"modAPlate":-1},"label":"pdbuff"},{"data":{"modTransmission":2,"modVanityPlate":-1,"model":-1933959130,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"1":true,"4":false,"3":false},"color2":134,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"61XNI780","fuelLevel":28.3,"modArchCover":-1,"livery":3,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":0.0,"modLivery":-1,"color1":134,"modDashboard":-1,"bodyHealth":1000.0,"modGrille":-1,"modArmor":4,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modRearBumper":-1,"tyreSmokeColor":[255,255,255],"modFender":-1,"modHood":-1,"modExhaust":-1,"modEngine":3,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"neonColor":[255,0,255],"modXenon":false,"modAPlate":-1},"label":"urus"},{"data":{"modTransmission":2,"modVanityPlate":-1,"model":129664328,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":0,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"9":false,"8":false,"7":false,"6":false,"1":false,"10":false,"12":true,"11":false,"5":false,"4":false,"3":false,"2":false},"tyreSmokeColor":[255,255,255],"modFrame":-1,"modAirFilter":-1,"wheelColor":0,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"64DCB386","fuelLevel":26.9,"modArchCover":-1,"livery":2,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"neonColor":[255,0,255],"dirtLevel":0.0,"modExhaust":-1,"color1":0,"modEngine":3,"modArmor":4,"modGrille":-1,"modLivery":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modXenon":false,"Ccolor1":false,"modFender":-1,"color2":62,"modTrunk":-1,"modTank":-1,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modAerials":-1,"bodyHealth":1000.0,"modAPlate":-1},"label":"vpi fbi"}]', '[{"data":{"livery":7,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"Ccolor1":false,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"60TLJ178","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modFender":-1,"modSpeakers":-1,"modSmokeEnabled":false,"model":198223837,"modPlateHolder":-1,"modWindows":-1,"engineHealth":1000.0,"modSpoilers":-1,"modStruts":-1,"modExhaust":-1,"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":5.0,"Ccolor2":false,"color2":134,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"1":true,"2":true,"7":true},"modTank":-1,"neonEnabled":[false,false,false,false],"modEngine":3,"modTransmission":2,"modArchCover":-1,"windowTint":1,"modRightFender":-1,"color1":134,"modHood":-1,"modTrimB":-1,"pearlescentColor":134,"modRoof":-1,"modLivery":-1,"modAPlate":-1,"modDoorSpeaker":-1,"wheelColor":0,"modHydrolic":-1,"plateIndex":4,"modVanityPlate":-1,"fuelLevel":22.0,"modFrame":-1,"modGrille":-1,"modEngineBlock":-1},"label":"Buzzard CID"},{"data":{"livery":5,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"modEngineBlock":-1,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"28LWK222","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modTrimB":-1,"modHood":-1,"modSmokeEnabled":false,"model":198223837,"modPlateHolder":-1,"modWindows":-1,"modArchCover":-1,"modSpoilers":-1,"modStruts":-1,"modTransmission":2,"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":4.0,"Ccolor2":false,"modDoorSpeaker":-1,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"1":true,"2":true,"7":true},"modRightFender":-1,"modExhaust":-1,"modEngine":3,"modFender":-1,"pearlescentColor":134,"engineHealth":1000.0,"modAPlate":-1,"color1":134,"windowTint":1,"modHydrolic":-1,"plateIndex":4,"modRoof":-1,"modLivery":-1,"modSpeakers":-1,"fuelLevel":66.9,"wheelColor":0,"modGrille":-1,"color2":134,"modVanityPlate":-1,"Ccolor1":false,"modFrame":-1,"neonEnabled":[false,false,false,false],"modTank":-1},"label":"Buzzard 2"}]'),
	('fisherman', 'Mahigir', 0, NULL, '[]', '[]'),
	('fueler', 'Sherkat naft', 0, NULL, '[]', '[]'),
	('government', 'Government', 1, NULL, '[{"data":{"modTurbo":1,"modSeats":-1,"Ccolor1":false,"modTrimA":-1,"tyreSmokeColor":[255,255,255],"pearlescentColor":4,"modShifterLeavers":-1,"modDoorSpeaker":-1,"modGrille":-1,"modExhaust":-1,"model":957378443,"modHydrolic":-1,"plate":"29TEX132","modSpoilers":-1,"windowTint":1,"modTransmission":2,"bodyHealth":1000.0,"modVanityPlate":-1,"modLivery":-1,"modOrnaments":-1,"neonEnabled":[false,false,false,false],"color2":1,"modArmor":4,"color1":1,"modStruts":-1,"modBackWheels":-1,"modSteeringWheel":-1,"wheelColor":156,"modSideSkirt":-1,"modFender":-1,"modXenon":false,"wheels":0,"modFrontBumper":-1,"modSmokeEnabled":false,"modAerials":-1,"modPlateHolder":-1,"engineHealth":1000.0,"modAPlate":-1,"xenonColor":255,"Ccolor2":false,"modHorns":-1,"modDashboard":-1,"modEngineBlock":-1,"modTrunk":-1,"modSuspension":-1,"modEngine":3,"modWindows":-1,"livery":-1,"modBrakes":2,"modRightFender":-1,"modArchCover":-1,"neonColor":[255,0,255],"extras":{"11":true,"12":true},"plateIndex":0,"modRoof":-1,"modFrame":-1,"fuelLevel":78.7,"modAirFilter":-1,"modFrontWheels":-1,"modRearBumper":-1,"modDial":-1,"modTrimB":-1,"dirtLevel":5.0,"modSpeakers":-1,"modTank":-1,"modHood":-1},"label":"Dolat"},{"data":{"modTurbo":1,"modSeats":-1,"Ccolor1":false,"modTrimA":-1,"tyreSmokeColor":[255,255,255],"pearlescentColor":6,"modShifterLeavers":-1,"modDoorSpeaker":-1,"modGrille":-1,"modExhaust":-1,"model":1050983540,"modHydrolic":-1,"plate":"06BHI163","modSpoilers":-1,"windowTint":1,"modTransmission":2,"bodyHealth":1000.0,"modVanityPlate":-1,"modLivery":-1,"modOrnaments":-1,"neonEnabled":[false,false,false,false],"color2":134,"modArmor":4,"color1":1,"modStruts":-1,"modBackWheels":-1,"modFrame":-1,"wheelColor":134,"plateIndex":0,"modFender":-1,"modXenon":false,"wheels":3,"modFrontBumper":-1,"modSmokeEnabled":false,"modAerials":-1,"modPlateHolder":-1,"engineHealth":1000.0,"neonColor":[255,0,255],"xenonColor":255,"Ccolor2":false,"modHorns":-1,"modDashboard":-1,"modEngineBlock":-1,"modTrunk":-1,"fuelLevel":25.8,"modEngine":3,"modWindows":-1,"livery":-1,"modBrakes":2,"modRightFender":-1,"modArchCover":-1,"modFrontWheels":-1,"modAirFilter":-1,"modSuspension":-1,"modRoof":-1,"modSteeringWheel":-1,"modTrimB":-1,"modSideSkirt":-1,"modTank":-1,"modRearBumper":-1,"modDial":-1,"modAPlate":-1,"dirtLevel":8.0,"modSpeakers":-1,"extras":[],"modHood":-1},"label":"Bezn S650"}]', '[]'),
	('justice', 'Justice', 1, NULL, '[{"data":{"modTransmission":2,"modXenon":false,"model":-600495274,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":134,"wheels":3,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"3":true},"modGrille":-1,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"67SMZ051","fuelLevel":65.1,"modArchCover":-1,"livery":2,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"neonColor":[255,0,255],"dirtLevel":5.0,"modExhaust":-1,"color1":2,"modVanityPlate":-1,"modRearBumper":-1,"modTank":-1,"tyreSmokeColor":[255,255,255],"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"color2":0,"modTrunk":-1,"modFender":-1,"modLivery":-1,"modEngine":3,"modArmor":4,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modDashboard":-1,"bodyHealth":1000.0,"modAPlate":-1},"label":"cadil"},{"data":{"modTransmission":-1,"modVanityPlate":-1,"model":1150262759,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modArmor":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":0,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"5":true,"4":true,"1":true,"2":true},"color2":80,"modFrame":-1,"modAirFilter":-1,"wheelColor":16,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"81MPE879","fuelLevel":48.0,"modArchCover":-1,"livery":22,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":3.0,"modLivery":-1,"color1":32,"modAerials":-1,"modXenon":false,"neonColor":[255,0,255],"modEngine":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"tyreSmokeColor":[255,255,255],"modFender":-1,"modTrunk":-1,"modExhaust":-1,"modGrille":-1,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"bodyHealth":1000.0,"modSpoilers":-1,"modAPlate":-1},"label":"BMW"},{"data":{"modEngine":3,"modVanityPlate":-1,"model":-1933959130,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modArmor":4,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"1":true,"4":false,"3":false},"color2":134,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"21UYY353","fuelLevel":75.8,"modArchCover":-1,"livery":7,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"neonColor":[255,0,255],"dirtLevel":0.0,"modExhaust":-1,"color1":134,"modSpoilers":-1,"modTank":-1,"modTransmission":2,"modXenon":false,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modRearBumper":-1,"tyreSmokeColor":[255,255,255],"modFender":-1,"modTrunk":-1,"modLivery":-1,"modGrille":-1,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"bodyHealth":1000.0,"modAerials":-1,"modAPlate":-1},"label":"Urus"},{"data":{"modTransmission":-1,"modVanityPlate":-1,"model":-1530607804,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modArmor":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":112,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"1":true,"4":true,"3":true,"7":true},"modGrille":-1,"modFrame":-1,"modAirFilter":-1,"wheelColor":0,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"67CUG559","fuelLevel":59.9,"modArchCover":-1,"livery":5,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":0.0,"modExhaust":-1,"color1":112,"modSpoilers":-1,"modEngine":-1,"tyreSmokeColor":[255,255,255],"neonColor":[255,0,255],"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"color2":112,"modFender":-1,"modTrunk":-1,"modLivery":-1,"modXenon":false,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"bodyHealth":1000.0,"modDashboard":-1,"modAPlate":-1},"label":"Ford GT"},{"data":{"modEngine":3,"modVanityPlate":-1,"model":-1340458072,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":2,"modTurbo":1,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"9":true,"8":true,"7":true,"3":true,"1":true},"modGrille":-1,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"02XBX577","fuelLevel":80.0,"modArchCover":-1,"livery":2,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":1.0,"modLivery":-1,"color1":134,"bodyHealth":1000.0,"modXenon":false,"tyreSmokeColor":[255,255,255],"neonColor":[255,0,255],"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modRearBumper":-1,"color2":134,"modFender":-1,"modTrunk":-1,"modExhaust":-1,"modTransmission":2,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modArmor":4,"modDashboard":-1,"modAPlate":-1},"label":"Charger"},{"data":{"modTransmission":-1,"modVanityPlate":-1,"model":-1953971833,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modAerials":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"1":true,"9":false,"7":true,"6":true,"5":true,"4":true,"3":true,"2":true},"modGrille":-1,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"09XIF135","fuelLevel":38.2,"modArchCover":-1,"livery":9,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":0.0,"modExhaust":-1,"color1":134,"bodyHealth":1000.0,"modXenon":false,"modEngine":-1,"neonColor":[255,0,255],"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"color2":134,"modFender":-1,"modTrunk":-1,"modLivery":-1,"tyreSmokeColor":[255,255,255],"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modArmor":-1,"modDashboard":-1,"modAPlate":-1},"label":"fchal"},{"data":{"modTransmission":-1,"modVanityPlate":-1,"model":1150262759,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":0,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"5":true,"4":true,"1":true,"2":true},"color2":80,"modFrame":-1,"modAirFilter":-1,"wheelColor":16,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"65EDD455","fuelLevel":54.9,"modArchCover":-1,"livery":9,"Ccolor1":false,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":3.0,"modExhaust":-1,"color1":32,"modArmor":-1,"modRearBumper":-1,"bodyHealth":1000.0,"tyreSmokeColor":[255,255,255],"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modGrille":-1,"modHood":-1,"modFender":-1,"modLivery":-1,"modEngine":-1,"modXenon":false,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"neonColor":[255,0,255],"modAerials":-1,"modAPlate":-1},"label":"sunsetfbi"},{"data":{"modEngine":-1,"modVanityPlate":-1,"model":-1340458072,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"1":false,"8":true,"7":false,"3":false,"9":false},"color2":134,"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"86HCY655","fuelLevel":49.0,"modArchCover":-1,"livery":2,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":2.0,"modLivery":-1,"color1":134,"modTransmission":-1,"modXenon":false,"modAerials":-1,"modGrille":-1,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"tyreSmokeColor":[255,255,255],"modFender":-1,"modTrunk":-1,"modExhaust":-1,"neonColor":[255,0,255],"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modArmor":-1,"bodyHealth":1000.0,"modAPlate":-1},"label":"sunsetpdd"},{"data":{"modTransmission":-1,"modVanityPlate":-1,"model":129664328,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modArmor":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":0,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modTrunk":-1,"xenonColor":255,"extras":{"9":false,"8":false,"7":false,"6":false,"1":false,"10":false,"12":false,"11":false,"5":false,"4":false,"3":false,"2":false},"modGrille":-1,"modFrame":-1,"modAirFilter":-1,"wheelColor":0,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"04EDF156","fuelLevel":41.9,"modArchCover":-1,"livery":3,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":4.0,"modLivery":-1,"color1":0,"bodyHealth":1000.0,"modXenon":false,"tyreSmokeColor":[255,255,255],"neonColor":[255,0,255],"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"Ccolor1":false,"color2":62,"modFender":-1,"modHood":-1,"modExhaust":-1,"modEngine":-1,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"modSpoilers":-1,"modAerials":-1,"modAPlate":-1},"label":"vvpi"},{"data":{"modEngine":-1,"modVanityPlate":-1,"model":-1953971833,"modSideSkirt":-1,"modEngineBlock":-1,"modSeats":-1,"modSpoilers":-1,"modBrakes":-1,"modTurbo":false,"modStruts":-1,"modDashboard":-1,"modTrimB":-1,"pearlescentColor":156,"wheels":0,"modSuspension":-1,"modSteeringWheel":-1,"modFrontBumper":-1,"modBackWheels":-1,"modHydrolic":-1,"modHood":-1,"xenonColor":255,"extras":{"9":false,"1":false,"7":false,"6":false,"5":false,"4":true,"3":false,"2":true},"tyreSmokeColor":[255,255,255],"modFrame":-1,"modAirFilter":-1,"wheelColor":156,"windowTint":-1,"modWindows":-1,"modRightFender":-1,"modFrontWheels":-1,"modRoof":-1,"modOrnaments":-1,"plate":"82OSX564","fuelLevel":65.0,"modArchCover":-1,"livery":5,"modRearBumper":-1,"engineHealth":1000.0,"neonEnabled":[false,false,false,false],"modHorns":-1,"modTrimA":-1,"plateIndex":4,"modSpeakers":-1,"modTank":-1,"dirtLevel":4.0,"modExhaust":-1,"color1":134,"modXenon":false,"modTransmission":-1,"modGrille":-1,"bodyHealth":1000.0,"modShifterLeavers":-1,"modDial":-1,"Ccolor2":false,"modLivery":-1,"modTrunk":-1,"modFender":-1,"color2":134,"modArmor":-1,"Ccolor1":false,"modSmokeEnabled":false,"modDoorSpeaker":-1,"modPlateHolder":-1,"neonColor":[255,0,255],"modAerials":-1,"modAPlate":-1},"label":"FCahl2"}]', '[]'),
	('lumberjack', 'Choob Bor', 0, NULL, '[]', '[]'),
	('mechanic', 'Mechanic', 1, NULL, '[{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"44VFX473","modSideSkirt":-1,"modEngine":3,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"livery":0,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1203059939,"color2":0,"fuelLevel":39.2,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":111,"modArmor":4,"modGrille":-1,"tyreSmokeColor":[255,255,255],"wheels":3,"modAPlate":-1,"modRightFender":-1,"modTransmission":2,"modSeats":-1,"modBackWheels":-1,"modTank":-1,"windowTint":1,"modXenon":false,"modTrunk":-1,"wheelColor":0,"extras":{"1":true},"modOrnaments":-1,"modTrimA":-1,"Ccolor2":false,"dirtLevel":10.0,"pearlescentColor":0,"modRoof":-1},"label":"Task"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"65BEA218","modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"pearlescentColor":120,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":0,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1353720154,"color2":1,"fuelLevel":24.5,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modRoof":-1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"modWindows":-1,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"livery":-1,"windowTint":1,"modXenon":false,"modEngineBlock":-1,"wheelColor":156,"extras":{"7":false,"3":false,"4":true,"1":false,"2":false,"12":false,"9":false},"modOrnaments":-1,"modTrimA":-1,"Ccolor2":false,"dirtLevel":2.0,"modTrimB":-1,"modEngine":-1},"label":"FlatBed"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"67KRF316","modSideSkirt":-1,"modEngine":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1953971833,"color2":134,"fuelLevel":30.6,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modRoof":-1,"modTrimB":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"modWindows":-1,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"modGrille":-1,"windowTint":-1,"modXenon":false,"livery":8,"wheelColor":156,"extras":{"5":true,"6":true,"3":true,"4":true,"9":false,"2":true,"7":true,"1":true},"modOrnaments":-1,"modTrimA":-1,"Ccolor2":false,"dirtLevel":1.0,"pearlescentColor":156,"modArmor":-1},"label":"fchal"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1888892171,"color2":134,"fuelLevel":41.6,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"plate":"06NMT246","livery":3,"tyreSmokeColor":[255,255,255],"dirtLevel":0.0,"extras":{"2":false,"3":true,"4":false},"modRightFender":-1,"modFrontBumper":-1,"modSeats":-1,"modSmokeEnabled":false,"modGrille":-1,"modEngine":-1,"modXenon":false,"modTrimA":-1,"wheelColor":156,"modAPlate":-1,"modDoorSpeaker":-1,"windowTint":-1,"Ccolor2":false,"wheels":0,"modEngineBlock":-1,"modTrunk":-1},"label":"POLDUBS"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1933959130,"color2":134,"fuelLevel":78.8,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modEngine":-1,"modTrimA":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":1.0,"modAPlate":-1,"Ccolor2":false,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"modTank":-1,"modTrimB":-1,"modXenon":false,"pearlescentColor":156,"wheelColor":156,"extras":{"1":false,"3":false,"4":true},"modOrnaments":-1,"windowTint":-1,"modWindows":-1,"wheels":0,"livery":5,"plate":"66IVO057"},"label":"urus"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1150262759,"color2":80,"fuelLevel":36.5,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":32,"modTrimB":-1,"pearlescentColor":0,"tyreSmokeColor":[255,255,255],"dirtLevel":0.0,"extras":{"5":true,"2":true,"1":true,"4":true},"modWindows":-1,"modFrontBumper":-1,"modSeats":-1,"modSmokeEnabled":false,"livery":1,"modGrille":-1,"modXenon":false,"modAPlate":-1,"wheelColor":16,"modDoorSpeaker":-1,"modRightFender":-1,"windowTint":-1,"plate":"61LPM917","wheels":0,"modTrimA":-1,"modEngine":-1},"label":"bmw m5"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"livery":5,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1340458072,"color2":134,"fuelLevel":24.7,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modAerials":-1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":2.0,"modAPlate":-1,"modTransmission":-1,"modRightFender":-1,"Ccolor2":false,"modOrnaments":-1,"plate":"64ZHT777","modTank":-1,"modXenon":false,"extras":{"3":false,"1":false,"9":false,"7":false,"8":true},"wheelColor":156,"modTrimA":-1,"modEngine":-1,"windowTint":-1,"modBackWheels":-1,"wheels":0,"pearlescentColor":156,"modTrimB":-1},"label":"bravado"}]', '[{"data":{"livery":2,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"modEngineBlock":-1,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"26XEA567","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modTrimB":-1,"modSpeakers":-1,"modSmokeEnabled":false,"model":198223837,"modPlateHolder":-1,"modWindows":-1,"modArchCover":-1,"modSpoilers":-1,"modStruts":-1,"neonEnabled":[false,false,false,false],"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":9.0,"Ccolor2":false,"color2":134,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"1":true,"2":true,"7":true},"modTransmission":2,"modTank":-1,"modEngine":3,"modExhaust":-1,"modGrille":-1,"engineHealth":1000.0,"windowTint":1,"color1":134,"modRightFender":-1,"modHood":-1,"plateIndex":4,"modRoof":-1,"modLivery":-1,"Ccolor1":false,"modFender":-1,"wheelColor":0,"pearlescentColor":134,"modAPlate":-1,"modVanityPlate":-1,"fuelLevel":49.0,"modFrame":-1,"modHydrolic":-1,"modDoorSpeaker":-1},"label":"buzzard"}]'),
	('miner', 'Maadanchi', 0, NULL, '[]', '[]'),
	('nojob', 'Nojob', 0, NULL, '[]', '[]'),
	('oclub', 'Ocean Club', 1, NULL, '[{"data":{"pearlescentColor":0,"modAPlate":-1,"modHydrolic":-1,"windowTint":-1,"modDashboard":-1,"livery":-1,"color2":111,"xenonColor":255,"modGrille":-1,"neonEnabled":[false,false,false,false],"modFender":-1,"modOrnaments":-1,"neonColor":[255,0,255],"plate":"86VHG861","modDial":-1,"modFrame":-1,"modTransmission":-1,"modRearBumper":-1,"Ccolor2":false,"tyreSmokeColor":[255,255,255],"modLivery":-1,"modSteeringWheel":-1,"modTrimB":-1,"modFrontWheels":-1,"wheelColor":156,"modEngine":-1,"dirtLevel":3.0,"modSideSkirt":-1,"engineHealth":1000.0,"extras":[],"modTrunk":-1,"model":231083307,"modShifterLeavers":-1,"modEngineBlock":-1,"modArchCover":-1,"modExhaust":-1,"fuelLevel":38.6,"Ccolor1":false,"modHorns":-1,"modBrakes":-1,"modXenon":false,"modAerials":-1,"modFrontBumper":-1,"modTurbo":false,"plateIndex":4,"modHood":-1,"modSuspension":-1,"modSpeakers":-1,"modStruts":-1,"modRoof":-1,"bodyHealth":1000.0,"wheels":0,"modSeats":-1,"modDoorSpeaker":-1,"modRightFender":-1,"modBackWheels":-1,"modWindows":-1,"modAirFilter":-1,"modTank":-1,"modTrimA":-1,"modPlateHolder":-1,"color1":0,"modSmokeEnabled":false,"modVanityPlate":-1,"modSpoilers":-1,"modArmor":-1},"label":"Speeder"},{"data":{"pearlescentColor":20,"modAPlate":-1,"modHydrolic":-1,"windowTint":1,"fuelLevel":48.1,"livery":-1,"color2":13,"xenonColor":255,"modXenon":false,"modTank":-1,"modFender":-1,"modOrnaments":-1,"neonColor":[255,0,255],"modExhaust":-1,"modDial":-1,"modFrame":-1,"modTransmission":2,"modRearBumper":-1,"Ccolor2":false,"modSeats":-1,"modLivery":-1,"modSteeringWheel":-1,"modTrimB":-1,"modFrontWheels":-1,"wheelColor":156,"color1":12,"dirtLevel":7.0,"modSideSkirt":-1,"engineHealth":1000.0,"extras":[],"modStruts":-1,"model":729783779,"modShifterLeavers":-1,"modEngineBlock":-1,"modArchCover":-1,"modArmor":4,"modBrakes":2,"modRightFender":-1,"modRoof":-1,"modTrunk":-1,"modEngine":3,"modAerials":-1,"plateIndex":2,"modTurbo":1,"modAirFilter":-1,"modHood":-1,"modGrille":-1,"modSpeakers":-1,"modDoorSpeaker":-1,"modFrontBumper":-1,"wheels":1,"plate":"67IDM772","modSuspension":-1,"modDashboard":-1,"modHorns":-1,"modBackWheels":-1,"modWindows":-1,"bodyHealth":1000.0,"modTrimA":-1,"neonEnabled":[false,false,false,false],"modPlateHolder":-1,"tyreSmokeColor":[255,255,255],"modSmokeEnabled":false,"modVanityPlate":-1,"modSpoilers":-1,"Ccolor1":false},"label":"Slam Van"}]', '[]'),
	('offambulance', 'Off-Ambulance', 1, NULL, '[]', '[]'),
	('offjustice', 'Off-Justice', 1, NULL, '[]', '[]'),
	('offmechanic', 'Off-Mechanic', 0, NULL, '[]', '[]'),
	('offpolice', 'Off-Police', 1, NULL, '[]', '[]'),
	('offsheriff', 'Off-Sheriff', 1, NULL, '[]', '[]'),
	('offtaxi', 'Off-Transportation', 1, NULL, '[]', '[]'),
	('offweazel', 'Weazel', 1, NULL, '[]', '[]'),
	('police', 'Police', 1, NULL, '[{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"01BHX074","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1230579450,"color2":134,"fuelLevel":20.5,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modOrnaments":-1,"modWindows":-1,"tyreSmokeColor":[255,255,255],"wheels":6,"modAPlate":-1,"modBackWheels":-1,"windowTint":1,"modTransmission":2,"modEngineBlock":-1,"livery":1,"modTrunk":-1,"modXenon":false,"modRightFender":-1,"wheelColor":156,"modTank":-1,"extras":{"1":false,"2":true,"3":false},"modTrimA":-1,"modAerials":-1,"dirtLevel":0.0,"modRoof":-1,"modEngine":3},"label":"bmw km100"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"01LNR188","modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modTransmission":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1765331327,"color2":147,"fuelLevel":36.1,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":147,"pearlescentColor":0,"wheels":6,"tyreSmokeColor":[255,255,255],"modBackWheels":-1,"modAPlate":-1,"windowTint":-1,"modFrontBumper":-1,"modWindows":-1,"livery":1,"modAerials":-1,"Ccolor2":false,"modXenon":false,"modGrille":-1,"wheelColor":0,"modDoorSpeaker":-1,"extras":{"1":true},"modTrimA":-1,"modEngine":-1,"dirtLevel":1.0,"modTrunk":-1,"modRoof":-1},"label":"Yamaha r1"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"83RYA625","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modSmokeEnabled":false,"modTransmission":2,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1953971833,"color2":134,"fuelLevel":28.2,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modAPlate":-1,"modWindows":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"extras":{"5":true,"6":true,"3":true,"4":true,"1":true,"2":true,"7":true,"9":false},"modBackWheels":-1,"windowTint":1,"modFrontBumper":-1,"modTrunk":-1,"livery":1,"modRightFender":-1,"modXenon":false,"modTank":-1,"wheelColor":156,"modEngine":3,"modDoorSpeaker":-1,"modTrimA":-1,"modSeats":-1,"dirtLevel":7.0,"modEngineBlock":-1,"modRoof":-1},"label":"fhcal"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"00AJF374","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modBackWheels":-1,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1134744007,"color2":111,"fuelLevel":47.0,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":111,"modDoorSpeaker":-1,"modWindows":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"modTrimA":-1,"modEngine":3,"modTransmission":2,"modSmokeEnabled":false,"livery":0,"modAerials":-1,"modXenon":false,"Ccolor2":false,"wheelColor":156,"modGrille":-1,"extras":{"11":false,"6":false,"7":false,"8":true},"windowTint":1,"pearlescentColor":0,"dirtLevel":3.0,"modTrunk":-1,"modRoof":-1},"label":"Van"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"45SKV413","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":0,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":0,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modSmokeEnabled":false,"modTransmission":2,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-486182007,"color2":0,"fuelLevel":39.8,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modSeats":-1,"modEngineBlock":-1,"tyreSmokeColor":[255,255,255],"modWindows":-1,"modAPlate":-1,"wheels":7,"modBackWheels":-1,"windowTint":1,"modFrontBumper":-1,"modTrunk":-1,"livery":0,"modXenon":false,"modRightFender":-1,"wheelColor":0,"modEngine":3,"extras":[],"modTrimA":-1,"modOrnaments":-1,"dirtLevel":1.0,"modTank":-1,"modRoof":-1},"label":"Corvet"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"41NDP533","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modTransmission":2,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1933959130,"color2":134,"fuelLevel":43.4,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modOrnaments":-1,"modWindows":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"modTrimA":-1,"pearlescentColor":156,"modFrontBumper":-1,"modBackWheels":-1,"modEngine":3,"livery":1,"modXenon":false,"Ccolor2":false,"wheelColor":156,"modGrille":-1,"extras":{"1":false,"3":true,"4":false},"windowTint":1,"modAerials":-1,"dirtLevel":0.0,"modTrunk":-1,"modRoof":-1},"label":"Urus"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"07RET525","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1888892171,"color2":134,"fuelLevel":71.0,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"pearlescentColor":156,"wheels":0,"tyreSmokeColor":[255,255,255],"modTrimA":-1,"modAPlate":-1,"modWindows":-1,"modTransmission":2,"modBackWheels":-1,"modTrunk":-1,"livery":0,"modRightFender":-1,"modXenon":false,"modEngine":3,"wheelColor":156,"modGrille":-1,"extras":{"2":false,"3":false,"4":true},"windowTint":1,"modOrnaments":-1,"dirtLevel":13.0,"modSeats":-1,"modRoof":-1},"label":"poldubs"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"83HNI872","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":0,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":2,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":129664328,"color2":62,"fuelLevel":54.6,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modAPlate":-1,"modEngineBlock":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"extras":{"9":false,"12":false,"7":false,"8":false,"5":false,"6":false,"3":false,"4":false,"1":false,"2":false,"10":false,"11":true},"modWindows":-1,"modFrontBumper":-1,"modRightFender":-1,"modSmokeEnabled":false,"livery":0,"modTank":-1,"modXenon":false,"modOrnaments":-1,"wheelColor":0,"modAerials":-1,"modEngine":3,"modTrimA":-1,"modTrunk":-1,"dirtLevel":10.0,"windowTint":1,"modRoof":-1},"label":"vvpi"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"83KAE661","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":2,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1340458072,"color2":134,"fuelLevel":29.9,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modDoorSpeaker":-1,"modSmokeEnabled":false,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"modWindows":-1,"modFrontBumper":-1,"modTrunk":-1,"modSeats":-1,"livery":0,"modEngineBlock":-1,"modXenon":false,"Ccolor2":false,"wheelColor":156,"modTrimA":-1,"extras":{"3":false,"9":true,"1":false,"7":true,"8":false},"windowTint":1,"modEngine":3,"dirtLevel":4.0,"modTank":-1,"modRoof":-1},"label":"charger"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":0,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"livery":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1693015116,"color2":0,"fuelLevel":25.7,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modAerials":-1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":11.0,"modAPlate":-1,"modTransmission":-1,"modRightFender":-1,"Ccolor2":false,"modOrnaments":-1,"plate":"02XJN281","modTank":-1,"modXenon":false,"extras":{"1":true,"2":true},"wheelColor":0,"modTrimA":-1,"modEngine":-1,"windowTint":-1,"modBackWheels":-1,"wheels":0,"pearlescentColor":0,"modTrimB":-1},"label":"riot2"}]', '[{"data":{"livery":8,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"modEngineBlock":-1,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"06YBU589","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modTrimB":-1,"modSpeakers":-1,"modSmokeEnabled":false,"model":198223837,"modPlateHolder":-1,"modWindows":-1,"modArchCover":-1,"modSpoilers":-1,"modStruts":-1,"neonEnabled":[false,false,false,false],"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":5.0,"Ccolor2":false,"color2":134,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"1":true,"2":true,"7":true},"modTransmission":2,"modTank":-1,"modEngine":3,"modExhaust":-1,"modGrille":-1,"engineHealth":1000.0,"windowTint":1,"color1":134,"modRightFender":-1,"modHood":-1,"plateIndex":4,"modRoof":-1,"modLivery":-1,"Ccolor1":false,"modFender":-1,"wheelColor":0,"pearlescentColor":134,"modAPlate":-1,"modVanityPlate":-1,"fuelLevel":40.8,"modFrame":-1,"modHydrolic":-1,"modDoorSpeaker":-1},"label":"buzzard"}]'),
	('realstate', 'RealState', 1, NULL, '[]', '[]'),
	('semsary', 'Semsary', 1, NULL, '[]', '[]'),
	('sheriff', 'Sheriff', 1, NULL, '[{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"03RFW262","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1953971833,"color2":134,"fuelLevel":46.9,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"windowTint":1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"extras":{"5":true,"6":true,"3":true,"4":true,"9":false,"2":true,"7":true,"1":true},"Ccolor2":false,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"livery":5,"modEngine":3,"modXenon":false,"modTrunk":-1,"wheelColor":156,"modAPlate":-1,"modOrnaments":-1,"modTrimA":-1,"modWindows":-1,"dirtLevel":4.0,"modEngineBlock":-1,"modRoof":-1},"label":"FChal"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"68FRL496","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"pearlescentColor":0,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1683328900,"color2":111,"fuelLevel":54.1,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":111,"windowTint":1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"wheels":1,"modAPlate":-1,"modWindows":-1,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"livery":1,"modEngine":3,"modXenon":false,"modTrimB":-1,"wheelColor":156,"extras":{"1":false,"2":true},"modOrnaments":-1,"modTrimA":-1,"Ccolor2":false,"dirtLevel":5.0,"modEngineBlock":-1,"modRoof":-1},"label":"Sheriff"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"04LBY615","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"pearlescentColor":0,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1922257928,"color2":134,"fuelLevel":64.3,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modTrimA":-1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"wheels":3,"modAPlate":-1,"modWindows":-1,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"livery":3,"modEngine":3,"modXenon":false,"modTrimB":-1,"wheelColor":156,"extras":{"12":true},"modOrnaments":-1,"windowTint":1,"modRightFender":-1,"dirtLevel":8.0,"modEngineBlock":-1,"modRoof":-1},"label":"Sheriff 2"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"46DJP332","modSideSkirt":-1,"modArmor":4,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":129664328,"color2":62,"fuelLevel":41.8,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modEngine":3,"modGrille":-1,"tyreSmokeColor":[255,255,255],"wheels":0,"modAPlate":-1,"Ccolor2":false,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"livery":1,"modTrimB":-1,"modXenon":false,"pearlescentColor":0,"wheelColor":0,"extras":{"9":false,"12":false,"7":false,"8":false,"5":false,"6":false,"3":false,"4":false,"1":false,"2":false,"11":false,"10":false},"modOrnaments":-1,"windowTint":1,"modWindows":-1,"dirtLevel":1.0,"modTrimA":-1,"modRoof":-1},"label":"Ford V"},{"data":{"modHorns":-1,"engineHealth":1000.0,"plate":"07DRW115","modSideSkirt":-1,"modEngine":3,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":1,"modSteeringWheel":-1,"modBrakes":2,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1933959130,"color2":134,"fuelLevel":60.8,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modArmor":4,"modGrille":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":7.0,"extras":{"1":true,"3":false,"4":false},"Ccolor2":false,"modTransmission":2,"modAerials":-1,"modBackWheels":-1,"livery":2,"modTrunk":-1,"modXenon":false,"pearlescentColor":156,"wheelColor":156,"modAPlate":-1,"modOrnaments":-1,"modTrimA":-1,"modWindows":-1,"wheels":0,"windowTint":1,"modRoof":-1},"label":"Urus"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":0,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"livery":0,"modDial":-1,"modBackWheels":-1,"modTransmission":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":926227921,"color2":0,"fuelLevel":77.9,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modTrimA":-1,"modEngine":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":1.0,"extras":{"1":true,"6":true,"10":true,"11":true},"Ccolor2":false,"modFrontBumper":-1,"modSeats":-1,"modSmokeEnabled":false,"modGrille":-1,"modTrunk":-1,"modXenon":false,"modEngineBlock":-1,"wheelColor":0,"modAPlate":-1,"modDoorSpeaker":-1,"windowTint":-1,"modWindows":-1,"wheels":0,"modTank":-1,"plate":"44JCR913"},"label":"PDBUFF"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1888892171,"color2":134,"fuelLevel":60.4,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"modTrunk":-1,"modEngineBlock":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":9.0,"modAPlate":-1,"modWindows":-1,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"modTank":-1,"plate":"44GRW451","modXenon":false,"livery":4,"wheelColor":156,"extras":{"2":true,"3":false,"4":false},"modOrnaments":-1,"windowTint":-1,"modRightFender":-1,"wheels":0,"modEngine":-1,"modTrimA":-1},"label":"POLDUBS"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrimB":-1,"pearlescentColor":156,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1933959130,"color2":134,"fuelLevel":60.0,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":134,"plate":"07JEO443","livery":2,"tyreSmokeColor":[255,255,255],"dirtLevel":6.0,"extras":{"1":false,"3":true,"4":false},"modRightFender":-1,"modFrontBumper":-1,"modSeats":-1,"modSmokeEnabled":false,"modGrille":-1,"modEngine":-1,"modXenon":false,"modTrimA":-1,"wheelColor":156,"modAPlate":-1,"modDoorSpeaker":-1,"windowTint":-1,"Ccolor2":false,"wheels":0,"modEngineBlock":-1,"modTrunk":-1},"label":"POLROS"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":0,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"modGrille":-1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modRightFender":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":-1693015116,"color2":0,"fuelLevel":32.3,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modEngine":-1,"modTrimA":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":9.0,"modAPlate":-1,"Ccolor2":false,"modTransmission":-1,"modAerials":-1,"modBackWheels":-1,"modTank":-1,"modTrimB":-1,"modXenon":false,"pearlescentColor":0,"wheelColor":0,"extras":{"1":true,"2":true},"modOrnaments":-1,"windowTint":-1,"modWindows":-1,"wheels":0,"livery":4,"plate":"80CNK030"},"label":"riot2"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modOrnaments":-1,"modHydrolic":-1,"modTank":-1,"modDial":-1,"modBackWheels":-1,"modTransmission":-1,"Ccolor2":false,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":1150262759,"color2":80,"fuelLevel":54.8,"modAerials":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":32,"modTrimB":-1,"pearlescentColor":0,"tyreSmokeColor":[255,255,255],"dirtLevel":1.0,"extras":{"5":true,"2":true,"1":true,"4":true},"modWindows":-1,"modFrontBumper":-1,"modSeats":-1,"modSmokeEnabled":false,"livery":5,"modGrille":-1,"modXenon":false,"modAPlate":-1,"wheelColor":16,"modDoorSpeaker":-1,"modRightFender":-1,"windowTint":-1,"plate":"29GRX918","wheels":0,"modTrimA":-1,"modEngine":-1},"label":"sunsetfbi"},{"data":{"modHorns":-1,"engineHealth":1000.0,"modRoof":-1,"modSideSkirt":-1,"modArmor":-1,"modRearBumper":-1,"modFender":-1,"Ccolor1":false,"modFrame":-1,"modTrunk":-1,"modEngineBlock":-1,"modStruts":-1,"modVanityPlate":-1,"modShifterLeavers":-1,"modSpoilers":-1,"plateIndex":4,"modPlateHolder":-1,"modDoorSpeaker":-1,"modHydrolic":-1,"livery":1,"modDial":-1,"modSmokeEnabled":false,"modFrontBumper":-1,"modWindows":-1,"modHood":-1,"neonColor":[255,0,255],"modSpeakers":-1,"neonEnabled":[false,false,false,false],"modLivery":-1,"xenonColor":255,"modTurbo":false,"modSteeringWheel":-1,"modBrakes":-1,"modExhaust":-1,"modArchCover":-1,"modDashboard":-1,"modAirFilter":-1,"model":129664328,"color2":62,"fuelLevel":38.3,"modSeats":-1,"bodyHealth":1000.0,"modSuspension":-1,"modFrontWheels":-1,"color1":0,"modAerials":-1,"modGrille":-1,"tyreSmokeColor":[255,255,255],"dirtLevel":4.0,"modAPlate":-1,"modTransmission":-1,"modRightFender":-1,"Ccolor2":false,"modOrnaments":-1,"plate":"67HGI441","modTank":-1,"modXenon":false,"extras":{"10":false,"11":false,"7":false,"8":true,"5":false,"6":false,"3":false,"4":false,"1":false,"2":false,"12":false,"9":false},"wheelColor":0,"modTrimA":-1,"modEngine":-1,"windowTint":-1,"modBackWheels":-1,"wheels":0,"pearlescentColor":0,"modTrimB":-1},"label":"vvpi"}]', '[{"data":{"modFender":-1,"dirtLevel":2.9,"modXenon":false,"neonEnabled":[false,false,false,false],"modGrille":-1,"modSmokeEnabled":false,"modRearBumper":-1,"engineHealth":1000.0,"fuelLevel":22.6,"modArchCover":-1,"modSuspension":-1,"model":198223837,"modLivery":-1,"modSpeakers":-1,"modTrunk":-1,"modFrame":-1,"modFrontBumper":-1,"modSideSkirt":-1,"modBackWheels":-1,"modDashboard":-1,"modShifterLeavers":-1,"modAPlate":-1,"pearlescentColor":134,"neonColor":[255,0,255],"modPlateHolder":-1,"bodyHealth":1000.0,"wheelColor":0,"modTrimB":-1,"modHydrolic":-1,"modSpoilers":-1,"modBrakes":-1,"modTransmission":-1,"modExhaust":-1,"color2":134,"modHorns":-1,"modHood":-1,"modArmor":-1,"modDoorSpeaker":-1,"modTank":-1,"wheels":0,"modVanityPlate":-1,"modStruts":-1,"modRoof":-1,"Ccolor2":false,"modTrimA":-1,"extras":{"1":true,"7":true,"2":true},"tyreSmokeColor":[255,255,255],"modAirFilter":-1,"Ccolor1":false,"xenonColor":255,"windowTint":-1,"modWindows":-1,"plateIndex":4,"modFrontWheels":-1,"modEngine":-1,"modRightFender":-1,"livery":6,"modEngineBlock":-1,"plate":"22PHM869","modTurbo":false,"modAerials":-1,"modDial":-1,"modSeats":-1,"color1":134,"modSteeringWheel":-1,"modOrnaments":-1},"label":"Buzzard"}]'),
	('slaughterer', 'Ghassab', 0, NULL, '[]', '[]'),
	('tailor', 'Khayat', 0, NULL, '[]', '[]'),
	('taxi', 'Transportation', 1, NULL, '[{"data":{"livery":-1,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"fuelLevel":47.0,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"27KLX659","wheels":0,"modRightFender":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modFender":-1,"modSpeakers":-1,"modSmokeEnabled":false,"model":-956048545,"modPlateHolder":-1,"modWindows":-1,"engineHealth":1000.0,"modSpoilers":-1,"modStruts":-1,"neonEnabled":[false,false,false,false],"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modHydrolic":-1,"dirtLevel":8.0,"Ccolor2":false,"modDoorSpeaker":-1,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"5":false,"6":false,"7":false,"8":true,"9":true,"11":false,"10":true},"Ccolor1":false,"modSeats":-1,"modEngine":3,"modTransmission":2,"modArchCover":-1,"modTank":-1,"modEngineBlock":-1,"color1":88,"modGrille":-1,"modHood":-1,"modTrimB":-1,"modRoof":-1,"modLivery":-1,"modExhaust":-1,"color2":77,"wheelColor":156,"modAirFilter":-1,"plateIndex":0,"modVanityPlate":-1,"windowTint":1,"modFrame":-1,"pearlescentColor":5,"modAPlate":-1},"label":"Taxi"},{"data":{"livery":-1,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"fuelLevel":45.5,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"48WQZ524","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modTrimB":-1,"modHood":-1,"modSmokeEnabled":false,"model":-886614145,"modPlateHolder":-1,"modWindows":-1,"modArchCover":-1,"modSpoilers":-1,"modStruts":-1,"modTransmission":2,"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modHydrolic":-1,"dirtLevel":4.0,"Ccolor2":false,"modDoorSpeaker":-1,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"5":false,"6":false,"7":false,"8":false,"9":false},"modEngineBlock":-1,"modGrille":-1,"modEngine":3,"modExhaust":-1,"engineHealth":1000.0,"color2":64,"modTank":-1,"color1":88,"neonEnabled":[false,false,false,false],"modSpeakers":-1,"modFender":-1,"modRoof":-1,"plateIndex":0,"windowTint":1,"modRightFender":-1,"wheelColor":156,"pearlescentColor":10,"modLivery":-1,"modVanityPlate":-1,"modAPlate":-1,"modFrame":-1,"modSeats":-1,"Ccolor1":false},"label":"Taxi 2"},{"data":{"livery":-1,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"Ccolor1":false,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"89UFK080","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modFender":-1,"modSpeakers":-1,"modSmokeEnabled":false,"model":1407153498,"modPlateHolder":-1,"modWindows":-1,"engineHealth":1000.0,"modSpoilers":-1,"modStruts":-1,"modExhaust":-1,"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":11.0,"Ccolor2":false,"color2":0,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":[],"modTank":-1,"neonEnabled":[false,false,false,false],"modEngine":3,"modTransmission":2,"modArchCover":-1,"windowTint":1,"modRightFender":-1,"color1":28,"modHood":-1,"modTrimB":-1,"pearlescentColor":28,"modRoof":-1,"modLivery":-1,"modAPlate":-1,"modDoorSpeaker":-1,"wheelColor":156,"modHydrolic":-1,"plateIndex":0,"modVanityPlate":-1,"fuelLevel":65.5,"modFrame":-1,"modGrille":-1,"modEngineBlock":-1},"label":"Karin"},{"data":{"livery":-1,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"modEngineBlock":-1,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"42MUD101","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modTrimB":-1,"modHood":-1,"modSmokeEnabled":false,"model":-536030675,"modPlateHolder":-1,"modWindows":-1,"modArchCover":-1,"modSpoilers":-1,"modStruts":-1,"modTransmission":2,"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":8.0,"Ccolor2":false,"modDoorSpeaker":-1,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"11":false,"10":true},"modRightFender":-1,"modExhaust":-1,"modEngine":3,"modFender":-1,"pearlescentColor":18,"engineHealth":1000.0,"modAPlate":-1,"color1":18,"windowTint":1,"modHydrolic":-1,"plateIndex":0,"modRoof":-1,"modLivery":-1,"modSpeakers":-1,"fuelLevel":59.1,"wheelColor":18,"modGrille":-1,"color2":18,"modVanityPlate":-1,"Ccolor1":false,"modFrame":-1,"neonEnabled":[false,false,false,false],"modTank":-1},"label":"BMW 124"}]', '[{"data":{"livery":1,"modDashboard":-1,"modShifterLeavers":-1,"modDial":-1,"modTrunk":-1,"modEngineBlock":-1,"neonColor":[255,0,255],"modBackWheels":-1,"xenonColor":255,"plate":"24EPC046","wheels":0,"modAirFilter":-1,"modTrimA":-1,"modSteeringWheel":-1,"modBrakes":2,"modTurbo":1,"tyreSmokeColor":[255,255,255],"modArmor":4,"modSideSkirt":-1,"modTrimB":-1,"modHood":-1,"modSmokeEnabled":false,"model":198223837,"modPlateHolder":-1,"modWindows":-1,"modArchCover":-1,"modSpoilers":-1,"modStruts":-1,"modTransmission":2,"modFrontWheels":-1,"bodyHealth":1000.0,"modOrnaments":-1,"modSeats":-1,"dirtLevel":3.0,"Ccolor2":false,"modDoorSpeaker":-1,"modFrontBumper":-1,"modHorns":-1,"modXenon":false,"modRearBumper":-1,"modSuspension":-1,"modAerials":-1,"extras":{"1":true,"2":true,"7":true},"modRightFender":-1,"modExhaust":-1,"modEngine":3,"modFender":-1,"pearlescentColor":134,"engineHealth":1000.0,"modAPlate":-1,"color1":134,"windowTint":1,"modHydrolic":-1,"plateIndex":4,"modRoof":-1,"modLivery":-1,"modSpeakers":-1,"fuelLevel":55.9,"wheelColor":0,"modGrille":-1,"color2":134,"modVanityPlate":-1,"Ccolor1":false,"modFrame":-1,"neonEnabled":[false,false,false,false],"modTank":-1},"label":"Buzzard"}]'),
	('weazel', 'Weazel', 1, NULL, '[{"data":{"modVanityPlate":-1,"neonEnabled":[false,false,false,false],"modStruts":-1,"modExhaust":-1,"modFrontBumper":-1,"Ccolor2":false,"modRoof":-1,"modDoorSpeaker":-1,"modHorns":-1,"modRearBumper":-1,"modSeats":-1,"modHydrolic":-1,"model":-1294803263,"wheels":0,"xenonColor":255,"modAirFilter":-1,"modBrakes":2,"modDial":-1,"modGrille":-1,"modBackWheels":-1,"plateIndex":0,"neonColor":[255,0,255],"modTank":-1,"modAPlate":-1,"color2":38,"pearlescentColor":120,"modSuspension":-1,"livery":-1,"modTransmission":2,"modSpeakers":-1,"modTrunk":-1,"modFrontWheels":-1,"modSmokeEnabled":false,"modHood":-1,"modFrame":-1,"modAerials":-1,"engineHealth":1000.0,"fuelLevel":65.0,"modArchCover":-1,"modSideSkirt":-1,"modTrimA":-1,"extras":{"3":false,"2":true,"1":true},"modLivery":-1,"plate":"28KHV028","color1":147,"bodyHealth":1000.0,"modWindows":-1,"modPlateHolder":-1,"modArmor":4,"modTurbo":1,"dirtLevel":4.0,"modSteeringWheel":-1,"modFender":-1,"modOrnaments":-1,"modTrimB":-1,"modDashboard":-1,"wheelColor":156,"modRightFender":-1,"windowTint":1,"modSpoilers":-1,"modEngine":3,"modEngineBlock":-1,"Ccolor1":false,"modShifterLeavers":-1,"tyreSmokeColor":[255,255,255],"modXenon":false},"label":"Weazel Car"}]', '[]'),
	('workshop', 'WorkShop', 1, NULL, '[]', '[]');

-- Dumping structure for table esse.job_grades
CREATE TABLE IF NOT EXISTS `job_grades` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `job_name` varchar(255) DEFAULT NULL,
  `grade` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `salary` int(11) NOT NULL DEFAULT 0,
  `skin_male` longtext NOT NULL DEFAULT '{}',
  `skin_male2` longtext NOT NULL DEFAULT '{}',
  `skin_female` longtext NOT NULL DEFAULT '{}',
  `skin_female2` longtext NOT NULL DEFAULT '{}',
  `managment` longtext NOT NULL DEFAULT '[]',
  `vehicles` longtext NOT NULL DEFAULT '[]',
  `heli` longtext NOT NULL DEFAULT '[]',
  `items` longtext NOT NULL DEFAULT '[]',
  PRIMARY KEY (`id`),
  KEY `skin_male` (`skin_male`(255)),
  KEY `skin_female` (`skin_female`(255))
) ENGINE=InnoDB AUTO_INCREMENT=277 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.job_grades: ~207 rows (approximately)
INSERT INTO `job_grades` (`id`, `job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_male2`, `skin_female`, `skin_female2`, `managment`, `vehicles`, `heli`, `items`) VALUES
	(1, 'nojob', 0, 'nojob', 'Nojob', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(12, 'fisherman', 0, 'employee', 'Taze Kar', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(13, 'fueler', 0, 'employee', 'Taze Kar', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(14, 'lumberjack', 0, 'employee', 'Taze Kar', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(15, 'miner', 0, 'employee', 'Taze Kar', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(16, 'slaughterer', 0, 'employee', 'Taze Kar', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(17, 'tailor', 0, 'employee', 'Taze Kar', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(18, 'ambulance', 1, 'intern', 'AMB', 100, '{"mom":21,"eyebrows_6":0,"bodyb_1":-1,"face_2":21,"complexion_2":10,"neck_thickness":4,"skin_opacity":0.3,"chin_4":2,"makeup_4":0,"skin_color":0,"torso_1":1223,"skin_dad":0,"bracelets_2":0,"torso_2":14,"ears_2":0,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"nose_2":2,"skin":12,"beard_2":"10","mask_2":0,"arms":85,"skin_md_weight":50,"chin_3":2,"lipstick_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"eye_color":45,"age_1":8,"beard_3":0,"glasses_2":0,"nose_4":4,"bproof_1":0,"pants_1":539,"glasses_1":0,"nose_3":5,"dad":12,"beard_1":10,"lipstick_1":0,"decals_2":0,"eye_squint":0,"bags_2":0,"shoes_2":0,"sun_2":0,"lipstick_4":0,"chain_2":0,"eyebrows_1":12,"beard_4":0,"bags_1":0,"jaw_1":5,"bodyb_3":-1,"hair_1":79,"cheeks_2":4,"nose_5":0,"bracelets_1":9,"blemishes_1":0,"eyebrows_4":0,"hair_color_2":9,"chest_2":0,"hair_color_1":0,"lip_thickness":-1,"nose_1":-3,"face_1":0,"helmet_1":122,"ears_1":-1,"bproof_2":0,"chin_2":10,"chin_1":0,"eyebrows_5":1,"eyebrows_2":10,"face_3":5,"helmet_2":1,"watches_2":-1,"cheeks_3":0,"mask_1":0,"moles_1":1,"makeup_3":0,"nose_6":0,"blush_1":0,"pants_2":1,"complexion_1":0,"bodyb_2":0,"tshirt_1":342,"chest_1":0,"chain_1":331,"jaw_2":10,"hair_2":0,"sun_1":0,"eyebrows_3":0,"skin_mom":21,"moles_2":3,"blush_2":0,"shoes_1":303,"arms_2":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"cheeks_1":5}', '{}', '{"age_1":0,"nose_4":10,"bodyb_4":0,"hair_1":581,"beard_2":0,"pants_2":1,"jaw_2":5,"cheeks_2":10,"arms_2":1,"bodyb_3":-1,"mom":21,"lipstick_2":4,"glasses_1":36,"glasses_2":0,"dad":0,"cheeks_3":-8,"chest_2":0,"chin_1":8,"nose_5":-1,"bodyb_2":0,"skin_md_weight":50,"eyebrows_5":0,"mask_2":2,"makeup_1":2,"hair_color_2":28,"eyebrows_2":10,"chin_4":-10,"decals_2":0,"nose_6":0,"bproof_2":0,"blemishes_2":0,"helmet_2":-1,"makeup_3":56,"face_md_weight":0,"blush_2":10,"eye_squint":0,"bproof_1":0,"bracelets_2":0,"face_1":0,"age_2":0,"beard_1":0,"chin_3":-2,"shoes_1":3,"eyebrows_6":0,"eyebrows_1":2,"tshirt_1":15,"bags_1":0,"ears_1":-1,"blush_1":3,"eye_color":2,"lipstick_1":1,"bracelets_1":-1,"makeup_2":10,"eyebrows_4":0,"chain_1":96,"neck_thickness":-10,"face_3":6,"chain_2":0,"torso_1":1637,"beard_4":0,"torso_2":0,"complexion_2":0,"blemishes_1":0,"arms":98,"nose_1":-8,"watches_2":-1,"cheeks_1":-10,"helmet_1":-1,"sex":1,"mask_1":0,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"sun_2":0,"eyebrows_3":2,"watches_1":-1,"hair_2":0,"shoes_2":1,"chest_1":0,"skin":12,"lipstick_4":0,"moles_2":0,"tshirt_2":0,"pants_1":23,"decals_1":0,"lipstick_3":51,"hair_color_1":4,"face_2":21,"beard_3":0,"blush_3":13,"lip_thickness":-10,"makeup_4":0,"jaw_1":5,"ears_2":-1,"nose_3":10,"moles_1":0,"nose_2":0,"sun_1":0,"bags_2":0,"chin_2":5}', '{}', '[]', '[{"status":true,"label":"Ambulance"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true},{"name":"icecream_strawberry","status":true}]'),
	(19, 'ambulance', 2, 'emt', 'Intern', 150, '{"mom":21,"eyebrows_6":0,"bodyb_1":-1,"face_2":21,"complexion_2":10,"neck_thickness":4,"skin_opacity":0.3,"chin_4":2,"makeup_4":0,"skin_color":0,"torso_1":1018,"skin_dad":0,"bracelets_2":0,"torso_2":0,"ears_2":-1,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"nose_2":2,"skin":12,"beard_2":"10","mask_2":0,"arms":85,"skin_md_weight":50,"chin_3":2,"lipstick_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"eye_color":45,"age_1":8,"beard_3":0,"glasses_2":0,"nose_4":4,"bproof_1":0,"pants_1":539,"glasses_1":0,"nose_3":5,"dad":12,"beard_1":10,"lipstick_1":0,"decals_2":0,"eye_squint":0,"bags_2":0,"shoes_2":1,"sun_2":0,"lipstick_4":0,"chain_2":0,"eyebrows_1":12,"beard_4":0,"bags_1":0,"jaw_1":5,"bodyb_3":-1,"hair_1":79,"cheeks_2":4,"nose_5":0,"bracelets_1":9,"blemishes_1":0,"eyebrows_4":0,"hair_color_2":9,"chest_2":0,"hair_color_1":0,"lip_thickness":-1,"nose_1":-3,"face_1":0,"helmet_1":122,"ears_1":-1,"bproof_2":0,"chin_2":10,"chin_1":0,"eyebrows_5":1,"eyebrows_2":10,"face_3":5,"helmet_2":0,"watches_2":-1,"cheeks_3":0,"mask_1":0,"moles_1":1,"makeup_3":0,"nose_6":0,"blush_1":0,"pants_2":0,"complexion_1":0,"bodyb_2":0,"tshirt_1":342,"chest_1":0,"chain_1":331,"jaw_2":10,"hair_2":0,"sun_1":0,"eyebrows_3":0,"skin_mom":21,"moles_2":3,"blush_2":0,"shoes_1":303,"arms_2":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"cheeks_1":5}', '{}', '{"mom":21,"pants_2":0,"mask_1":0,"torso_2":0,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":27,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":15,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":37,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":1647,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":98,"tshirt_2":0,"pants_1":254,"nose_4":0,"shoes_2":0,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[]', '[{"status":true,"label":"Ambulance"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(20, 'ambulance', 3, 'nurse', 'EMT', 200, '{"mom":21,"eyebrows_6":0,"bodyb_1":-1,"face_2":21,"complexion_2":10,"neck_thickness":4,"skin_opacity":0.3,"chin_4":2,"makeup_4":0,"skin_color":0,"torso_1":1018,"skin_dad":0,"bracelets_2":0,"torso_2":1,"ears_2":-1,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"nose_2":2,"skin":12,"beard_2":"10","mask_2":2,"arms":205,"skin_md_weight":50,"chin_3":2,"lipstick_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"eye_color":45,"age_1":8,"beard_3":0,"glasses_2":0,"nose_4":4,"bproof_1":0,"pants_1":539,"glasses_1":0,"nose_3":5,"dad":12,"beard_1":10,"lipstick_1":0,"decals_2":0,"eye_squint":0,"bags_2":0,"shoes_2":1,"sun_2":0,"lipstick_4":0,"chain_2":0,"eyebrows_1":12,"beard_4":0,"bags_1":168,"jaw_1":5,"bodyb_3":-1,"hair_1":79,"cheeks_2":4,"nose_5":0,"bracelets_1":9,"blemishes_1":0,"eyebrows_4":0,"hair_color_2":9,"chest_2":0,"hair_color_1":0,"lip_thickness":-1,"nose_1":-3,"face_1":0,"helmet_1":-1,"ears_1":-1,"bproof_2":0,"chin_2":10,"chin_1":0,"eyebrows_5":1,"eyebrows_2":10,"face_3":5,"helmet_2":0,"watches_2":-1,"cheeks_3":0,"mask_1":0,"moles_1":1,"makeup_3":0,"nose_6":0,"blush_1":0,"pants_2":7,"complexion_1":0,"bodyb_2":0,"tshirt_1":342,"chest_1":0,"chain_1":372,"jaw_2":10,"hair_2":0,"sun_1":0,"eyebrows_3":0,"skin_mom":21,"moles_2":3,"blush_2":0,"shoes_1":303,"arms_2":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"cheeks_1":5}', '{}', '{"mom":21,"pants_2":4,"mask_1":0,"torso_2":4,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":352,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":14,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":41,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":1649,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":96,"tshirt_2":0,"pants_1":255,"nose_4":0,"shoes_2":0,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":0,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[]', '[{"status":true,"label":"Ambulance"},{"status":true,"label":"Ambulance 2"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(21, 'ambulance', 4, 'headnurse', 'Nurse', 250, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1256,"skin_dad":0,"bracelets_2":0,"torso_2":0,"arms_2":0,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":2,"arms":77,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":372,"glasses_2":0,"shoes_2":1,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":9,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":20,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":303,"hair_2":0,"lipstick_2":0,"helmet_2":0,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":0,"nose_6":0,"nose_3":0,"ears_2":0,"complexion_1":1,"bodyb_2":0,"tshirt_1":342,"chest_1":1,"pants_1":542,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"helmet_1":-1}', '{}', '{"mom":21,"pants_2":23,"mask_1":0,"torso_2":23,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":1,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":352,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":14,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":38,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":1649,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":96,"tshirt_2":0,"pants_1":254,"nose_4":0,"shoes_2":0,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[]', '[{"status":true,"label":"Ambulance"},{"status":true,"label":"Ambulance 2"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(22, 'ambulance', 5, 'paramedic', 'Senior Nurse', 600, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1256,"skin_dad":0,"bracelets_2":0,"torso_2":16,"arms_2":2,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":0,"arms":86,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":372,"glasses_2":0,"shoes_2":0,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":9,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":38,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":303,"hair_2":0,"lipstick_2":0,"helmet_2":-1,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":16,"nose_6":0,"nose_3":0,"ears_2":-1,"complexion_1":1,"bodyb_2":0,"tshirt_1":15,"chest_1":1,"pants_1":542,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"helmet_1":-1}', '{}', '{"age_1":0,"nose_4":10,"bodyb_4":0,"hair_1":581,"beard_2":0,"pants_2":2,"jaw_2":5,"cheeks_2":10,"arms_2":0,"bodyb_3":-1,"mom":21,"lipstick_2":4,"glasses_1":37,"glasses_2":4,"dad":0,"cheeks_3":-8,"chest_2":0,"chin_1":8,"nose_5":-1,"bodyb_2":0,"skin_md_weight":50,"eyebrows_5":0,"mask_2":0,"makeup_1":2,"hair_color_2":28,"eyebrows_2":10,"chin_4":-10,"decals_2":0,"nose_6":0,"bproof_2":0,"blemishes_2":0,"helmet_2":-1,"makeup_3":56,"face_md_weight":0,"blush_2":10,"eye_squint":0,"bproof_1":0,"bracelets_2":0,"face_1":0,"age_2":0,"beard_1":0,"chin_3":-2,"shoes_1":352,"eyebrows_6":0,"eyebrows_1":2,"tshirt_1":14,"bags_1":0,"ears_1":-1,"blush_1":3,"eye_color":2,"lipstick_1":1,"bracelets_1":-1,"makeup_2":10,"eyebrows_4":0,"chain_1":96,"neck_thickness":-10,"face_3":6,"chain_2":0,"torso_1":1637,"beard_4":0,"torso_2":8,"complexion_2":0,"blemishes_1":0,"arms":85,"nose_1":-8,"watches_2":-1,"cheeks_1":-10,"helmet_1":-1,"sex":1,"mask_1":0,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"sun_2":0,"eyebrows_3":2,"watches_1":-1,"hair_2":0,"shoes_2":1,"chest_1":0,"skin":12,"lipstick_4":0,"moles_2":0,"tshirt_2":0,"pants_1":52,"decals_1":0,"lipstick_3":51,"hair_color_1":4,"face_2":21,"beard_3":0,"blush_3":13,"lip_thickness":-10,"makeup_4":0,"jaw_1":5,"ears_2":-1,"nose_3":10,"moles_1":0,"nose_2":0,"sun_1":0,"bags_2":0,"chin_2":5}', '{}', '[]', '[{"status":true,"label":"Ambulance"},{"status":true,"label":"Ambulance 2"}]', '[]', '[{"name":"bandage","status":true},{"name":"medikit","status":true}]'),
	(23, 'ambulance', 6, 'resident', 'Head Nurse', 1000, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1256,"skin_dad":0,"bracelets_2":0,"torso_2":25,"arms_2":1,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":0,"arms":93,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":372,"glasses_2":0,"shoes_2":1,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":-1,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":34,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":303,"hair_2":0,"lipstick_2":0,"helmet_2":0,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":23,"nose_6":0,"nose_3":0,"ears_2":0,"complexion_1":1,"bodyb_2":0,"tshirt_1":15,"chest_1":1,"pants_1":542,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"helmet_1":-1}', '{}', '{"age_1":0,"nose_4":10,"bodyb_4":0,"hair_1":581,"beard_2":0,"pants_2":0,"jaw_2":5,"cheeks_2":10,"arms_2":0,"bodyb_3":-1,"mom":21,"lipstick_2":4,"glasses_1":39,"glasses_2":1,"dad":0,"cheeks_3":-8,"chest_2":0,"chin_1":8,"nose_5":-1,"bodyb_2":0,"skin_md_weight":50,"eyebrows_5":0,"mask_2":2,"makeup_1":2,"hair_color_2":28,"eyebrows_2":10,"chin_4":-10,"decals_2":0,"nose_6":0,"bproof_2":0,"blemishes_2":0,"helmet_2":-1,"makeup_3":56,"face_md_weight":0,"blush_2":10,"eye_squint":0,"bproof_1":0,"bracelets_2":0,"face_1":0,"age_2":0,"beard_1":0,"chin_3":-2,"shoes_1":103,"eyebrows_6":0,"eyebrows_1":2,"tshirt_1":14,"bags_1":0,"ears_1":-1,"blush_1":3,"eye_color":2,"lipstick_1":1,"bracelets_1":-1,"makeup_2":10,"eyebrows_4":0,"chain_1":96,"neck_thickness":-10,"face_3":6,"chain_2":0,"torso_1":1623,"beard_4":0,"torso_2":16,"complexion_2":0,"blemishes_1":0,"arms":96,"nose_1":-8,"watches_2":-1,"cheeks_1":-10,"helmet_1":-1,"sex":1,"mask_1":0,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"sun_2":0,"eyebrows_3":2,"watches_1":-1,"hair_2":0,"shoes_2":0,"chest_1":0,"skin":12,"lipstick_4":0,"moles_2":0,"tshirt_2":0,"pants_1":253,"decals_1":0,"lipstick_3":51,"hair_color_1":4,"face_2":21,"beard_3":0,"blush_3":13,"lip_thickness":-10,"makeup_4":0,"jaw_1":5,"ears_2":-1,"nose_3":10,"moles_1":0,"nose_2":0,"sun_1":0,"bags_2":0,"chin_2":5}', '{}', '[]', '[{"status":true,"label":"Ambulance"},{"status":true,"label":"Ambulance 2"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(24, 'ambulance', 7, 'doctor', 'Supervisor', 2000, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1225,"skin_dad":0,"bracelets_2":0,"torso_2":1,"arms_2":1,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":0,"arms":92,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":331,"glasses_2":9,"shoes_2":1,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":-1,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":9,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":303,"hair_2":0,"lipstick_2":0,"helmet_2":0,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":0,"nose_6":0,"nose_3":0,"ears_2":-1,"complexion_1":1,"bodyb_2":0,"tshirt_1":348,"chest_1":1,"pants_1":540,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"helmet_1":-1}', '{}', '{"mom":21,"pants_2":2,"mask_1":0,"torso_2":11,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":27,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":14,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":20,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":1639,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":88,"tshirt_2":0,"pants_1":52,"nose_4":0,"shoes_2":0,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[]', '[{"status":true,"label":"Ambulance"},{"status":true,"label":"Ambulance 2"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(25, 'cafe', 0, 'employee', 'Security', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(26, 'cafe', 1, 'employee', 'Caffe Chi', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(27, 'cafe', 2, 'boss', 'Rais', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(28, 'offambulance', 1, 'intern', 'Intern', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(29, 'offambulance', 2, 'emt', 'EMT', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(30, 'offambulance', 3, 'nurse', 'Nurse', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(31, 'offambulance', 4, 'headnurse', 'Head Nurse', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(32, 'offambulance', 5, 'paramedic', 'Paramedic', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(33, 'offambulance', 6, 'resident', 'Resident', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(34, 'offambulance', 7, 'doctor', 'Doctor', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(35, 'weazel', 1, 'tazevared', 'Reporter', 2500, '{"nose_2":0,"bracelets_1":-1,"lipstick_1":0,"sun_1":0,"bproof_1":81,"mask_2":0,"glasses_1":3,"nose_6":0,"complexion_1":0,"skin_dad":0,"cheeks_1":0,"hair_2":0,"chain_1":0,"blush_2":0,"eyebrows_5":10,"ears_1":2,"chin_4":0,"eyebrows_2":10,"eyebrows_1":0,"torso_2":2,"lip_thickness":6,"decals_2":0,"pants_2":0,"beard_3":0,"sun_2":0,"hair_color_1":1,"chest_1":0,"makeup_4":0,"mask_1":266,"nose_3":0,"face_md_weight":100,"arms":39,"moles_1":0,"age_2":0,"chain_2":0,"blemishes_2":0,"age_1":0,"bodyb_1":-1,"bodyb_3":-1,"beard_1":3,"face_2":21,"decals_1":0,"tshirt_1":75,"nose_1":5,"dad":0,"eye_squint":0,"tshirt_2":0,"bracelets_2":0,"hair_color_2":27,"cheeks_3":0,"cheeks_2":0,"ears_2":0,"hair_1":31,"nose_5":0,"bodyb_4":0,"helmet_1":-1,"beard_4":0,"makeup_3":0,"watches_1":-1,"eye_color":0,"lipstick_3":0,"sex":0,"jaw_1":0,"arms_2":0,"blush_1":0,"pants_1":512,"beard_2":"5","chest_2":0,"skin_mom":21,"chin_1":0,"face_1":0,"skin_opacity":0.3,"bproof_2":0,"nose_4":0,"makeup_1":0,"lipstick_4":0,"skin_md_weight":50,"chin_2":0,"glasses_2":0,"bodyb_2":0,"blush_3":0,"neck_thickness":0,"skin_color":0,"lipstick_2":0,"chin_3":0,"shoes_1":226,"eyebrows_6":-5,"face_3":5,"mom":21,"bags_2":0,"bags_1":0,"moles_2":0,"makeup_2":0,"shoes_2":1,"complexion_2":0,"blemishes_1":0,"watches_2":-1,"torso_1":230,"eyebrows_3":4,"chest_3":0,"jaw_2":0,"helmet_2":0,"skin":12,"eyebrows_4":0}', '{}', '{}', '{}', '[{"status":false,"model":"clothingManagement"},{"status":false,"model":"vehiclesManagement"},{"status":false,"model":"inventoryManagement"},{"status":false,"model":"boss"}]', '[{"status":true,"label":"Weazel Car"}]', '[]', '[{"name":"bread","status":true},{"name":"radio","status":true},{"name":"water","status":true},{"name":"cocacola","status":true}]'),
	(36, 'weazel', 2, 'sedabardar', 'Cameraman', 3000, '{"skin_dad":0,"cheeks_2":0,"bodyb_4":0,"chest_1":0,"pants_1":24,"tshirt_2":10,"nose_5":0,"chin_3":0,"makeup_1":0,"eyebrows_1":0,"hair_1":116,"bodyb_1":-1,"hair_color_1":0,"chin_1":0,"glasses_1":5,"face_md_weight":50,"watches_1":-1,"mask_1":0,"bracelets_1":-1,"beard_4":0,"eyebrows_6":0,"eyebrows_2":0,"age_2":0,"sun_1":0,"blush_1":0,"makeup_2":0,"beard_2":0,"bodyb_2":0,"skin_color":0,"complexion_2":0,"bracelets_2":0,"face_1":0,"eyebrows_4":0,"shoes_2":0,"bodyb_3":-1,"lipstick_2":0,"cheeks_3":0,"tshirt_1":179,"nose_3":0,"eye_squint":0,"glasses_2":2,"neck_thickness":0,"jaw_1":0,"nose_2":0,"nose_6":0,"blemishes_1":0,"face_2":21,"decals_1":0,"arms":28,"skin":12,"blush_2":0,"cheeks_1":0,"chain_2":0,"hair_2":0,"helmet_1":-1,"chest_2":0,"torso_2":0,"lip_thickness":0,"torso_1":498,"helmet_2":0,"mask_2":0,"face_3":5,"jaw_2":0,"lipstick_3":0,"chin_4":0,"beard_3":0,"bags_2":0,"skin_mom":21,"hair_color_2":0,"skin_md_weight":50,"sun_2":0,"nose_4":0,"eye_color":0,"ears_2":0,"bproof_1":0,"arms_2":0,"shoes_1":269,"lipstick_1":0,"eyebrows_5":0,"watches_2":-1,"ears_1":0,"sex":0,"chin_2":0,"beard_1":0,"pants_2":0,"blemishes_2":0,"moles_2":0,"nose_1":0,"chest_3":0,"lipstick_4":0,"mom":21,"makeup_4":0,"bproof_2":0,"bags_1":0,"complexion_1":0,"makeup_3":0,"age_1":0,"dad":0,"skin_opacity":0.3,"moles_1":0,"decals_2":0,"chain_1":0,"blush_3":0,"eyebrows_3":0}', '{}', '{}', '{}', '[{"status":false,"model":"clothingManagement"},{"status":false,"model":"inventoryManagement"},{"status":false,"model":"vehiclesManagement"}]', '[{"status":true,"label":"Weazel Car"}]', '[]', '[]'),
	(37, 'weazel', 3, 'filmbardar', 'Director', 4500, '{"nose_2":0,"bracelets_1":-1,"lipstick_1":0,"sun_1":0,"bproof_1":0,"mask_2":2,"glasses_1":17,"nose_6":0,"complexion_1":0,"skin_dad":0,"cheeks_1":0,"hair_2":0,"chain_1":23,"blush_2":0,"eyebrows_5":10,"ears_1":43,"chin_4":0,"eyebrows_2":10,"eyebrows_1":0,"torso_2":2,"lip_thickness":6,"decals_2":0,"pants_2":2,"beard_3":0,"sun_2":0,"hair_color_1":1,"chest_1":0,"makeup_4":0,"mask_1":0,"nose_3":0,"face_md_weight":100,"arms":1,"moles_1":0,"age_2":0,"chain_2":1,"blemishes_2":0,"age_1":0,"bodyb_1":-1,"bodyb_3":-1,"beard_1":3,"face_2":21,"decals_1":0,"tshirt_1":15,"nose_1":5,"dad":0,"eye_squint":0,"tshirt_2":0,"bracelets_2":0,"hair_color_2":27,"cheeks_3":0,"cheeks_2":0,"ears_2":0,"hair_1":31,"nose_5":0,"bodyb_4":0,"helmet_1":-1,"beard_4":0,"makeup_3":0,"watches_1":-1,"eye_color":0,"lipstick_3":0,"sex":0,"jaw_1":0,"arms_2":0,"blush_1":0,"pants_1":52,"beard_2":"5","chest_2":0,"skin_mom":21,"chin_1":0,"face_1":0,"skin_opacity":0.3,"bproof_2":0,"nose_4":0,"makeup_1":0,"lipstick_4":0,"skin_md_weight":50,"chin_2":0,"glasses_2":6,"bodyb_2":0,"blush_3":0,"neck_thickness":0,"skin_color":0,"lipstick_2":0,"chin_3":0,"shoes_1":111,"eyebrows_6":-5,"face_3":5,"mom":21,"bags_2":0,"bags_1":0,"moles_2":0,"makeup_2":0,"shoes_2":0,"complexion_2":0,"blemishes_1":0,"watches_2":-1,"torso_1":348,"eyebrows_3":4,"chest_3":0,"jaw_2":0,"helmet_2":-1,"skin":12,"eyebrows_4":0}', '{}', '{}', '{}', '[{"status":false,"model":"clothingManagement"},{"status":false,"model":"inventoryManagement"},{"status":false,"model":"vehiclesManagement"}]', '[{"status":true,"label":"Weazel Car"}]', '[]', '[]'),
	(38, 'weazel', 4, 'moaven', 'Assistant Admin', 5000, '{"bodyb_1":-1,"eyebrows_4":0,"makeup_3":0,"chin_1":0,"bproof_1":0,"mask_2":0,"skin_mom":21,"mask_1":0,"lipstick_4":0,"tshirt_1":325,"chest_3":0,"mom":21,"bags_1":0,"pants_1":24,"cheeks_1":0,"eye_squint":0,"blush_1":0,"neck_thickness":0,"lipstick_1":0,"age_2":0,"helmet_1":-1,"complexion_2":0,"chest_2":0,"helmet_2":0,"bags_2":0,"nose_6":0,"nose_5":0,"torso_2":0,"nose_4":0,"skin_color":0,"face_1":0,"sun_1":0,"bodyb_4":0,"beard_2":0,"cheeks_3":0,"arms":14,"blemishes_2":0,"age_1":0,"nose_1":0,"chain_1":385,"glasses_1":5,"jaw_2":0,"hair_1":116,"blemishes_1":0,"beard_1":0,"face_2":21,"eyebrows_5":0,"glasses_2":0,"decals_1":0,"blush_2":0,"cheeks_2":0,"chin_3":0,"skin_md_weight":50,"chin_2":0,"dad":0,"eyebrows_3":0,"skin_opacity":0.3,"nose_3":0,"arms_2":0,"beard_4":0,"moles_1":0,"bproof_2":0,"chest_1":0,"hair_2":0,"skin":12,"shoes_2":1,"skin_dad":0,"complexion_1":0,"bodyb_2":0,"hair_color_2":0,"bracelets_1":-1,"sex":0,"lipstick_2":0,"pants_2":2,"lip_thickness":0,"ears_1":0,"sun_2":0,"blush_3":0,"moles_2":0,"nose_2":0,"eye_color":0,"makeup_1":0,"chin_4":0,"torso_1":1250,"jaw_1":0,"hair_color_1":0,"face_md_weight":50,"face_3":5,"bodyb_3":-1,"chain_2":0,"watches_1":-1,"makeup_4":0,"bracelets_2":0,"tshirt_2":0,"makeup_2":0,"shoes_1":104,"eyebrows_1":0,"beard_3":0,"ears_2":0,"lipstick_3":0,"watches_2":-1,"eyebrows_2":0,"eyebrows_6":0,"decals_2":0}', '{}', '{}', '{}', '[{"status":true,"model":"clothingManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"boss"},{"status":true,"model":"divisionManagement"}]', '[{"status":true,"label":"Weazel Car"}]', '[]', '[{"name":"bread","status":true},{"name":"radio","status":true},{"name":"sprite","status":true},{"name":"handcuffkey","status":true},{"name":"fanta","status":true},{"name":"chocolate","status":true},{"name":"weapon_stungun","status":true},{"name":"handcuff","status":true},{"name":"chips","status":true}]'),
	(39, 'weazel', 5, 'boss', 'Administrator', 5500, '{"skin_dad":0,"cheeks_2":0,"bodyb_4":0,"chest_1":0,"pants_1":50,"tshirt_2":0,"nose_5":0,"chin_3":0,"makeup_1":0,"eyebrows_1":0,"hair_1":116,"bodyb_1":-1,"hair_color_1":0,"chin_1":0,"glasses_1":5,"face_md_weight":50,"watches_1":-1,"mask_1":0,"bracelets_1":-1,"beard_4":0,"eyebrows_6":0,"eyebrows_2":0,"age_2":0,"sun_1":0,"blush_1":0,"makeup_2":0,"beard_2":0,"bodyb_2":0,"skin_color":0,"complexion_2":0,"bracelets_2":0,"face_1":0,"eyebrows_4":0,"shoes_2":0,"bodyb_3":-1,"lipstick_2":0,"cheeks_3":0,"tshirt_1":31,"nose_3":0,"eye_squint":0,"glasses_2":5,"neck_thickness":0,"jaw_1":0,"nose_2":0,"nose_6":0,"blemishes_1":0,"face_2":21,"decals_1":0,"arms":35,"skin":12,"blush_2":0,"cheeks_1":0,"chain_2":0,"hair_2":0,"helmet_1":-1,"chest_2":0,"torso_2":2,"lip_thickness":0,"torso_1":102,"helmet_2":0,"mask_2":0,"face_3":5,"jaw_2":0,"lipstick_3":0,"chin_4":0,"beard_3":0,"bags_2":0,"skin_mom":21,"hair_color_2":0,"skin_md_weight":50,"sun_2":0,"nose_4":0,"eye_color":0,"ears_2":0,"bproof_1":0,"arms_2":0,"shoes_1":303,"lipstick_1":0,"eyebrows_5":0,"watches_2":-1,"ears_1":0,"sex":0,"chin_2":0,"beard_1":0,"pants_2":2,"blemishes_2":0,"moles_2":0,"nose_1":0,"chest_3":0,"lipstick_4":0,"mom":21,"makeup_4":0,"bproof_2":0,"bags_1":0,"complexion_1":0,"makeup_3":0,"age_1":0,"dad":0,"skin_opacity":0.3,"moles_1":0,"decals_2":0,"chain_1":0,"blush_3":0,"eyebrows_3":0}', '{}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"status":true,"label":"Weazel Car"}]', '[]', '[{"name":"bread","status":true},{"name":"radio","status":true},{"name":"chips","status":true},{"name":"handcuffkey","status":true},{"name":"sprite","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true},{"name":"fanta","status":true},{"name":"chocolate","status":true}]'),
	(40, 'offweazel', 1, 'tazevared', 'Off-Duty', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(41, 'offweazel', 2, 'sedabardar', 'Off-Duty', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(42, 'offweazel', 3, 'filmbardar', 'Off-Duty', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(43, 'offweazel', 4, 'moaven', 'Off-Duty', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(44, 'offweazel', 5, 'boss', 'Off-Duty', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(50, 'government', 0, 'agent', 'Employee', 2000, '{"chin_2":0,"glasses_1":0,"nose_3":3,"eyebrows_5":-2,"arms":12,"ears_2":0,"arms_2":0,"beard_3":27,"face_1":0,"chest_2":2,"lip_thickness":0,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":0,"sun_2":0,"mask_2":0,"glasses_2":0,"cheeks_1":0,"nose_1":-2,"sun_1":0,"age_1":0,"face_2":21,"dad":0,"complexion_1":0,"hair_1":54,"tshirt_2":4,"bodyb_4":0,"chin_4":0,"complexion_2":0,"mom":25,"chain_1":115,"chest_1":6,"age_2":0,"moles_2":0,"hair_color_1":27,"lipstick_1":0,"decals_1":0,"makeup_1":0,"eyebrows_3":0,"eyebrows_4":0,"bproof_1":75,"face_md_weight":81,"eye_squint":0,"shoes_1":10,"ears_1":-1,"bodyb_2":0,"bodyb_1":-1,"chin_3":0,"pants_2":11,"helmet_1":-1,"bracelets_2":0,"nose_5":0,"lipstick_3":0,"beard_4":0,"cheeks_3":0,"nose_6":0,"beard_1":11,"blemishes_2":0,"nose_2":0,"jaw_1":0,"face_3":5,"beard_2":"10","hair_color_2":29,"bodyb_3":-1,"blemishes_1":0,"sex":0,"watches_1":0,"eyebrows_2":7,"eye_color":2,"lipstick_4":0,"makeup_2":0,"chain_2":0,"bracelets_1":-1,"torso_1":27,"makeup_4":0,"watches_2":0,"bags_1":0,"torso_2":2,"chest_3":0,"bags_2":0,"tshirt_1":21,"blush_1":0,"hair_2":0,"eyebrows_6":-3,"neck_thickness":6,"pants_1":28,"helmet_2":0,"decals_2":0,"nose_4":4,"blush_2":0,"lipstick_2":0,"chin_1":0,"mask_1":260,"moles_1":0,"shoes_2":0,"jaw_2":0,"makeup_3":0}', '{}', '{}', '{}', '[]', '[{"label":"Dolat","status":true}]', '[]', '[{"status":true,"name":"radio"},{"status":true,"name":"weapon_stungun"}]'),
	(51, 'government', 3, 'boss', 'Governor', 5000, '{"nose_3":3,"chest_3":0,"bodyb_4":0,"chest_1":6,"pants_1":10,"torso_1":294,"nose_5":0,"chin_3":0,"makeup_1":0,"decals_1":0,"hair_1":54,"bodyb_1":-1,"hair_color_1":27,"chin_1":0,"glasses_1":0,"face_md_weight":81,"cheeks_1":0,"mask_1":267,"bracelets_1":-1,"beard_4":0,"eyebrows_6":-3,"eyebrows_2":7,"age_2":0,"sun_1":0,"blush_1":0,"makeup_2":0,"nose_2":0,"bodyb_2":0,"lipstick_1":0,"eyebrows_4":0,"shoes_2":0,"bodyb_3":-1,"lipstick_2":0,"lipstick_4":0,"complexion_1":0,"eye_squint":0,"glasses_2":0,"mask_2":0,"jaw_1":0,"decals_2":0,"nose_6":0,"moles_1":0,"face_2":21,"tshirt_2":0,"skin_md_weight":50,"skin":12,"blush_2":0,"sun_2":0,"chain_2":1,"hair_2":0,"cheeks_2":0,"chest_2":2,"torso_2":0,"watches_2":-1,"arms":12,"helmet_2":0,"beard_3":27,"neck_thickness":6,"complexion_2":0,"nose_4":4,"chin_4":0,"moles_2":0,"cheeks_3":0,"beard_2":"10","hair_color_2":29,"eye_color":2,"watches_1":-1,"makeup_4":0,"arms_2":0,"ears_2":0,"tshirt_1":31,"eyebrows_3":0,"shoes_1":10,"bags_2":0,"eyebrows_5":-2,"face_1":0,"ears_1":51,"sex":0,"chin_2":0,"beard_1":11,"pants_2":0,"blemishes_2":0,"face_3":5,"nose_1":-2,"age_1":0,"mom":25,"helmet_1":-1,"bproof_2":0,"bracelets_2":0,"bags_1":0,"lip_thickness":0,"makeup_3":0,"jaw_2":0,"dad":0,"blemishes_1":0,"bproof_1":75,"lipstick_3":0,"chain_1":361,"blush_3":0,"eyebrows_1":0}', '{"bodyb_1":-1,"tshirt_2":0,"blemishes_2":0,"lip_thickness":5,"bproof_1":75,"mask_2":0,"mask_1":0,"lipstick_4":0,"dad":0,"chest_3":0,"mom":0,"bags_1":0,"pants_1":24,"sex":0,"eye_squint":0,"eyebrows_5":-2,"neck_thickness":0,"lipstick_1":0,"bodyb_2":0,"eyebrows_1":0,"cheeks_2":0,"ears_2":0,"helmet_2":0,"bags_2":0,"nose_6":-8,"nose_5":0,"pants_2":5,"nose_4":3,"chain_2":0,"face_1":0,"sun_1":0,"bodyb_4":0,"beard_2":"5","cheeks_3":0,"arms":25,"makeup_4":0,"glasses_1":0,"jaw_2":0,"hair_1":482,"blemishes_1":0,"beard_1":11,"face_2":21,"torso_2":0,"glasses_2":0,"decals_1":304,"complexion_2":0,"complexion_1":0,"age_2":1,"bproof_2":0,"moles_2":0,"arms_2":0,"eyebrows_3":0,"jaw_1":0,"nose_3":7,"nose_1":-5,"beard_4":0,"eyebrows_2":0,"blush_1":0,"chest_1":0,"hair_2":0,"skin":12,"shoes_2":0,"skin_md_weight":44,"helmet_1":-1,"eyebrows_4":0,"hair_color_2":27,"decals_2":1,"bodyb_3":-1,"lipstick_2":0,"age_1":14,"chin_4":0,"ears_1":1,"sun_2":0,"blush_3":0,"chest_2":0,"nose_2":-4,"eye_color":0,"makeup_1":0,"chin_2":0,"torso_1":781,"chin_1":0,"hair_color_1":55,"face_md_weight":54,"face_3":5,"chin_3":0,"blush_2":0,"makeup_3":0,"bracelets_1":-1,"beard_3":1,"bracelets_2":0,"makeup_2":0,"shoes_1":303,"watches_1":-1,"tshirt_1":308,"chain_1":385,"lipstick_3":0,"watches_2":-1,"cheeks_1":0,"eyebrows_6":-6,"moles_1":0}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"divisionManagement","status":true}]', '[{"status":true,"label":"Dolat"},{"status":true,"label":"Bezn S650"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"radio"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"handcuff"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"sandwitch"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"chocolate"},{"status":true,"name":"sprite"},{"status":true,"name":"water"},{"status":true,"name":"chips"},{"status":true,"name":"bread"},{"status":true,"name":"cocacola"},{"status":true,"name":"carkey"},{"status":true,"name":"fanta"}]'),
	(52, 'government', 1, 'agent1', 'Assistant', 2500, '{"chin_2":0,"eye_squint":0,"nose_3":0,"eyebrows_5":8,"arms":1,"ears_2":0,"arms_2":0,"beard_3":0,"bags_1":0,"chest_2":0,"lip_thickness":0,"eyebrows_1":27,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":0,"helmet_2":0,"beard_2":10,"pants_1":28,"cheeks_1":0,"nose_1":0,"sun_1":0,"chest_3":0,"face_2":21,"dad":13,"complexion_1":0,"hair_1":0,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"complexion_2":0,"mom":22,"chain_1":115,"chest_1":0,"age_2":10,"torso_1":31,"hair_color_1":27,"lipstick_1":0,"decals_1":0,"makeup_1":0,"chin_1":0,"eyebrows_4":0,"face_1":0,"face_md_weight":63,"chain_2":1,"shoes_1":10,"hair_color_2":29,"bproof_1":0,"makeup_2":0,"bodyb_1":-1,"eyebrows_2":10,"helmet_1":-1,"bracelets_2":0,"nose_6":0,"watches_2":0,"beard_4":0,"neck_thickness":3,"cheeks_3":0,"beard_1":0,"bracelets_1":-1,"nose_2":0,"blush_1":0,"nose_4":0,"blemishes_2":0,"eye_color":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"jaw_2":0,"makeup_3":0,"face_3":5,"lipstick_4":0,"moles_2":0,"jaw_1":0,"pants_2":3,"watches_1":0,"makeup_4":0,"chin_3":0,"ears_1":-1,"torso_2":1,"glasses_1":8,"bags_2":0,"tshirt_1":31,"eyebrows_3":0,"hair_2":0,"bodyb_2":0,"glasses_2":0,"mask_2":0,"sun_2":0,"decals_2":0,"lipstick_3":0,"blush_2":0,"lipstick_2":0,"age_1":8,"mask_1":121,"moles_1":0,"shoes_2":0,"eyebrows_6":-10,"nose_5":0}', '{}', '{}', '{}', '[{"model":"boss","status":false},{"model":"clothingManagement","status":false},{"model":"divisionManagement","status":false},{"model":"heliManagement","status":false},{"model":"vehiclesManagement","status":false},{"model":"inventoryManagement","status":false}]', '[{"label":"Bezn S650","status":true},{"status":true,"label":"Dolat"}]', '[]', '[{"name":"pistol_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"weapon_stungun","status":true},{"name":"weapon_combatpistol","status":true},{"name":"handcuff","status":true},{"name":"radio","status":true}]'),
	(53, 'government', 2, 'agent2', 'Mayor', 3500, '{"chin_2":0,"eye_squint":0,"nose_3":0,"eyebrows_5":8,"arms":4,"ears_2":0,"arms_2":0,"beard_3":0,"bags_1":0,"chest_2":0,"lip_thickness":0,"eyebrows_1":27,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":0,"helmet_2":0,"beard_2":10,"pants_1":28,"cheeks_1":0,"nose_1":0,"sun_1":0,"chest_3":0,"face_2":21,"dad":13,"complexion_1":0,"hair_1":0,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"complexion_2":0,"mom":22,"chain_1":361,"chest_1":0,"age_2":10,"torso_1":294,"hair_color_1":27,"lipstick_1":0,"decals_1":0,"makeup_1":0,"chin_1":0,"eyebrows_4":0,"face_1":0,"face_md_weight":63,"chain_2":1,"shoes_1":10,"hair_color_2":29,"bproof_1":0,"makeup_2":0,"bodyb_1":-1,"eyebrows_2":10,"helmet_1":-1,"bracelets_2":0,"nose_6":0,"watches_2":0,"beard_4":0,"neck_thickness":3,"cheeks_3":0,"beard_1":0,"bracelets_1":-1,"nose_2":0,"blush_1":0,"nose_4":0,"blemishes_2":0,"eye_color":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"jaw_2":0,"makeup_3":0,"face_3":5,"lipstick_4":0,"moles_2":0,"jaw_1":0,"pants_2":0,"watches_1":0,"makeup_4":0,"chin_3":0,"ears_1":-1,"torso_2":0,"glasses_1":38,"bags_2":0,"tshirt_1":31,"eyebrows_3":0,"hair_2":0,"bodyb_2":0,"glasses_2":0,"mask_2":0,"sun_2":0,"decals_2":0,"lipstick_3":0,"blush_2":0,"lipstick_2":0,"age_1":8,"mask_1":266,"moles_1":0,"shoes_2":0,"eyebrows_6":-10,"nose_5":0}', '{}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"divisionManagement","status":true},{"model":"heliManagement","status":true},{"model":"inventoryManagement","status":true}]', '[{"status":true,"label":"Dolat"},{"status":true,"label":"Bezn S650"}]', '[]', '[{"name":"fanta","status":true},{"name":"water","status":true},{"name":"rifle_ammo","status":true},{"name":"weapon_combatpistol","status":true},{"name":"pistol_ammo","status":true},{"name":"weapon_stungun","status":true},{"name":"radio","status":true},{"name":"weapon_carbinerifle","status":true},{"name":"whiskey","status":true},{"name":"smg_ammo","status":true},{"name":"weapon_smg","status":true},{"name":"carkey","status":true},{"name":"handcuff","status":true},{"name":"handcuffkey","status":true}]'),
	(54, 'weazel', 0, 'tazevared', 'Trainee', 2000, '{"nose_2":0,"bracelets_1":-1,"lipstick_1":0,"sun_1":0,"bproof_1":156,"mask_2":2,"glasses_1":3,"nose_6":0,"complexion_1":0,"skin_dad":0,"cheeks_1":0,"hair_2":0,"chain_1":385,"blush_2":0,"eyebrows_5":10,"ears_1":1,"chin_4":0,"eyebrows_2":10,"eyebrows_1":0,"torso_2":3,"lip_thickness":6,"decals_2":0,"pants_2":0,"beard_3":0,"sun_2":0,"hair_color_1":1,"chest_1":0,"makeup_4":0,"mask_1":0,"nose_3":0,"face_md_weight":100,"arms":44,"moles_1":0,"age_2":0,"chain_2":0,"blemishes_2":0,"age_1":0,"bodyb_1":-1,"bodyb_3":-1,"beard_1":3,"face_2":21,"decals_1":0,"tshirt_1":15,"nose_1":5,"dad":0,"eye_squint":0,"tshirt_2":0,"bracelets_2":0,"hair_color_2":27,"cheeks_3":0,"cheeks_2":0,"ears_2":0,"hair_1":31,"nose_5":0,"bodyb_4":0,"helmet_1":-1,"beard_4":0,"makeup_3":0,"watches_1":-1,"eye_color":0,"lipstick_3":0,"sex":0,"jaw_1":0,"arms_2":0,"blush_1":0,"pants_1":370,"beard_2":"5","chest_2":0,"skin_mom":21,"chin_1":0,"face_1":0,"skin_opacity":0.3,"bproof_2":3,"nose_4":0,"makeup_1":0,"lipstick_4":0,"skin_md_weight":50,"chin_2":0,"glasses_2":0,"bodyb_2":0,"blush_3":0,"neck_thickness":0,"skin_color":0,"lipstick_2":0,"chin_3":0,"shoes_1":111,"eyebrows_6":-5,"face_3":5,"mom":21,"bags_2":0,"bags_1":0,"moles_2":0,"makeup_2":0,"shoes_2":0,"complexion_2":0,"blemishes_1":0,"watches_2":-1,"torso_1":111,"eyebrows_3":4,"chest_3":0,"jaw_2":0,"helmet_2":0,"skin":12,"eyebrows_4":0}', '{}', '{}', '{}', '[{"status":false,"model":"clothingManagement"},{"status":false,"model":"inventoryManagement"},{"status":false,"model":"vehiclesManagement"}]', '[{"status":true,"label":"Weazel Car"}]', '[]', '[{"status":true,"name":"radio"}]'),
	(55, 'offweazel', 0, 'tazevared', 'Off-Duty', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(56, 'bahamas', 0, 'eployee', 'Employee', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(57, 'bahamas', 1, 'employee', 'Garson', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(58, 'bahamas', 2, 'employee', 'BadiGard', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(59, 'bahamas', 3, 'employee', 'dj', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(60, 'bahamas', 4, 'employee', 'Assistant', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(61, 'bahamas', 5, 'boss', 'Boss', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(72, 'semsary', 0, 'rank0', 'karmand', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(73, 'semsary', 1, 'rank1', 'moaven', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(74, 'semsary', 2, 'boss', 'semsar', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(75, 'police', 1, 'cadet', 'ROOKIE', 2000, '{"makeup_3":0,"makeup_1":0,"beard_3":0,"shoes_1":51,"lipstick_3":0,"sex":0,"nose_4":0,"sun_1":0,"nose_3":0,"watches_2":-1,"glasses_2":4,"eyebrows_3":63,"blemishes_1":0,"bracelets_1":-1,"bags_1":176,"torso_1":1246,"face_3":5,"nose_2":0,"bodyb_3":-1,"chest_2":0,"bodyb_1":-1,"hair_color_2":1,"bproof_2":0,"arms":6,"eyebrows_4":0,"beard_2":0,"chain_1":397,"dad":0,"bracelets_2":0,"lipstick_2":0,"chin_4":-4,"bags_2":0,"decals_1":0,"decals_2":0,"bodyb_4":0,"blemishes_2":0,"age_1":1,"mask_1":0,"complexion_1":0,"skin_mom":21,"eyebrows_1":12,"chest_1":0,"skin_dad":0,"mom":20,"torso_2":9,"eyebrows_6":0,"nose_6":0,"cheeks_1":2,"lipstick_4":0,"face_md_weight":50,"blush_1":0,"skin_md_weight":50,"chin_1":6,"hair_2":0,"mask_2":0,"chest_3":0,"nose_1":0,"lipstick_1":0,"ears_2":0,"eye_color":3,"eyebrows_2":10,"face_2":21,"skin_color":0,"shoes_2":0,"hair_color_1":29,"nose_5":0,"sun_2":0,"jaw_2":0,"age_2":0,"skin":12,"chain_2":0,"helmet_1":252,"hair_1":109,"cheeks_3":1,"tshirt_2":0,"arms_2":0,"complexion_2":0,"chin_3":5,"makeup_2":0,"pants_2":3,"neck_thickness":0,"face_1":0,"beard_4":0,"pants_1":539,"watches_1":-1,"ears_1":-1,"helmet_2":0,"beard_1":0,"bodyb_2":0,"tshirt_1":15,"bproof_1":223,"moles_1":0,"moles_2":0,"eyebrows_5":0,"jaw_1":3,"lip_thickness":-2,"makeup_4":0,"eye_squint":0,"glasses_1":3,"chin_2":0,"cheeks_2":0,"blush_2":0,"skin_opacity":0.3,"blush_3":0}', '{"torso_1":1247,"bags_1":175,"eyebrows_1":0,"skin_md_weight":50,"ears_1":-1,"age_2":0,"blush_1":0,"hair_2":0,"chest_2":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":0,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":0,"face_1":0,"nose_5":0,"eye_color":0,"face_3":5,"beard_3":10,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"eyebrows_6":0,"arms":1,"face_md_weight":50,"hair_1":18,"eyebrows_4":0,"bproof_1":189,"lipstick_1":0,"blemishes_1":0,"bracelets_2":0,"beard_1":10,"nose_2":0,"makeup_3":0,"pants_1":539,"nose_4":0,"sex":0,"lip_thickness":0,"torso_2":0,"bodyb_1":-1,"chain_2":0,"chin_3":0,"bodyb_2":0,"skin":12,"skin_color":0,"nose_3":0,"makeup_1":0,"makeup_4":0,"eye_squint":0,"makeup_2":0,"hair_color_1":10,"beard_2":10,"arms_2":0,"mom":21,"bodyb_3":-1,"skin_opacity":0.3,"skin_dad":0,"helmet_1":39,"nose_6":0,"shoes_2":0,"bags_2":0,"decals_1":0,"mask_1":358,"pants_2":0,"chin_2":0,"moles_2":0,"sun_1":0,"chest_1":0,"sun_2":0,"lipstick_3":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"bproof_2":1,"shoes_1":54,"lipstick_4":0,"hair_color_2":10,"skin_mom":21,"dad":0,"nose_1":0,"chain_1":397,"blush_2":0,"glasses_1":15,"blush_3":0,"age_1":0,"cheeks_2":0,"jaw_1":0,"decals_2":0,"helmet_2":0,"complexion_1":0,"cheeks_3":0,"beard_4":0,"chest_3":0,"lipstick_2":0,"tshirt_1":15,"mask_2":0,"neck_thickness":0}', '{"arms":31,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":421,"bproof_2":0,"lip_thickness":-10,"glasses_2":0,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":11,"nose_6":0,"makeup_4":29,"bproof_1":229,"skin":12,"torso_1":1640,"mom":21,"lipstick_1":1,"pants_1":253,"face_md_weight":2,"sex":1,"eyebrows_6":3,"beard_2":0,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"bracelets_2":0,"skin_md_weight":45,"ears_2":0,"bracelets_1":-1,"bodyb_3":-1,"chain_1":465,"blush_1":1,"nose_2":5,"bodyb_1":-1,"mask_2":0,"nose_4":1,"age_1":0,"complexion_1":0,"decals_2":0,"chest_2":0,"arms_2":0,"complexion_2":0,"ears_1":0,"watches_1":0,"face_2":21,"eyebrows_5":-1,"chin_2":2,"makeup_3":24,"tshirt_1":152,"shoes_2":0,"blemishes_1":0,"sun_2":0,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_2":0,"eye_squint":0,"chest_1":0,"bodyb_4":0,"nose_1":-2,"helmet_1":-1,"blush_2":4,"nose_5":-2,"moles_1":0,"eye_color":3,"moles_2":0,"makeup_2":10,"lipstick_2":4,"cheeks_1":-2,"eyebrows_1":32,"cheeks_3":3,"lipstick_4":0,"hair_color_2":19,"hair_color_1":54,"watches_2":0,"nose_3":2,"pants_2":0,"mask_1":0,"blush_3":24,"bodyb_2":0,"torso_2":0,"eyebrows_2":10,"helmet_2":-1,"jaw_2":-10,"blemishes_2":0,"age_2":0,"beard_1":0,"dad":12,"decals_1":0,"beard_4":0,"bags_2":0,"chin_4":-10,"face_3":6,"chest_3":0,"hair_1":349,"chin_3":-4}', '{}', '[]', '[{"status":true,"label":"vvpi"}]', '[]', '[{"name":"weapon_stungun","status":true},{"name":"radio","status":true},{"name":"weapon_pistol","status":true},{"name":"weapon_snspistol","status":true},{"name":"pistol_ammo","status":true}]'),
	(76, 'police', 2, 'po1', 'OFFICER I', 2500, '{"pants_2":3,"lipstick_1":0,"bodyb_3":-1,"decals_1":289,"dad":0,"jaw_2":0,"skin_dad":0,"nose_1":0,"eyebrows_6":0,"nose_6":0,"arms_2":0,"bproof_1":182,"eyebrows_5":0,"lipstick_4":0,"eye_squint":0,"eyebrows_2":10,"moles_1":0,"bodyb_4":0,"blush_2":0,"nose_4":0,"makeup_4":0,"chin_3":5,"decals_2":0,"ears_2":-1,"lip_thickness":-2,"lipstick_2":0,"hair_2":0,"skin_opacity":0.3,"lipstick_3":0,"helmet_2":-1,"makeup_3":0,"torso_1":1249,"neck_thickness":0,"moles_2":0,"watches_2":-1,"blush_3":0,"beard_3":0,"nose_5":0,"age_1":1,"nose_3":0,"shoes_1":51,"makeup_2":0,"ears_1":-1,"face_1":0,"glasses_1":5,"makeup_1":0,"shoes_2":0,"pants_1":539,"blush_1":0,"skin_color":0,"bodyb_2":0,"chin_1":6,"cheeks_3":1,"beard_2":0,"age_2":0,"jaw_1":3,"chest_3":0,"sun_2":0,"eyebrows_4":0,"cheeks_2":0,"face_3":5,"eyebrows_3":63,"bags_1":176,"skin":12,"blemishes_2":0,"bproof_2":0,"chain_2":0,"eyebrows_1":12,"bags_2":0,"mask_1":0,"complexion_2":0,"hair_1":109,"tshirt_2":0,"complexion_1":0,"glasses_2":0,"skin_md_weight":50,"skin_mom":21,"chest_1":0,"face_md_weight":50,"helmet_1":-1,"nose_2":0,"hair_color_2":1,"mask_2":0,"bracelets_1":-1,"beard_4":0,"blemishes_1":0,"chin_4":-4,"chin_2":0,"face_2":21,"mom":20,"sex":0,"tshirt_1":15,"bracelets_2":0,"chain_1":397,"chest_2":0,"beard_1":0,"eye_color":3,"sun_1":0,"bodyb_1":-1,"cheeks_1":2,"arms":0,"watches_1":-1,"hair_color_1":29,"torso_2":9}', '{"bracelets_1":-1,"eyebrows_6":10,"bodyb_1":-1,"face_2":21,"age_1":0,"neck_thickness":-10,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1210,"glasses_2":0,"lipstick_1":0,"torso_2":0,"ears_2":-1,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":0,"mask_2":0,"arms":0,"skin_md_weight":50,"chin_3":0,"lipstick_2":0,"chest_3":0,"age_2":0,"face_1":0,"sex":0,"bracelets_2":0,"nose_2":1,"beard_3":9,"mom":12,"nose_4":-7,"cheeks_1":10,"face_3":5,"jaw_2":7,"cheeks_2":-10,"dad":40,"beard_1":0,"bodyb_3":-1,"decals_2":0,"hair_2":0,"ears_1":-1,"shoes_2":0,"sun_2":0,"lipstick_4":0,"sun_1":0,"nose_6":-10,"beard_4":0,"bags_1":176,"hair_color_2":17,"eyebrows_5":10,"shoes_1":51,"bproof_2":0,"nose_5":-2,"moles_1":0,"blemishes_1":0,"eyebrows_4":0,"complexion_2":0,"chest_2":0,"hair_color_1":45,"lip_thickness":0,"nose_1":-10,"jaw_1":-1,"bodyb_2":0,"chain_2":0,"hair_1":77,"chin_2":-9,"chin_1":-1,"bags_2":0,"glasses_1":5,"arms_2":0,"helmet_2":-1,"watches_2":-1,"cheeks_3":10,"eye_color":5,"makeup_2":0,"pants_2":0,"skin_mom":21,"makeup_3":0,"helmet_1":-1,"complexion_1":0,"bproof_1":169,"tshirt_1":15,"chest_1":0,"pants_1":539,"blush_3":0,"blush_1":0,"chain_1":0,"eyebrows_3":0,"mask_1":0,"moles_2":0,"blush_2":0,"eye_squint":-4,"skin_dad":0,"eyebrows_1":9,"face_md_weight":50,"tshirt_2":0,"nose_3":10}', '{"arms":44,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":114,"bproof_2":7,"bags_2":0,"glasses_2":2,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":9,"blush_3":24,"makeup_4":29,"bproof_1":234,"skin":12,"torso_1":1640,"mom":21,"lipstick_1":1,"pants_1":136,"face_md_weight":2,"skin_dad":0,"sex":1,"eyebrows_6":3,"chin_2":2,"sun_1":0,"nose_6":0,"eyebrows_1":32,"face_1":0,"chain_1":465,"makeup_1":7,"beard_3":0,"age_2":0,"neck_thickness":0,"ears_2":0,"nose_3":2,"bodyb_3":-1,"face_2":21,"blush_1":1,"nose_2":5,"bodyb_1":-1,"bracelets_1":-1,"nose_4":1,"beard_2":0,"complexion_1":0,"decals_2":0,"blemishes_1":0,"bodyb_4":0,"complexion_2":0,"hair_color_2":19,"face_3":6,"skin_color":0,"eyebrows_5":-1,"chin_3":-4,"makeup_3":24,"tshirt_1":35,"shoes_2":0,"blush_2":4,"bracelets_2":0,"lipstick_3":54,"cheeks_2":-2,"eye_color":3,"nose_5":-2,"eye_squint":0,"age_1":0,"mask_2":2,"sun_2":0,"helmet_1":-1,"nose_1":-2,"lip_thickness":-10,"eyebrows_2":10,"dad":12,"skin_mom":21,"makeup_2":10,"lipstick_2":4,"cheeks_1":-2,"moles_1":0,"skin_md_weight":45,"lipstick_4":0,"cheeks_3":3,"hair_color_1":54,"watches_2":0,"arms_2":0,"pants_2":0,"mask_1":0,"watches_1":0,"bodyb_2":0,"torso_2":0,"moles_2":0,"helmet_2":-1,"jaw_2":-10,"blemishes_2":0,"chest_3":0,"beard_1":0,"chest_1":0,"decals_1":321,"beard_4":0,"chain_2":0,"chin_4":-10,"chest_2":0,"skin_opacity":0.3,"hair_1":349,"ears_1":0}', '{}', '[]', '[{"label":"vvpi","status":true},{"status":true,"label":"bmw km100"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"pistol_ammo"}]'),
	(77, 'police', 3, 'po2', 'OFFICER II', 2500, '{"pants_2":3,"lipstick_1":0,"bodyb_3":-1,"decals_1":290,"dad":0,"jaw_2":0,"skin_dad":0,"nose_1":0,"eyebrows_6":0,"nose_6":0,"arms_2":0,"bproof_1":182,"eyebrows_5":0,"lipstick_4":0,"eye_squint":0,"eyebrows_2":10,"moles_1":0,"bodyb_4":0,"blush_2":0,"nose_4":0,"makeup_4":0,"chin_3":5,"decals_2":0,"ears_2":-1,"lip_thickness":-2,"lipstick_2":0,"hair_2":0,"skin_opacity":0.3,"lipstick_3":0,"helmet_2":-1,"makeup_3":0,"torso_1":1249,"neck_thickness":0,"moles_2":0,"watches_2":-1,"blush_3":0,"beard_3":0,"nose_5":0,"age_1":1,"nose_3":0,"shoes_1":97,"makeup_2":0,"ears_1":-1,"face_1":0,"glasses_1":5,"makeup_1":0,"shoes_2":0,"pants_1":539,"blush_1":0,"skin_color":0,"bodyb_2":0,"chin_1":6,"cheeks_3":1,"beard_2":0,"age_2":0,"jaw_1":3,"chest_3":0,"sun_2":0,"eyebrows_4":0,"cheeks_2":0,"face_3":5,"eyebrows_3":63,"bags_1":176,"skin":12,"blemishes_2":0,"bproof_2":0,"chain_2":0,"eyebrows_1":12,"bags_2":0,"mask_1":0,"complexion_2":0,"hair_1":109,"tshirt_2":0,"complexion_1":0,"glasses_2":0,"skin_md_weight":50,"skin_mom":21,"chest_1":0,"face_md_weight":50,"helmet_1":-1,"nose_2":0,"hair_color_2":1,"mask_2":0,"bracelets_1":-1,"beard_4":0,"blemishes_1":0,"chin_4":-4,"chin_2":0,"face_2":21,"mom":20,"sex":0,"tshirt_1":15,"bracelets_2":0,"chain_1":397,"chest_2":0,"beard_1":0,"eye_color":3,"sun_1":0,"bodyb_1":-1,"cheeks_1":2,"arms":0,"watches_1":-1,"hair_color_1":29,"torso_2":9}', '{"torso_1":1247,"bags_1":174,"eyebrows_1":0,"skin_md_weight":50,"ears_1":-1,"age_2":0,"blush_1":0,"hair_2":0,"chest_2":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":0,"chin_4":0,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":0,"face_1":0,"nose_5":0,"eye_color":0,"face_3":5,"beard_3":10,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"eyebrows_6":0,"arms":1,"face_md_weight":50,"hair_1":18,"eyebrows_4":0,"bproof_1":189,"lipstick_1":0,"blemishes_1":0,"bracelets_2":0,"beard_1":10,"nose_2":0,"makeup_3":0,"pants_1":539,"nose_4":0,"sex":0,"lip_thickness":0,"torso_2":0,"bodyb_1":-1,"chain_2":0,"chin_3":0,"bodyb_2":0,"skin":12,"skin_color":0,"nose_3":0,"makeup_1":0,"makeup_4":0,"eye_squint":0,"makeup_2":0,"hair_color_1":10,"beard_2":10,"arms_2":0,"mom":21,"bodyb_3":-1,"skin_opacity":0.3,"skin_dad":0,"helmet_1":39,"nose_6":0,"shoes_2":0,"bags_2":0,"decals_1":0,"mask_1":358,"pants_2":0,"chin_2":0,"moles_2":0,"sun_1":0,"chest_1":0,"sun_2":0,"lipstick_3":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"bproof_2":1,"shoes_1":97,"lipstick_4":0,"hair_color_2":10,"skin_mom":21,"dad":0,"nose_1":0,"chain_1":397,"blush_2":0,"glasses_1":15,"blush_3":0,"age_1":0,"cheeks_2":0,"jaw_1":0,"decals_2":0,"helmet_2":0,"complexion_1":0,"cheeks_3":0,"beard_4":0,"chest_3":0,"lipstick_2":0,"tshirt_1":15,"mask_2":0,"neck_thickness":0}', '{"arms":44,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":114,"bproof_2":7,"lip_thickness":-10,"glasses_2":2,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":25,"nose_6":0,"makeup_4":29,"bproof_1":234,"skin":12,"torso_1":1640,"mom":21,"lipstick_1":1,"pants_1":136,"face_md_weight":2,"sex":1,"eyebrows_6":3,"beard_2":0,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"bracelets_2":0,"skin_md_weight":45,"ears_2":0,"bracelets_1":-1,"bodyb_3":-1,"chain_1":465,"blush_1":1,"nose_2":5,"bodyb_1":-1,"mask_2":2,"nose_4":1,"age_1":0,"complexion_1":0,"decals_2":1,"chest_2":0,"arms_2":0,"complexion_2":0,"ears_1":0,"watches_1":0,"face_2":21,"eyebrows_5":-1,"chin_2":2,"makeup_3":24,"tshirt_1":35,"shoes_2":0,"blemishes_1":0,"sun_2":0,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_2":0,"eye_squint":0,"chest_1":0,"bodyb_4":0,"nose_1":-2,"helmet_1":-1,"blush_2":4,"nose_5":-2,"moles_1":0,"eye_color":3,"moles_2":0,"makeup_2":10,"lipstick_2":4,"cheeks_1":-2,"eyebrows_1":32,"cheeks_3":3,"lipstick_4":0,"hair_color_2":19,"hair_color_1":54,"watches_2":0,"nose_3":2,"pants_2":0,"mask_1":0,"blush_3":24,"bodyb_2":0,"torso_2":0,"eyebrows_2":10,"helmet_2":-1,"jaw_2":-10,"blemishes_2":0,"age_2":0,"beard_1":0,"dad":12,"decals_1":320,"beard_4":0,"bags_2":0,"chin_4":-10,"face_3":6,"chest_3":0,"hair_1":349,"chin_3":-4}', '{}', '[]', '[{"status":true,"label":"vvpi"},{"status":true,"label":"bmw km100"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"headbag"},{"status":true,"name":"handcuff"},{"status":true,"name":"radio"},{"status":true,"name":"weapon_snspistol"}]'),
	(78, 'police', 4, 'po3', 'OFFICER III', 2500, '{"pants_2":3,"lipstick_1":0,"bodyb_3":-1,"decals_1":291,"dad":0,"jaw_2":0,"skin_dad":0,"nose_1":0,"eyebrows_6":0,"nose_6":0,"arms_2":0,"bproof_1":182,"eyebrows_5":0,"lipstick_4":0,"eye_squint":0,"eyebrows_2":10,"moles_1":0,"bodyb_4":0,"blush_2":0,"nose_4":0,"makeup_4":0,"chin_3":5,"decals_2":0,"ears_2":-1,"lip_thickness":-2,"lipstick_2":0,"hair_2":0,"skin_opacity":0.3,"lipstick_3":0,"helmet_2":0,"makeup_3":0,"torso_1":1249,"neck_thickness":0,"moles_2":0,"watches_2":-1,"blush_3":0,"beard_3":0,"nose_5":0,"age_1":1,"nose_3":0,"shoes_1":51,"makeup_2":0,"ears_1":-1,"face_1":0,"glasses_1":5,"makeup_1":0,"shoes_2":0,"pants_1":539,"blush_1":0,"skin_color":0,"bodyb_2":0,"chin_1":6,"cheeks_3":1,"beard_2":0,"age_2":0,"jaw_1":3,"chest_3":0,"sun_2":0,"eyebrows_4":0,"cheeks_2":0,"face_3":5,"eyebrows_3":63,"bags_1":176,"skin":12,"blemishes_2":0,"bproof_2":0,"chain_2":0,"eyebrows_1":12,"bags_2":0,"mask_1":0,"complexion_2":0,"hair_1":109,"tshirt_2":0,"complexion_1":0,"glasses_2":0,"skin_md_weight":50,"skin_mom":21,"chest_1":0,"face_md_weight":50,"helmet_1":-1,"nose_2":0,"hair_color_2":1,"mask_2":0,"bracelets_1":-1,"beard_4":0,"blemishes_1":0,"chin_4":-4,"chin_2":0,"face_2":21,"mom":20,"sex":0,"tshirt_1":15,"bracelets_2":0,"chain_1":397,"chest_2":0,"beard_1":0,"eye_color":3,"sun_1":0,"bodyb_1":-1,"cheeks_1":2,"arms":0,"watches_1":-1,"hair_color_1":29,"torso_2":9}', '{"torso_1":1249,"bags_1":174,"eyebrows_1":0,"skin_md_weight":50,"ears_1":-1,"age_2":0,"blush_1":0,"hair_2":0,"chest_2":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":0,"chin_4":0,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":0,"face_1":0,"nose_5":0,"eye_color":0,"face_3":5,"beard_3":10,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"eyebrows_6":0,"arms":0,"face_md_weight":50,"hair_1":18,"eyebrows_4":0,"bproof_1":189,"lipstick_1":0,"blemishes_1":0,"bracelets_2":0,"beard_1":10,"nose_2":0,"makeup_3":0,"pants_1":539,"nose_4":0,"sex":0,"lip_thickness":0,"torso_2":0,"bodyb_1":-1,"chain_2":0,"chin_3":0,"bodyb_2":0,"skin":12,"skin_color":0,"nose_3":0,"makeup_1":0,"makeup_4":0,"eye_squint":0,"makeup_2":0,"hair_color_1":10,"beard_2":10,"arms_2":0,"mom":21,"bodyb_3":-1,"skin_opacity":0.3,"skin_dad":0,"helmet_1":39,"nose_6":0,"shoes_2":0,"bags_2":0,"decals_1":0,"mask_1":358,"pants_2":0,"chin_2":0,"moles_2":0,"sun_1":0,"chest_1":0,"sun_2":0,"lipstick_3":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"bproof_2":1,"shoes_1":51,"lipstick_4":0,"hair_color_2":10,"skin_mom":21,"dad":0,"nose_1":0,"chain_1":397,"blush_2":0,"glasses_1":15,"blush_3":0,"age_1":0,"cheeks_2":0,"jaw_1":0,"decals_2":0,"helmet_2":0,"complexion_1":0,"cheeks_3":0,"beard_4":0,"chest_3":0,"lipstick_2":0,"tshirt_1":15,"mask_2":0,"neck_thickness":0}', '{"arms":44,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":114,"bproof_2":7,"bags_2":0,"glasses_2":8,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":25,"blush_3":24,"skin_md_weight":45,"bproof_1":234,"skin":12,"torso_1":1640,"mom":21,"lipstick_1":1,"pants_1":136,"face_md_weight":2,"sex":1,"eyebrows_6":3,"chin_2":2,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"nose_6":0,"eyebrows_1":32,"ears_2":0,"hair_color_2":19,"bodyb_3":-1,"bracelets_2":0,"blush_1":1,"nose_2":5,"bodyb_1":-1,"bracelets_1":-1,"nose_4":1,"chin_3":-4,"complexion_1":0,"decals_2":2,"blemishes_1":0,"nose_3":2,"complexion_2":0,"face_3":6,"watches_1":0,"nose_5":-2,"eyebrows_5":-1,"bodyb_4":0,"makeup_3":24,"tshirt_1":35,"shoes_2":0,"ears_1":0,"blush_2":4,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_1":465,"eye_squint":0,"chest_1":0,"face_2":21,"helmet_1":-1,"dad":12,"moles_2":0,"eye_color":3,"lip_thickness":-10,"eyebrows_2":10,"age_2":0,"arms_2":0,"lipstick_2":4,"chain_2":0,"age_1":0,"helmet_2":-1,"lipstick_4":0,"makeup_4":29,"hair_color_1":54,"watches_2":0,"chest_2":0,"cheeks_3":3,"mask_1":0,"makeup_2":10,"bodyb_2":0,"torso_2":9,"moles_1":0,"sun_2":0,"jaw_2":-10,"blemishes_2":0,"chest_3":0,"beard_1":0,"beard_2":0,"decals_1":321,"beard_4":0,"cheeks_1":-2,"chin_4":-10,"pants_2":4,"mask_2":2,"hair_1":349,"nose_1":-2}', '{}', '[]', '[{"status":true,"label":"vvpi"},{"label":"Urus","status":true},{"label":"bmw km100","status":true}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"radio"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"pistol_ammo"}]'),
	(79, 'police', 5, 'posenior', 'SINIOR OFFICER', 2800, '{"pants_2":3,"lipstick_1":0,"bodyb_3":-1,"decals_1":292,"dad":0,"jaw_2":0,"skin_dad":0,"nose_1":0,"eyebrows_6":0,"nose_6":0,"arms_2":0,"bproof_1":182,"eyebrows_5":0,"lipstick_4":0,"eye_squint":0,"eyebrows_2":10,"moles_1":0,"bodyb_4":0,"blush_2":0,"nose_4":0,"makeup_4":0,"chin_3":5,"decals_2":0,"ears_2":0,"lip_thickness":-2,"lipstick_2":0,"hair_2":0,"skin_opacity":0.3,"lipstick_3":0,"helmet_2":-1,"makeup_3":0,"torso_1":1249,"neck_thickness":0,"moles_2":0,"watches_2":-1,"blush_3":0,"beard_3":0,"nose_5":0,"age_1":1,"nose_3":0,"shoes_1":51,"makeup_2":0,"ears_1":-1,"face_1":0,"glasses_1":5,"makeup_1":0,"shoes_2":0,"pants_1":539,"blush_1":0,"skin_color":0,"bodyb_2":0,"chin_1":6,"cheeks_3":1,"beard_2":0,"age_2":0,"jaw_1":3,"chest_3":0,"sun_2":0,"eyebrows_4":0,"cheeks_2":0,"face_3":5,"eyebrows_3":63,"bags_1":177,"skin":12,"blemishes_2":0,"bproof_2":0,"chain_2":0,"eyebrows_1":12,"bags_2":0,"mask_1":0,"complexion_2":0,"hair_1":109,"tshirt_2":0,"complexion_1":0,"glasses_2":0,"skin_md_weight":50,"skin_mom":21,"chest_1":0,"face_md_weight":50,"helmet_1":-1,"nose_2":0,"hair_color_2":1,"mask_2":0,"bracelets_1":-1,"beard_4":0,"blemishes_1":0,"chin_4":-4,"chin_2":0,"face_2":21,"mom":20,"sex":0,"tshirt_1":15,"bracelets_2":0,"chain_1":0,"chest_2":0,"beard_1":0,"eye_color":3,"sun_1":0,"bodyb_1":-1,"cheeks_1":2,"arms":0,"watches_1":-1,"hair_color_1":29,"torso_2":9}', '{"shoes_2":0,"bodyb_3":-1,"tshirt_2":0,"beard_2":10,"sun_1":0,"makeup_1":0,"jaw_2":-1,"complexion_2":0,"chin_1":7,"cheeks_1":0,"tshirt_1":15,"skin_md_weight":50,"neck_thickness":-2,"hair_1":654,"cheeks_3":0,"nose_1":-10,"moles_2":0,"nose_4":-10,"blemishes_1":0,"ears_1":-1,"beard_4":0,"face_2":21,"torso_2":0,"makeup_2":0,"chest_1":0,"decals_1":0,"jaw_1":-8,"face_3":5,"chain_2":0,"bags_2":0,"blush_2":0,"mom":36,"bracelets_2":0,"bodyb_1":-1,"skin_color":0,"glasses_2":0,"bodyb_2":0,"sun_2":0,"bproof_1":169,"chin_3":0,"makeup_4":0,"moles_1":0,"skin":12,"eyebrows_5":-2,"eyebrows_4":0,"beard_3":0,"nose_6":0,"skin_dad":0,"hair_color_2":28,"bodyb_4":0,"bags_1":180,"shoes_1":24,"lipstick_1":0,"cheeks_2":0,"ears_2":0,"helmet_1":125,"face_1":0,"skin_opacity":0.3,"makeup_3":0,"bracelets_1":-1,"nose_3":0,"face_md_weight":100,"age_2":10,"mask_2":0,"glasses_1":5,"skin_mom":21,"eyebrows_2":10,"beard_1":11,"mask_1":0,"chain_1":0,"eyebrows_6":0,"nose_5":-4,"pants_2":1,"complexion_1":0,"chin_2":6,"eye_squint":0,"dad":19,"watches_2":-1,"blush_3":0,"lipstick_4":0,"nose_2":-1,"hair_color_1":0,"chin_4":0,"eyebrows_1":30,"blush_1":0,"lipstick_2":0,"pants_1":130,"lipstick_3":0,"sex":0,"decals_2":0,"lip_thickness":-3,"hair_2":0,"chest_3":0,"arms_2":0,"blemishes_2":0,"bproof_2":0,"age_1":1,"arms":1,"eye_color":2,"chest_2":0,"helmet_2":0,"eyebrows_3":0,"watches_1":-1,"torso_1":1214}', '{"arms":36,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":114,"bproof_2":1,"lip_thickness":-10,"glasses_2":8,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":25,"nose_6":0,"makeup_4":29,"bproof_1":242,"skin":12,"torso_1":1639,"mom":21,"lipstick_1":1,"pants_1":136,"face_md_weight":2,"sex":1,"eyebrows_6":3,"beard_2":0,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"bracelets_2":0,"skin_md_weight":45,"ears_2":0,"bracelets_1":-1,"bodyb_3":-1,"chain_1":465,"blush_1":1,"nose_2":5,"bodyb_1":-1,"mask_2":2,"nose_4":1,"age_1":0,"complexion_1":0,"decals_2":7,"chest_2":0,"arms_2":0,"complexion_2":0,"ears_1":0,"watches_1":0,"face_2":21,"eyebrows_5":-1,"chin_2":2,"makeup_3":24,"tshirt_1":35,"shoes_2":0,"blemishes_1":0,"sun_2":0,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_2":0,"eye_squint":0,"chest_1":0,"bodyb_4":0,"nose_1":-2,"helmet_1":-1,"blush_2":4,"nose_5":-2,"moles_1":0,"eye_color":3,"moles_2":0,"makeup_2":10,"lipstick_2":4,"cheeks_1":-2,"eyebrows_1":32,"cheeks_3":3,"lipstick_4":0,"hair_color_2":19,"hair_color_1":54,"watches_2":0,"nose_3":2,"pants_2":4,"mask_1":0,"blush_3":24,"bodyb_2":0,"torso_2":9,"eyebrows_2":10,"helmet_2":-1,"jaw_2":-10,"blemishes_2":0,"age_2":0,"beard_1":0,"dad":12,"decals_1":321,"beard_4":0,"bags_2":0,"chin_4":-10,"face_3":6,"chest_3":0,"hair_1":349,"chin_3":-4}', '{}', '[]', '[{"label":"charger","status":true},{"label":"vvpi","status":true},{"status":true,"label":"bmw km100"},{"status":true,"label":"Urus"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"phone"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"headbag"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"radio"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"weapon_smg"}]'),
	(80, 'police', 6, 'sergeant', 'SERGEANT', 3000, '{"bracelets_1":-1,"eyebrows_6":10,"bodyb_1":-1,"face_2":21,"age_1":0,"neck_thickness":-10,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1210,"glasses_2":0,"lipstick_1":0,"torso_2":4,"ears_2":-1,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":0,"mask_2":0,"arms":0,"skin_md_weight":50,"chin_3":0,"lipstick_2":0,"chest_3":0,"age_2":0,"face_1":0,"sex":0,"bracelets_2":0,"nose_2":1,"beard_3":9,"mom":12,"nose_4":-7,"cheeks_1":10,"face_3":5,"jaw_2":7,"cheeks_2":-10,"dad":40,"beard_1":0,"bodyb_3":-1,"decals_2":0,"hair_2":0,"ears_1":-1,"shoes_2":0,"sun_2":0,"lipstick_4":0,"sun_1":0,"nose_6":-10,"beard_4":0,"bags_1":177,"hair_color_2":17,"eyebrows_5":10,"shoes_1":51,"bproof_2":0,"nose_5":-2,"moles_1":0,"blemishes_1":0,"eyebrows_4":0,"complexion_2":0,"chest_2":0,"hair_color_1":45,"lip_thickness":0,"nose_1":-10,"jaw_1":-1,"bodyb_2":0,"chain_2":0,"hair_1":77,"chin_2":-9,"chin_1":-1,"bags_2":0,"glasses_1":5,"arms_2":0,"helmet_2":0,"watches_2":-1,"cheeks_3":10,"eye_color":5,"makeup_2":0,"pants_2":0,"skin_mom":21,"makeup_3":0,"helmet_1":-1,"complexion_1":0,"bproof_1":169,"tshirt_1":15,"chest_1":0,"pants_1":539,"blush_3":0,"blush_1":0,"chain_1":0,"eyebrows_3":0,"mask_1":0,"moles_2":0,"blush_2":0,"eye_squint":-4,"skin_dad":0,"eyebrows_1":9,"face_md_weight":50,"tshirt_2":0,"nose_3":10}', '{"bracelets_1":-1,"eyebrows_6":10,"bodyb_1":-1,"face_2":21,"age_1":0,"neck_thickness":-10,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1210,"glasses_2":0,"lipstick_1":0,"torso_2":4,"ears_2":-1,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":0,"mask_2":0,"arms":0,"skin_md_weight":50,"chin_3":0,"lipstick_2":0,"chest_3":0,"age_2":0,"face_1":0,"sex":0,"bracelets_2":0,"nose_2":1,"beard_3":9,"mom":12,"nose_4":-7,"cheeks_1":10,"face_3":5,"jaw_2":7,"cheeks_2":-10,"dad":40,"beard_1":0,"bodyb_3":-1,"decals_2":0,"hair_2":0,"ears_1":-1,"shoes_2":0,"sun_2":0,"lipstick_4":0,"sun_1":0,"nose_6":-10,"beard_4":0,"bags_1":177,"hair_color_2":17,"eyebrows_5":10,"shoes_1":51,"bproof_2":0,"nose_5":-2,"moles_1":0,"blemishes_1":0,"eyebrows_4":0,"complexion_2":0,"chest_2":0,"hair_color_1":45,"lip_thickness":0,"nose_1":-10,"jaw_1":-1,"bodyb_2":0,"chain_2":0,"hair_1":77,"chin_2":-9,"chin_1":-1,"bags_2":0,"glasses_1":5,"arms_2":0,"helmet_2":0,"watches_2":-1,"cheeks_3":10,"eye_color":5,"makeup_2":0,"pants_2":0,"skin_mom":21,"makeup_3":0,"helmet_1":-1,"complexion_1":0,"bproof_1":169,"tshirt_1":15,"chest_1":0,"pants_1":539,"blush_3":0,"blush_1":0,"chain_1":0,"eyebrows_3":0,"mask_1":0,"moles_2":0,"blush_2":0,"eye_squint":-4,"skin_dad":0,"eyebrows_1":9,"face_md_weight":50,"tshirt_2":0,"nose_3":10}', '{"arms":36,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":114,"bproof_2":0,"lip_thickness":-10,"glasses_2":8,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":25,"nose_6":0,"makeup_4":29,"bproof_1":226,"skin":12,"torso_1":1639,"mom":21,"lipstick_1":1,"pants_1":136,"face_md_weight":2,"sex":1,"eyebrows_6":3,"beard_2":0,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"bracelets_2":0,"skin_md_weight":45,"ears_2":0,"bracelets_1":-1,"bodyb_3":-1,"chain_1":465,"blush_1":1,"nose_2":5,"bodyb_1":-1,"mask_2":2,"nose_4":1,"age_1":0,"complexion_1":0,"decals_2":11,"chest_2":0,"arms_2":0,"complexion_2":0,"ears_1":0,"watches_1":0,"face_2":21,"eyebrows_5":-1,"chin_2":2,"makeup_3":24,"tshirt_1":35,"shoes_2":0,"blemishes_1":0,"sun_2":0,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_2":0,"eye_squint":0,"chest_1":0,"bodyb_4":0,"nose_1":-2,"helmet_1":-1,"blush_2":4,"nose_5":-2,"moles_1":0,"eye_color":3,"moles_2":0,"makeup_2":10,"lipstick_2":4,"cheeks_1":-2,"eyebrows_1":32,"cheeks_3":3,"lipstick_4":0,"hair_color_2":19,"hair_color_1":54,"watches_2":0,"nose_3":2,"pants_2":4,"mask_1":0,"blush_3":24,"bodyb_2":0,"torso_2":9,"eyebrows_2":10,"helmet_2":-1,"jaw_2":-10,"blemishes_2":0,"age_2":0,"beard_1":0,"dad":12,"decals_1":321,"beard_4":0,"bags_2":0,"chin_4":-10,"face_3":6,"chest_3":0,"hair_1":349,"chin_3":-4}', '{}', '[]', '[{"status":true,"label":"charger"},{"status":true,"label":"vvpi"},{"status":true,"label":"bmw km100"},{"status":true,"label":"Urus"},{"status":true,"label":"poldubs"},{"status":true,"label":"Van"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"radio"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"pistol_ammo"}]'),
	(81, 'police', 7, 'sergeant2', 'Sergeant II', 3200, '{"pants_2":3,"lipstick_1":0,"bodyb_3":-1,"decals_1":292,"dad":0,"jaw_2":0,"skin_dad":0,"nose_1":0,"eyebrows_6":0,"nose_6":0,"arms_2":0,"bproof_1":182,"eyebrows_5":0,"lipstick_4":0,"eye_squint":0,"eyebrows_2":10,"moles_1":0,"bodyb_4":0,"blush_2":0,"nose_4":0,"makeup_4":0,"chin_3":5,"decals_2":0,"ears_2":-1,"lip_thickness":-2,"lipstick_2":0,"hair_2":0,"skin_opacity":0.3,"lipstick_3":0,"helmet_2":0,"makeup_3":0,"torso_1":1249,"neck_thickness":0,"moles_2":0,"watches_2":-1,"blush_3":0,"beard_3":0,"nose_5":0,"age_1":1,"nose_3":0,"shoes_1":54,"makeup_2":0,"ears_1":-1,"face_1":0,"glasses_1":5,"makeup_1":0,"shoes_2":0,"pants_1":539,"blush_1":0,"skin_color":0,"bodyb_2":0,"chin_1":6,"cheeks_3":1,"beard_2":0,"age_2":0,"jaw_1":3,"chest_3":0,"sun_2":0,"eyebrows_4":0,"cheeks_2":0,"face_3":5,"eyebrows_3":63,"bags_1":176,"skin":12,"blemishes_2":0,"bproof_2":0,"chain_2":0,"eyebrows_1":12,"bags_2":0,"mask_1":0,"complexion_2":0,"hair_1":109,"tshirt_2":0,"complexion_1":0,"glasses_2":0,"skin_md_weight":50,"skin_mom":21,"chest_1":0,"face_md_weight":50,"helmet_1":-1,"nose_2":0,"hair_color_2":1,"mask_2":0,"bracelets_1":-1,"beard_4":0,"blemishes_1":0,"chin_4":-4,"chin_2":0,"face_2":21,"mom":20,"sex":0,"tshirt_1":15,"bracelets_2":0,"chain_1":397,"chest_2":0,"beard_1":0,"eye_color":3,"sun_1":0,"bodyb_1":-1,"cheeks_1":2,"arms":0,"watches_1":-1,"hair_color_1":29,"torso_2":9}', '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":539,"neck_thickness":-2,"nose_3":0,"bproof_2":3,"beard_2":10,"skin_opacity":0.3,"arms":0,"age_1":1,"sex":0,"torso_1":1249,"mask_2":0,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"lipstick_3":0,"bracelets_1":-1,"nose_5":-4,"nose_2":-1,"bags_1":177,"lip_thickness":-3,"jaw_1":-8,"skin_dad":0,"moles_2":0,"chest_2":0,"mom":36,"glasses_2":0,"bodyb_4":0,"bracelets_2":0,"blush_1":0,"hair_color_2":28,"tshirt_2":0,"age_2":10,"dad":19,"bproof_1":184,"complexion_2":0,"makeup_2":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":125,"eyebrows_5":-2,"face_2":21,"face_1":0,"eyebrows_3":0,"eye_color":2,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"skin":12,"face_3":5,"beard_4":0,"nose_4":-10,"chain_1":397,"lipstick_2":0,"chin_2":6,"decals_2":0,"bodyb_1":-1,"eyebrows_1":30,"skin_md_weight":50,"mask_1":358,"cheeks_2":0,"sun_1":0,"chin_1":7,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"glasses_1":5,"helmet_2":0,"pants_2":0,"nose_6":0,"sun_2":0,"jaw_2":-1,"eye_squint":0,"torso_2":0,"beard_3":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"decals_1":292,"hair_1":654,"watches_1":-1,"chin_4":0,"nose_1":-10,"bodyb_2":0,"ears_2":-1,"blemishes_2":0,"shoes_1":54,"ears_1":-1,"face_md_weight":100,"chest_1":0,"complexion_1":0}', '{"arms":31,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":421,"bproof_2":0,"bags_2":0,"glasses_2":0,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":24,"blush_3":24,"skin_md_weight":45,"bproof_1":0,"skin":12,"torso_1":1641,"mom":21,"lipstick_1":1,"pants_1":253,"face_md_weight":2,"sex":1,"eyebrows_6":3,"chin_2":2,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"nose_6":0,"eyebrows_1":32,"ears_2":0,"hair_color_2":19,"bodyb_3":-1,"bracelets_2":0,"blush_1":1,"nose_2":5,"bodyb_1":-1,"bracelets_1":-1,"nose_4":1,"chin_3":-4,"complexion_1":0,"decals_2":3,"blemishes_1":0,"nose_3":2,"complexion_2":0,"face_3":6,"watches_1":0,"nose_5":-2,"eyebrows_5":-1,"bodyb_4":0,"makeup_3":24,"tshirt_1":189,"shoes_2":0,"ears_1":0,"blush_2":4,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_1":465,"eye_squint":0,"chest_1":0,"face_2":21,"helmet_1":-1,"dad":12,"moles_2":0,"eye_color":3,"lip_thickness":-10,"eyebrows_2":10,"age_2":0,"arms_2":0,"lipstick_2":4,"chain_2":0,"age_1":0,"helmet_2":-1,"lipstick_4":0,"makeup_4":29,"hair_color_1":54,"watches_2":0,"chest_2":0,"cheeks_3":3,"mask_1":0,"makeup_2":10,"bodyb_2":0,"torso_2":0,"moles_1":0,"sun_2":0,"jaw_2":-10,"blemishes_2":0,"chest_3":0,"beard_1":0,"beard_2":0,"decals_1":321,"beard_4":0,"cheeks_1":-2,"chin_4":-10,"pants_2":0,"mask_2":2,"hair_1":349,"nose_1":-2}', '{}', '[]', '[{"status":true,"label":"charger"},{"status":true,"label":"vvpi"},{"status":true,"label":"poldubs"},{"status":true,"label":"Yamaha r1"},{"status":true,"label":"Urus"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"handcuff"},{"status":true,"name":"radio"},{"status":true,"name":"water"},{"status":true,"name":"handcuffkey"}]'),
	(82, 'police', 8, 'lieutenant', 'LIEUTENANT', 3500, '{"pants_2":3,"lipstick_1":0,"bodyb_3":-1,"decals_1":293,"dad":0,"jaw_2":0,"skin_dad":0,"nose_1":0,"eyebrows_6":0,"nose_6":0,"arms_2":0,"bproof_1":182,"eyebrows_5":0,"lipstick_4":0,"eye_squint":0,"eyebrows_2":10,"moles_1":0,"bodyb_4":0,"blush_2":0,"nose_4":0,"makeup_4":0,"chin_3":5,"decals_2":0,"ears_2":0,"lip_thickness":-2,"lipstick_2":0,"hair_2":0,"skin_opacity":0.3,"lipstick_3":0,"helmet_2":-1,"makeup_3":0,"torso_1":1250,"neck_thickness":0,"moles_2":0,"watches_2":-1,"blush_3":0,"beard_3":0,"nose_5":0,"age_1":1,"nose_3":0,"shoes_1":51,"makeup_2":0,"ears_1":-1,"face_1":0,"glasses_1":5,"makeup_1":0,"shoes_2":0,"pants_1":539,"blush_1":0,"skin_color":0,"bodyb_2":0,"chin_1":6,"cheeks_3":1,"beard_2":0,"age_2":0,"jaw_1":3,"chest_3":0,"sun_2":0,"eyebrows_4":0,"cheeks_2":0,"face_3":5,"eyebrows_3":63,"bags_1":176,"skin":12,"blemishes_2":0,"bproof_2":0,"chain_2":0,"eyebrows_1":12,"bags_2":0,"mask_1":358,"complexion_2":0,"hair_1":109,"tshirt_2":0,"complexion_1":0,"glasses_2":0,"skin_md_weight":50,"skin_mom":21,"chest_1":0,"face_md_weight":50,"helmet_1":-1,"nose_2":0,"hair_color_2":1,"mask_2":0,"bracelets_1":-1,"beard_4":0,"blemishes_1":0,"chin_4":-4,"chin_2":0,"face_2":21,"mom":20,"sex":0,"tshirt_1":15,"bracelets_2":0,"chain_1":397,"chest_2":0,"beard_1":0,"eye_color":3,"sun_1":0,"bodyb_1":-1,"cheeks_1":2,"arms":1,"watches_1":-1,"hair_color_1":29,"torso_2":9}', '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":539,"neck_thickness":-2,"nose_3":0,"bproof_2":3,"beard_2":10,"skin_opacity":0.3,"arms":1,"age_1":1,"sex":0,"torso_1":1250,"mask_2":0,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"lipstick_3":0,"bracelets_1":-1,"nose_5":-4,"nose_2":-1,"bags_1":176,"lip_thickness":-3,"jaw_1":-8,"skin_dad":0,"moles_2":0,"chest_2":0,"mom":36,"glasses_2":0,"bodyb_4":0,"bracelets_2":0,"blush_1":0,"hair_color_2":28,"tshirt_2":0,"age_2":10,"dad":19,"bproof_1":184,"complexion_2":0,"makeup_2":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":-2,"face_2":21,"face_1":0,"eyebrows_3":0,"eye_color":2,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"skin":12,"face_3":5,"beard_4":0,"nose_4":-10,"chain_1":397,"lipstick_2":0,"chin_2":6,"decals_2":0,"bodyb_1":-1,"eyebrows_1":30,"skin_md_weight":50,"mask_1":358,"cheeks_2":0,"sun_1":0,"chin_1":7,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"glasses_1":5,"helmet_2":0,"pants_2":0,"nose_6":0,"sun_2":0,"jaw_2":-1,"eye_squint":0,"torso_2":0,"beard_3":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"decals_1":293,"hair_1":654,"watches_1":-1,"chin_4":0,"nose_1":-10,"bodyb_2":0,"ears_2":0,"blemishes_2":0,"shoes_1":51,"ears_1":-1,"face_md_weight":100,"chest_1":0,"complexion_1":0}', '{"arms":23,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":421,"bproof_2":0,"bags_2":0,"glasses_2":0,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":24,"blush_3":24,"skin_md_weight":45,"bproof_1":233,"skin":12,"torso_1":1638,"mom":21,"lipstick_1":1,"pants_1":253,"face_md_weight":2,"sex":1,"eyebrows_6":3,"chin_2":2,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"nose_6":0,"eyebrows_1":32,"ears_2":0,"hair_color_2":19,"bodyb_3":-1,"bracelets_2":0,"blush_1":1,"nose_2":5,"bodyb_1":-1,"bracelets_1":-1,"nose_4":1,"chin_3":-4,"complexion_1":0,"decals_2":0,"blemishes_1":0,"nose_3":2,"complexion_2":0,"face_3":6,"watches_1":0,"nose_5":-2,"eyebrows_5":-1,"bodyb_4":0,"makeup_3":24,"tshirt_1":159,"shoes_2":0,"ears_1":0,"blush_2":4,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_1":465,"eye_squint":0,"chest_1":0,"face_2":21,"helmet_1":-1,"dad":12,"moles_2":0,"eye_color":3,"lip_thickness":-10,"eyebrows_2":10,"age_2":0,"arms_2":0,"lipstick_2":4,"chain_2":0,"age_1":0,"helmet_2":-1,"lipstick_4":0,"makeup_4":29,"hair_color_1":54,"watches_2":0,"chest_2":0,"cheeks_3":3,"mask_1":0,"makeup_2":10,"bodyb_2":0,"torso_2":0,"moles_1":0,"sun_2":0,"jaw_2":-10,"blemishes_2":0,"chest_3":0,"beard_1":0,"beard_2":0,"decals_1":0,"beard_4":0,"cheeks_1":-2,"chin_4":-10,"pants_2":0,"mask_2":2,"hair_1":349,"nose_1":-2}', '{}', '[]', '[{"status":true,"label":"charger"},{"status":true,"label":"vvpi"},{"status":true,"label":"Van"},{"status":true,"label":"poldubs"},{"status":true,"label":"Urus"},{"status":true,"label":"Yamaha r1"},{"status":true,"label":"bmw km100"},{"status":true,"label":"Corvet"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"radio"}]'),
	(83, 'police', 9, 'captain', 'Lieutenant II', 3800, '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":10,"neck_thickness":-2,"nose_3":0,"bproof_2":0,"beard_2":10,"skin_opacity":0.3,"arms":41,"age_1":1,"sex":0,"torso_1":1214,"mask_2":0,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"lipstick_3":0,"bracelets_1":-1,"nose_5":-4,"nose_2":-1,"bags_1":176,"lip_thickness":-3,"jaw_1":-8,"skin_dad":0,"moles_2":0,"chest_2":0,"mom":36,"glasses_2":0,"bodyb_4":0,"bracelets_2":0,"blush_1":0,"hair_color_2":28,"tshirt_2":0,"age_2":10,"dad":19,"bproof_1":164,"complexion_2":0,"makeup_2":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":-2,"face_2":21,"face_1":0,"eyebrows_3":0,"eye_color":2,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"skin":12,"face_3":5,"beard_4":0,"nose_4":-10,"chain_1":397,"lipstick_2":0,"chin_2":6,"decals_2":0,"bodyb_1":-1,"eyebrows_1":30,"skin_md_weight":50,"mask_1":358,"cheeks_2":0,"sun_1":0,"chin_1":7,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"glasses_1":5,"helmet_2":-1,"pants_2":0,"nose_6":0,"sun_2":0,"jaw_2":-1,"eye_squint":0,"torso_2":2,"beard_3":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"decals_1":0,"hair_1":654,"watches_1":-1,"chin_4":0,"nose_1":-10,"bodyb_2":0,"ears_2":0,"blemishes_2":0,"shoes_1":24,"ears_1":-1,"face_md_weight":100,"chest_1":0,"complexion_1":0}', '{"bags_2":0,"complexion_1":0,"makeup_4":0,"watches_1":-1,"chin_2":-10,"neck_thickness":10,"complexion_2":10,"bproof_2":0,"beard_2":10,"skin_opacity":0.3,"arms":33,"age_1":0,"sex":0,"torso_1":1211,"mask_2":0,"chest_2":0,"blemishes_2":0,"face_md_weight":57,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":10,"sun_2":0,"hair_color_2":3,"mask_1":358,"nose_5":0,"lipstick_3":0,"jaw_2":0,"age_2":10,"pants_1":180,"moles_1":0,"glasses_1":5,"shoes_1":53,"makeup_2":0,"glasses_2":0,"nose_2":0,"eyebrows_3":0,"blush_1":0,"lip_thickness":0,"tshirt_2":0,"mom":45,"dad":10,"bodyb_4":0,"bracelets_1":-1,"skin_dad":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":0,"face_2":21,"beard_3":0,"lipstick_1":0,"eye_color":12,"makeup_3":0,"tshirt_1":15,"face_3":5,"watches_2":-1,"skin":12,"blush_2":0,"beard_4":0,"nose_4":0,"chain_1":397,"lipstick_2":0,"skin_color":0,"chain_2":0,"bodyb_1":-1,"eye_squint":0,"skin_md_weight":50,"moles_2":0,"cheeks_2":0,"sun_1":0,"chin_1":0,"blemishes_1":0,"cheeks_3":5,"eyebrows_6":10,"bracelets_2":0,"helmet_2":-1,"pants_2":0,"nose_6":0,"nose_3":0,"ears_2":0,"eyebrows_1":33,"torso_2":1,"lipstick_4":0,"beard_1":11,"arms_2":0,"hair_color_1":2,"decals_1":0,"hair_1":0,"bags_1":176,"chin_4":0,"nose_1":1,"bodyb_2":0,"face_1":0,"decals_2":0,"chest_3":0,"ears_1":-1,"jaw_1":-10,"chest_1":0,"bproof_1":164}', '{"arms":27,"hair_2":0,"bags_1":0,"jaw_1":-3,"shoes_1":421,"bproof_2":0,"bags_2":0,"glasses_2":0,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":0,"blush_3":24,"skin_md_weight":45,"bproof_1":233,"skin":12,"torso_1":1642,"mom":21,"lipstick_1":1,"pants_1":47,"face_md_weight":2,"sex":1,"eyebrows_6":3,"chin_2":2,"sun_1":0,"face_1":0,"makeup_1":7,"beard_3":0,"nose_6":0,"eyebrows_1":32,"ears_2":0,"hair_color_2":19,"bodyb_3":-1,"bracelets_2":0,"blush_1":1,"nose_2":5,"bodyb_1":-1,"bracelets_1":-1,"nose_4":1,"chin_3":-4,"complexion_1":0,"decals_2":0,"blemishes_1":0,"nose_3":2,"complexion_2":0,"face_3":6,"watches_1":0,"nose_5":-2,"eyebrows_5":-1,"bodyb_4":0,"makeup_3":24,"tshirt_1":159,"shoes_2":0,"ears_1":0,"blush_2":4,"lipstick_3":54,"cheeks_2":-2,"neck_thickness":0,"chain_1":0,"eye_squint":0,"chest_1":0,"face_2":21,"helmet_1":-1,"dad":12,"moles_2":0,"eye_color":3,"lip_thickness":-10,"eyebrows_2":10,"age_2":0,"arms_2":0,"lipstick_2":4,"chain_2":0,"age_1":0,"helmet_2":-1,"lipstick_4":0,"makeup_4":29,"hair_color_1":54,"watches_2":0,"chest_2":0,"cheeks_3":3,"mask_1":0,"makeup_2":10,"bodyb_2":0,"torso_2":9,"moles_1":0,"sun_2":0,"jaw_2":-10,"blemishes_2":0,"chest_3":0,"beard_1":0,"beard_2":0,"decals_1":0,"beard_4":0,"cheeks_1":-2,"chin_4":-10,"pants_2":0,"mask_2":2,"hair_1":349,"nose_1":-2}', '{}', '[]', '[{"label":"charger","status":true},{"label":"vvpi","status":true},{"label":"Van","status":true},{"label":"bmw km100","status":true},{"label":"Yamaha r1","status":true},{"label":"riot2","status":true},{"label":"poldubs","status":true},{"label":"Urus","status":true},{"label":"fhcal","status":true}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"headbag"},{"status":true,"name":"radio"},{"status":true,"name":"weapon_carbinerifle"}]'),
	(84, 'police', 10, 'boss', 'Captain', 4000, '{"arms":1,"hair_2":0,"bags_1":176,"jaw_1":-10,"shoes_1":54,"bproof_2":0,"lip_thickness":0,"glasses_2":0,"chin_1":0,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":0,"blush_3":0,"skin_md_weight":50,"bproof_1":224,"skin":12,"torso_1":1235,"eyebrows_2":10,"lipstick_1":0,"pants_1":539,"face_md_weight":57,"skin_dad":0,"sex":0,"eyebrows_6":10,"beard_2":10,"sun_1":0,"age_2":10,"sun_2":0,"face_1":0,"makeup_4":0,"makeup_1":0,"beard_3":0,"nose_5":0,"makeup_2":0,"ears_2":0,"moles_1":0,"bodyb_3":-1,"face_2":21,"blush_1":0,"nose_2":0,"bodyb_1":-1,"bracelets_1":-1,"nose_4":0,"mask_2":0,"complexion_1":0,"decals_2":0,"chest_2":0,"hair_color_2":3,"complexion_2":10,"moles_2":0,"face_3":5,"skin_color":0,"eyebrows_5":0,"torso_2":5,"makeup_3":0,"tshirt_1":15,"shoes_2":0,"blush_2":0,"chain_1":397,"lipstick_3":0,"cheeks_2":0,"eye_color":12,"bracelets_2":0,"eye_squint":0,"age_1":0,"nose_3":0,"mom":45,"chest_3":0,"bags_2":0,"chest_1":0,"blemishes_1":0,"nose_1":1,"bodyb_4":0,"arms_2":0,"lipstick_2":0,"cheeks_1":0,"nose_6":0,"dad":10,"lipstick_4":0,"cheeks_3":5,"hair_color_1":2,"watches_2":-1,"hair_1":0,"pants_2":0,"mask_1":358,"ears_1":0,"bodyb_2":0,"skin_mom":21,"chain_2":0,"helmet_2":-1,"jaw_2":0,"blemishes_2":0,"helmet_1":-1,"beard_1":11,"neck_thickness":10,"decals_1":295,"beard_4":0,"chin_2":-10,"chin_4":0,"watches_1":-1,"skin_opacity":0.3,"eyebrows_1":33,"chin_3":10}', '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":33,"neck_thickness":-2,"nose_3":0,"bproof_2":0,"beard_2":10,"skin_opacity":0.3,"arms":1,"age_1":1,"sex":0,"torso_1":1235,"mask_2":0,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"lipstick_3":0,"bracelets_1":-1,"nose_5":-4,"nose_2":-1,"bags_1":176,"lip_thickness":-3,"jaw_1":-8,"skin_dad":0,"moles_2":0,"chest_2":0,"mom":36,"glasses_2":0,"bodyb_4":0,"bracelets_2":0,"blush_1":0,"hair_color_2":28,"tshirt_2":0,"age_2":10,"dad":19,"bproof_1":165,"complexion_2":0,"makeup_2":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":-2,"face_2":21,"face_1":0,"eyebrows_3":0,"eye_color":2,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"skin":12,"face_3":5,"beard_4":0,"nose_4":-10,"chain_1":397,"lipstick_2":0,"chin_2":6,"decals_2":0,"bodyb_1":-1,"eyebrows_1":30,"skin_md_weight":50,"mask_1":358,"cheeks_2":0,"sun_1":0,"chin_1":7,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"glasses_1":0,"helmet_2":-1,"pants_2":0,"nose_6":0,"sun_2":0,"jaw_2":-1,"eye_squint":0,"torso_2":5,"beard_3":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"decals_1":295,"hair_1":654,"watches_1":-1,"chin_4":0,"nose_1":-10,"bodyb_2":0,"ears_2":0,"blemishes_2":0,"shoes_1":96,"ears_1":0,"face_md_weight":100,"chest_1":0,"complexion_1":0}', '{"arms":31,"hair_2":0,"bags_1":255,"jaw_1":-3,"shoes_1":52,"bproof_2":0,"bags_2":0,"glasses_2":0,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":11,"blush_3":24,"makeup_4":29,"bproof_1":272,"skin":12,"torso_1":1630,"mom":21,"lipstick_1":1,"pants_1":253,"face_md_weight":2,"skin_dad":0,"sex":1,"eyebrows_6":3,"chin_2":2,"sun_1":0,"nose_6":0,"eyebrows_1":32,"face_1":0,"chain_1":465,"makeup_1":7,"beard_3":0,"age_2":0,"neck_thickness":0,"ears_2":0,"nose_3":2,"bodyb_3":-1,"face_2":21,"blush_1":1,"nose_2":5,"bodyb_1":-1,"bracelets_1":-1,"nose_4":1,"beard_2":0,"complexion_1":0,"decals_2":0,"blemishes_1":0,"bodyb_4":0,"complexion_2":0,"hair_color_2":19,"face_3":6,"skin_color":0,"eyebrows_5":-1,"chin_3":-4,"makeup_3":24,"tshirt_1":14,"shoes_2":0,"blush_2":4,"bracelets_2":0,"lipstick_3":54,"cheeks_2":-2,"eye_color":3,"nose_5":-2,"eye_squint":0,"age_1":0,"mask_2":2,"sun_2":0,"helmet_1":-1,"nose_1":-2,"lip_thickness":-10,"eyebrows_2":10,"dad":12,"skin_mom":21,"makeup_2":10,"lipstick_2":4,"cheeks_1":-2,"moles_1":0,"skin_md_weight":45,"lipstick_4":0,"cheeks_3":3,"hair_color_1":54,"watches_2":0,"arms_2":0,"pants_2":0,"mask_1":0,"watches_1":0,"bodyb_2":0,"torso_2":5,"moles_2":0,"helmet_2":0,"jaw_2":-10,"blemishes_2":0,"chest_3":0,"beard_1":0,"chest_1":0,"decals_1":311,"beard_4":0,"chain_2":0,"chin_4":-10,"chest_2":0,"skin_opacity":0.3,"hair_1":349,"ears_1":0}', '{"lipstick_1":0,"watches_1":0,"shoes_1":65,"chin_3":0,"pants_1":30,"skin_opacity":0.3,"lipstick_3":0,"face_md_weight":50,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"mom":37,"watches_2":0,"makeup_3":0,"lipstick_2":0,"chin_2":0,"shoes_2":4,"beard_1":3,"beard_4":0,"cheeks_1":-3,"chain_2":0,"helmet_2":0,"dad":19,"nose_2":2,"chain_1":469,"eyebrows_6":0,"eye_squint":0,"mask_2":0,"ears_2":0,"age_1":0,"decals_1":311,"nose_1":-4,"torso_1":103,"beard_2":10,"moles_2":0,"chest_3":0,"nose_6":0,"arms":40,"blush_3":0,"lipstick_4":0,"blemishes_1":0,"bags_1":0,"blush_2":0,"arms_2":0,"chest_2":0,"bracelets_2":0,"skin_mom":21,"eyebrows_3":0,"chin_4":0,"pants_2":0,"nose_3":7,"jaw_2":0,"complexion_1":0,"bags_2":0,"face_1":0,"complexion_2":0,"glasses_2":1,"tshirt_1":15,"face_2":21,"face_3":6,"bodyb_4":0,"bodyb_1":-1,"chin_1":0,"moles_1":0,"bproof_2":3,"bproof_1":233,"hair_color_2":0,"hair_1":280,"skin_dad":0,"age_2":0,"glasses_1":43,"mask_1":185,"beard_3":0,"lip_thickness":0,"eye_color":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":0,"skin_color":0,"hair_color_1":0,"torso_2":3,"sun_2":0,"makeup_1":0,"sex":1,"makeup_4":0,"eyebrows_2":10,"nose_4":5,"eyebrows_5":0,"hair_2":0,"skin":12,"bracelets_1":-1,"cheeks_3":0,"jaw_1":0,"makeup_2":0,"nose_5":-4,"helmet_1":116,"cheeks_2":0,"decals_2":0,"eyebrows_1":0}', '[]', '[{"status":true,"label":"charger"},{"status":true,"label":"vvpi"},{"status":true,"label":"Van"},{"status":true,"label":"bmw km100"},{"status":true,"label":"Yamaha r1"},{"status":true,"label":"Urus"},{"status":true,"label":"Corvet"},{"status":true,"label":"poldubs"},{"status":true,"label":"riot2"},{"status":true,"label":"fhcal"}]', '[]', '[{"status":true,"name":"weapon_stungun"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"phone"},{"status":true,"name":"radio"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"handcuff"},{"status":true,"name":"orange"},{"status":true,"name":"headbag"}]'),
	(85, 'police', 11, 'boss', 'Commander', 4200, '{"torso_1":1250,"bags_1":176,"eyebrows_1":0,"skin_md_weight":50,"ears_1":-1,"age_2":0,"blush_1":0,"hair_2":0,"chest_2":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":0,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":0,"face_1":0,"nose_5":0,"eye_color":0,"face_3":5,"beard_3":10,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"eyebrows_6":0,"arms":1,"face_md_weight":50,"hair_1":18,"eyebrows_4":0,"bproof_1":223,"lipstick_1":0,"blemishes_1":0,"bracelets_2":0,"beard_1":10,"nose_2":0,"makeup_3":0,"pants_1":539,"nose_4":0,"sex":0,"lip_thickness":0,"torso_2":0,"bodyb_1":-1,"chain_2":0,"chin_3":0,"bodyb_2":0,"skin":12,"skin_color":0,"nose_3":0,"makeup_1":0,"makeup_4":0,"eye_squint":0,"makeup_2":0,"hair_color_1":10,"beard_2":10,"arms_2":0,"mom":21,"bodyb_3":-1,"skin_opacity":0.3,"skin_dad":0,"helmet_1":-1,"nose_6":0,"shoes_2":0,"bags_2":0,"decals_1":296,"mask_1":0,"pants_2":0,"chin_2":0,"moles_2":0,"sun_1":0,"chest_1":0,"sun_2":0,"lipstick_3":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"bproof_2":0,"shoes_1":51,"lipstick_4":0,"hair_color_2":10,"skin_mom":21,"dad":0,"nose_1":0,"chain_1":397,"blush_2":0,"glasses_1":5,"blush_3":0,"age_1":0,"cheeks_2":0,"jaw_1":0,"decals_2":0,"helmet_2":0,"complexion_1":0,"cheeks_3":0,"beard_4":0,"chest_3":0,"lipstick_2":0,"tshirt_1":15,"mask_2":0,"neck_thickness":0}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":0,"cheeks_3":0,"blemishes_1":0,"shoes_1":10,"blush_2":0,"nose_5":0,"age_2":0,"neck_thickness":0,"lipstick_2":0,"beard_3":0,"moles_2":0,"cheeks_1":0,"age_1":0,"chest_1":0,"makeup_2":0,"lipstick_3":0,"eye_squint":0,"face_1":0,"eyebrows_6":7,"helmet_1":-1,"tshirt_1":72,"dad":2,"torso_2":7,"arms":28,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":0,"bags_1":180,"sun_1":0,"bodyb_4":0,"ears_2":0,"glasses_1":8,"face_md_weight":50,"mask_1":354,"face_3":5,"bodyb_2":0,"bracelets_1":-1,"blemishes_2":0,"chin_4":0,"blush_1":0,"nose_3":-10,"chest_2":0,"skin":12,"sex":0,"bags_2":0,"mask_2":1,"tshirt_2":3,"jaw_2":0,"blush_3":0,"makeup_3":0,"chest_3":0,"chin_1":2,"eyebrows_2":0,"jaw_1":-3,"shoes_2":0,"hair_2":0,"lipstick_1":0,"decals_2":0,"hair_color_2":0,"bodyb_1":-1,"bproof_1":0,"chain_2":0,"eye_color":2,"lip_thickness":7,"mom":23,"bracelets_2":0,"eyebrows_5":5,"makeup_4":0,"hair_1":99,"nose_4":0,"chin_3":0,"arms_2":0,"bproof_2":0,"lipstick_4":0,"nose_1":-10,"eyebrows_3":0,"bodyb_3":-1,"nose_2":1,"chin_2":0,"cheeks_2":0,"chain_1":397,"decals_1":0,"beard_2":0,"hair_color_1":0,"skin_md_weight":50,"eyebrows_1":0,"pants_1":24,"moles_1":0,"pants_2":0,"sun_2":0,"face_2":21,"helmet_2":0,"beard_1":0,"watches_2":-1,"glasses_2":3,"torso_1":1221}', '{"arms":23,"hair_2":0,"bags_1":254,"jaw_1":-3,"shoes_1":421,"bproof_2":0,"bags_2":0,"glasses_2":0,"chin_1":2,"tshirt_2":0,"eyebrows_3":54,"eyebrows_4":0,"glasses_1":11,"blush_3":24,"makeup_4":29,"bproof_1":271,"skin":12,"torso_1":1642,"mom":21,"lipstick_1":1,"pants_1":253,"face_md_weight":2,"skin_dad":0,"sex":1,"eyebrows_6":3,"chin_2":2,"sun_1":0,"nose_6":0,"eyebrows_1":32,"face_1":0,"chain_1":465,"makeup_1":7,"beard_3":0,"age_2":0,"neck_thickness":0,"ears_2":0,"nose_3":2,"bodyb_3":-1,"face_2":21,"blush_1":1,"nose_2":5,"bodyb_1":-1,"bracelets_1":-1,"nose_4":1,"beard_2":0,"complexion_1":0,"decals_2":0,"blemishes_1":0,"bodyb_4":0,"complexion_2":0,"hair_color_2":19,"face_3":6,"skin_color":0,"eyebrows_5":-1,"chin_3":-4,"makeup_3":24,"tshirt_1":14,"shoes_2":0,"blush_2":4,"bracelets_2":0,"lipstick_3":54,"cheeks_2":-2,"eye_color":3,"nose_5":-2,"eye_squint":0,"age_1":0,"mask_2":2,"sun_2":0,"helmet_1":-1,"nose_1":-2,"lip_thickness":-10,"eyebrows_2":10,"dad":12,"skin_mom":21,"makeup_2":10,"lipstick_2":4,"cheeks_1":-2,"moles_1":0,"skin_md_weight":45,"lipstick_4":0,"cheeks_3":3,"hair_color_1":54,"watches_2":0,"arms_2":0,"pants_2":0,"mask_1":0,"watches_1":0,"bodyb_2":0,"torso_2":0,"moles_2":0,"helmet_2":-1,"jaw_2":-10,"blemishes_2":0,"chest_3":0,"beard_1":0,"chest_1":0,"decals_1":309,"beard_4":0,"chain_2":0,"chin_4":-10,"chest_2":0,"skin_opacity":0.3,"hair_1":349,"ears_1":0}', '{}', '[{"model":"clothingManagement","status":true},{"model":"divisionManagement","status":true},{"model":"boss","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true}]', '[{"label":"charger","status":true},{"label":"vvpi","status":true},{"status":true,"label":"Van"},{"status":true,"label":"riot2"},{"status":true,"label":"bmw km100"},{"status":true,"label":"Yamaha r1"},{"status":true,"label":"fhcal"},{"status":true,"label":"poldubs"},{"status":true,"label":"Urus"},{"status":true,"label":"Corvet"}]', '[]', '[{"status":true,"name":"phone"},{"status":true,"name":"headbag"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"seed_cocaine"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"handcuff"},{"status":true,"name":"blowtorch"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"radio"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"lockpick"},{"status":true,"name":"weapon_assaultrifle"},{"status":true,"name":"orange"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"weapon_carbinerifle"}]'),
	(86, 'police', 12, 'boss', 'Deputy Chief', 4500, '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":539,"neck_thickness":-2,"nose_3":0,"bproof_2":0,"beard_2":10,"skin_opacity":0.3,"arms":1,"age_1":1,"sex":0,"torso_1":1250,"mask_2":0,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"lipstick_3":0,"bracelets_1":-1,"nose_5":-4,"nose_2":-1,"bags_1":176,"lip_thickness":-3,"jaw_1":-8,"skin_dad":0,"moles_2":0,"chest_2":0,"mom":36,"glasses_2":0,"bodyb_4":0,"bracelets_2":0,"blush_1":0,"hair_color_2":28,"tshirt_2":0,"age_2":10,"dad":19,"bproof_1":224,"complexion_2":0,"makeup_2":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":-2,"face_2":21,"face_1":0,"eyebrows_3":0,"eye_color":2,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"skin":12,"face_3":5,"beard_4":0,"nose_4":-10,"chain_1":397,"lipstick_2":0,"chin_2":6,"decals_2":0,"bodyb_1":-1,"eyebrows_1":30,"skin_md_weight":50,"mask_1":0,"cheeks_2":0,"sun_1":0,"chin_1":7,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"glasses_1":5,"helmet_2":0,"pants_2":3,"nose_6":0,"sun_2":0,"jaw_2":-1,"eye_squint":0,"torso_2":9,"beard_3":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"decals_1":297,"hair_1":654,"watches_1":-1,"chin_4":0,"nose_1":-10,"bodyb_2":0,"ears_2":0,"blemishes_2":0,"shoes_1":10,"ears_1":-1,"face_md_weight":100,"chest_1":0,"complexion_1":0}', '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":33,"neck_thickness":-2,"nose_3":0,"bproof_2":3,"beard_2":10,"skin_opacity":0.3,"arms":36,"age_1":1,"sex":0,"torso_1":1226,"mask_2":0,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"lipstick_3":0,"bracelets_1":-1,"nose_5":-4,"nose_2":-1,"bags_1":176,"lip_thickness":-3,"jaw_1":-8,"skin_dad":0,"moles_2":0,"chest_2":0,"mom":36,"glasses_2":0,"bodyb_4":0,"bracelets_2":0,"blush_1":0,"hair_color_2":28,"tshirt_2":0,"age_2":10,"dad":19,"bproof_1":184,"complexion_2":0,"makeup_2":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":-2,"face_2":21,"face_1":0,"eyebrows_3":0,"eye_color":2,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"skin":12,"face_3":5,"beard_4":0,"nose_4":-10,"chain_1":0,"lipstick_2":0,"chin_2":6,"decals_2":0,"bodyb_1":-1,"eyebrows_1":30,"skin_md_weight":50,"mask_1":0,"cheeks_2":0,"sun_1":0,"chin_1":7,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"glasses_1":5,"helmet_2":0,"pants_2":0,"nose_6":0,"sun_2":0,"jaw_2":-1,"eye_squint":0,"torso_2":0,"beard_3":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"decals_1":0,"hair_1":654,"watches_1":-1,"chin_4":0,"nose_1":-10,"bodyb_2":0,"ears_2":0,"blemishes_2":0,"shoes_1":24,"ears_1":-1,"face_md_weight":100,"chest_1":0,"complexion_1":0}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"label":"Van","status":true},{"label":"vvpi","status":true},{"label":"charger","status":true},{"label":"riot2","status":true},{"label":"Corvet","status":true},{"label":"bmw km100","status":true},{"label":"Yamaha r1","status":true},{"label":"fhcal","status":true},{"label":"poldubs","status":true},{"label":"Urus","status":true}]', '[{"status":true,"label":"buzzard"}]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"phone"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"marijuana"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"headbag"},{"status":true,"name":"blowtorch"},{"status":true,"name":"handcuff"},{"status":true,"name":"seed_cocaine"},{"status":true,"name":"lockpick"},{"status":true,"name":"orange"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"radio"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"weapon_assaultrifle"}]'),
	(87, 'police', 13, 'boss', 'Assistant Chief', 4800, '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":539,"neck_thickness":-2,"nose_3":0,"bproof_2":0,"beard_2":10,"skin_opacity":0.3,"arms":1,"age_1":1,"sex":0,"torso_1":1250,"mask_2":0,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"lipstick_3":0,"bracelets_1":-1,"nose_5":-4,"nose_2":-1,"bags_1":176,"lip_thickness":-3,"jaw_1":-8,"skin_dad":0,"moles_2":0,"chest_2":0,"mom":36,"glasses_2":0,"bodyb_4":0,"bracelets_2":0,"blush_1":0,"hair_color_2":28,"tshirt_2":0,"age_2":10,"dad":19,"bproof_1":0,"complexion_2":0,"makeup_2":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":-2,"face_2":21,"face_1":0,"eyebrows_3":0,"eye_color":2,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"skin":12,"face_3":5,"beard_4":0,"nose_4":-10,"chain_1":397,"lipstick_2":0,"chin_2":6,"decals_2":0,"bodyb_1":-1,"eyebrows_1":30,"skin_md_weight":50,"mask_1":0,"cheeks_2":0,"sun_1":0,"chin_1":7,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"glasses_1":5,"helmet_2":-1,"pants_2":3,"nose_6":0,"sun_2":0,"jaw_2":-1,"eye_squint":0,"torso_2":9,"beard_3":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"decals_1":298,"hair_1":654,"watches_1":-1,"chin_4":0,"nose_1":-10,"bodyb_2":0,"ears_2":0,"blemishes_2":0,"shoes_1":51,"ears_1":-1,"face_md_weight":100,"chest_1":0,"complexion_1":0}', '{"eye_squint":0,"face_1":0,"chin_3":0,"chin_2":0,"moles_2":0,"tshirt_2":0,"blush_1":0,"helmet_1":-1,"lipstick_4":0,"blemishes_2":0,"hair_1":46,"bodyb_1":-1,"eyebrows_5":0,"decals_2":0,"blush_2":0,"ears_2":0,"beard_4":0,"complexion_1":0,"watches_1":-1,"nose_5":0,"bags_2":0,"lip_thickness":0,"age_2":0,"eyebrows_1":0,"chest_1":0,"bproof_2":0,"ears_1":-1,"blemishes_1":0,"jaw_2":0,"face_2":21,"hair_color_2":0,"bags_1":176,"glasses_2":0,"hair_2":0,"neck_thickness":0,"cheeks_3":0,"cheeks_2":0,"skin_opacity":0.3,"nose_3":0,"cheeks_1":0,"arms_2":0,"moles_1":0,"sun_2":0,"bodyb_3":-1,"eyebrows_4":0,"tshirt_1":15,"skin":12,"blush_3":0,"arms":1,"chain_1":397,"shoes_2":0,"shoes_1":51,"face_md_weight":50,"mom":21,"makeup_1":0,"eye_color":0,"skin_md_weight":50,"makeup_2":0,"chest_2":0,"lipstick_3":0,"beard_2":"6","torso_2":9,"chin_4":0,"helmet_2":-1,"chest_3":0,"nose_4":0,"eyebrows_2":0,"pants_2":3,"skin_color":0,"bodyb_2":0,"hair_color_1":27,"glasses_1":5,"sun_1":0,"nose_1":0,"eyebrows_3":0,"complexion_2":0,"dad":0,"nose_6":0,"makeup_3":0,"jaw_1":0,"bodyb_4":0,"chain_2":0,"skin_mom":21,"mask_1":0,"pants_1":539,"lipstick_1":0,"decals_1":298,"bracelets_2":0,"eyebrows_6":0,"sex":0,"skin_dad":0,"beard_1":11,"age_1":0,"watches_2":-1,"bracelets_1":-1,"chin_1":0,"lipstick_2":0,"makeup_4":0,"face_3":5,"mask_2":0,"beard_3":1,"torso_1":1250,"bproof_1":0,"nose_2":0}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"divisionManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"clothingManagement"}]', '[{"status":true,"label":"Urus"},{"status":true,"label":"Corvet"},{"status":true,"label":"Van"},{"status":true,"label":"charger"},{"status":true,"label":"poldubs"},{"status":true,"label":"vvpi"},{"label":"bmw km100","status":true},{"label":"riot2","status":true},{"label":"Yamaha r1","status":true},{"label":"fhcal","status":true}]', '[{"status":true,"label":"buzzard"}]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"phone"},{"status":true,"name":"lockpick"},{"status":true,"name":"headbag"},{"status":true,"name":"blowtorch"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"marijuana"},{"status":true,"name":"orange"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"handcuff"},{"status":true,"name":"bread"},{"status":true,"name":"water"},{"status":true,"name":"seed_cocaine"},{"status":true,"name":"cash"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"radio"},{"status":true,"name":"weapon_snspistol"}]'),
	(88, 'police', 16, 'boss', 'CHIEF OF POLICE', 5000, '{"chin_2":0,"eye_squint":0,"nose_3":0,"makeup_3":0,"arms":20,"ears_2":0,"arms_2":0,"pants_2":2,"bags_1":0,"chest_2":10,"lip_thickness":0,"lipstick_3":0,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":0,"sun_2":0,"mask_2":0,"pants_1":37,"cheeks_1":0,"nose_1":0,"sun_1":0,"bodyb_2":0,"face_2":21,"dad":0,"complexion_1":11,"skin_opacity":0.3,"eyebrows_3":0,"tshirt_2":3,"bodyb_4":0,"chin_4":0,"bodyb_1":-1,"mom":21,"chain_1":0,"skin_mom":21,"chest_1":13,"age_2":0,"moles_2":0,"bracelets_1":-1,"jaw_1":0,"nose_6":0,"lipstick_1":0,"decals_1":0,"makeup_1":0,"eyebrows_1":30,"blemishes_2":0,"nose_5":0,"face_md_weight":50,"eye_color":3,"shoes_1":101,"cheeks_3":0,"skin_dad":0,"face_1":0,"face_3":5,"skin_color":0,"helmet_1":-1,"bracelets_2":0,"watches_2":-1,"ears_1":-1,"beard_4":0,"beard_2":10,"jaw_2":0,"beard_1":10,"eyebrows_5":0,"nose_2":0,"chin_1":0,"nose_4":0,"age_1":0,"hair_color_2":4,"bodyb_3":-1,"blemishes_1":0,"sex":0,"hair_color_1":4,"lipstick_4":0,"beard_3":3,"makeup_2":0,"eyebrows_2":10,"complexion_2":0,"torso_1":1210,"blush_1":0,"makeup_4":0,"chin_3":0,"chest_3":3,"torso_2":8,"watches_1":-1,"bags_2":0,"tshirt_1":72,"helmet_2":0,"hair_2":0,"glasses_2":7,"chain_2":0,"hair_1":3,"bproof_1":0,"decals_2":0,"neck_thickness":0,"blush_2":0,"lipstick_2":0,"eyebrows_6":0,"mask_1":0,"moles_1":0,"shoes_2":0,"eyebrows_4":0,"glasses_1":15}', '{"eyebrows_6":0,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"ears_2":0,"beard_4":0,"blush_2":0,"mask_2":0,"hair_2":0,"torso_1":381,"beard_2":0,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":0,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":0,"bproof_2":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":7,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":0,"helmet_2":0,"hair_1":37,"bags_2":0,"beard_1":0,"complexion_2":0,"bags_1":0,"face_2":21,"chain_2":0,"watches_1":-1,"pants_1":28,"makeup_1":0,"makeup_3":0,"nose_2":0,"moles_1":0,"chain_1":388,"decals_1":304,"nose_3":0,"makeup_4":0,"hair_color_2":0,"bodyb_3":-1,"eyebrows_1":0,"eyebrows_5":0,"pants_2":0,"arms":27,"sun_2":0,"makeup_2":0,"dad":0,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"nose_1":0,"chest_1":0,"cheeks_3":0,"eyebrows_2":10,"glasses_2":0,"lipstick_2":0,"chest_3":0,"helmet_1":-1,"bodyb_4":0,"neck_thickness":0,"sex":0,"blush_1":0,"tshirt_1":11,"mask_1":345,"bracelets_2":0,"mom":23,"torso_2":0,"face_3":5,"jaw_1":0,"blemishes_2":0,"nose_4":0,"lipstick_1":0,"eye_squint":0,"shoes_1":10,"hair_color_1":0,"sun_1":0,"decals_2":0,"jaw_2":0,"lip_thickness":0,"eyebrows_4":0,"ears_1":16,"watches_2":-1,"skin":12,"chin_3":0,"eye_color":3,"face_md_weight":98,"chin_2":0}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"divisionManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"vehiclesManagement"}]', '[{"label":"bmw km100","status":true},{"label":"Yamaha r1","status":true},{"label":"Van","status":true},{"label":"Corvet","status":true},{"label":"Urus","status":true},{"label":"charger","status":true},{"label":"vvpi","status":true},{"label":"poldubs","status":true},{"label":"riot2","status":true},{"label":"fhcal","status":true}]', '[{"status":true,"label":"buzzard"}]', '[{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"lockpick"},{"status":true,"name":"headbag"},{"status":true,"name":"blowtorch"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"radio"},{"status":true,"name":"marijuana"},{"status":true,"name":"orange"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"cash"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"seed_cocaine"},{"status":true,"name":"bread"},{"status":true,"name":"water"}]'),
	(89, 'offpolice', 1, 'cadet', 'Cadet', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(90, 'offpolice', 2, 'po1', 'Officer I', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(91, 'offpolice', 3, 'po1', 'Officer II', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(92, 'offpolice', 4, 'po3', 'Officer III', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(93, 'offpolice', 5, 'posenior', 'Senior Officer', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(94, 'offpolice', 7, 'sergeant2', 'Sergeant II', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(95, 'offpolice', 8, 'lieutenant', 'Lieutenant', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(96, 'offpolice', 9, 'captain', 'Captain', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(97, 'offpolice', 10, 'boss', 'Commander', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(98, 'offpolice', 11, 'boss', 'Deputy Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(99, 'offpolice', 12, 'boss', 'Assistant Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(100, 'offpolice', 13, 'boss', 'Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(101, 'offpolice', 16, 'boss', 'Chief of Police', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(102, 'fbi', 1, 'agent', 'Agent Traine', 3500, '{"beard_3":27,"makeup_4":0,"cheeks_1":0,"mom":21,"dad":0,"chain_1":376,"lipstick_2":0,"chest_1":0,"helmet_2":-1,"bags_1":0,"eye_color":2,"age_2":0,"nose_4":5,"chin_1":0,"bodyb_2":0,"decals_1":0,"jaw_1":0,"chin_2":0,"makeup_3":0,"hair_color_1":26,"hair_2":0,"blemishes_2":0,"face_1":0,"torso_1":1230,"bags_2":0,"tshirt_2":0,"glasses_2":0,"mask_1":0,"bodyb_3":-1,"arms":19,"bproof_1":0,"chin_3":0,"skin_md_weight":50,"blush_3":0,"watches_1":-1,"sun_1":0,"hair_color_2":28,"complexion_1":0,"cheeks_3":0,"shoes_2":0,"makeup_1":0,"eye_squint":0,"eyebrows_5":0,"skin_color":0,"lipstick_3":0,"eyebrows_6":0,"neck_thickness":0,"glasses_1":34,"watches_2":-1,"eyebrows_1":12,"face_2":21,"lipstick_4":0,"nose_2":0,"bodyb_4":0,"helmet_1":-1,"sun_2":0,"face_3":5,"eyebrows_3":0,"blemishes_1":0,"arms_2":0,"blush_1":0,"makeup_2":0,"cheeks_2":0,"beard_1":11,"pants_2":0,"beard_4":0,"ears_2":0,"sex":0,"bracelets_2":0,"shoes_1":10,"jaw_2":0,"pants_1":24,"eyebrows_4":0,"moles_2":0,"nose_5":0,"complexion_2":0,"hair_1":623,"nose_3":4,"mask_2":0,"nose_6":0,"face_md_weight":50,"ears_1":-1,"bracelets_1":-1,"skin_dad":0,"lip_thickness":0,"moles_1":0,"chin_4":0,"skin_mom":21,"blush_2":0,"skin":12,"beard_2":10,"lipstick_1":0,"torso_2":0,"bproof_2":0,"tshirt_1":15,"chain_2":0,"decals_2":0,"nose_1":0,"age_1":0,"skin_opacity":0.3,"chest_3":0,"bodyb_1":-1,"eyebrows_2":10,"chest_2":0}', '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":10,"decals_2":0,"beard_2":10,"complexion_1":0,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":2,"bproof_1":53,"moles_2":0,"moles_1":0,"jaw_2":0,"chin_4":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"chin_2":0,"mom":23,"decals_1":0,"eyebrows_6":0,"chain_2":0,"nose_2":0,"bags_1":0,"makeup_2":0,"shoes_1":10,"torso_2":0,"skin":12,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"eyebrows_4":0,"tshirt_1":28,"cheeks_2":0,"glasses_1":2,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"shoes_2":0,"nose_5":0,"blemishes_1":0,"tshirt_2":0,"nose_1":0,"bodyb_3":-1,"helmet_1":-1,"age_2":0,"mask_2":2,"eyebrows_3":0,"chain_1":0,"chest_2":0,"glasses_2":0,"eye_color":0,"bracelets_2":0,"blush_3":0,"hair_1":37,"sun_1":0,"face_2":21,"ears_1":-1,"makeup_1":0,"beard_3":0,"makeup_4":0,"arms":24,"hair_2":0,"eyebrows_5":0,"bodyb_1":-1,"eye_squint":0,"nose_4":0,"skin_md_weight":50,"face_md_weight":48,"lipstick_4":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"cheeks_1":0,"pants_2":0,"pants_1":143,"sun_2":0,"ears_2":0,"eyebrows_2":10,"lipstick_1":0,"bags_2":0,"hair_color_2":0,"eyebrows_1":30,"torso_1":29,"age_1":0,"hair_color_1":0,"jaw_1":0,"beard_1":10,"chest_3":0}', '{}', '{}', '[]', '[{"status":true,"label":"Ford"}]', '[]', '[{"status":true,"name":"phone"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"cookie"},{"status":true,"name":"weapon_stungun"}]'),
	(103, 'fbi', 2, 'senioragent ', 'Special Agent', 3500, '{"eyebrows_6":0,"bproof_1":55,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":27,"sex":0,"beard_4":0,"watches_2":-1,"mask_2":0,"hair_2":0,"torso_1":1221,"beard_2":10,"lipstick_4":0,"nose_1":0,"shoes_2":2,"complexion_1":0,"age_1":0,"bodyb_1":-1,"skin_mom":21,"lipstick_3":0,"chin_4":0,"moles_2":0,"jaw_2":0,"bproof_2":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":8,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":0,"helmet_2":-1,"lipstick_1":0,"hair_1":623,"blush_2":0,"bags_2":0,"beard_1":11,"dad":0,"bags_1":0,"eyebrows_2":10,"decals_2":0,"complexion_2":0,"nose_3":4,"pants_1":24,"sun_2":0,"makeup_1":0,"cheeks_1":0,"nose_2":0,"moles_1":0,"chain_1":376,"arms":20,"eye_color":2,"makeup_4":0,"hair_color_2":28,"hair_color_1":26,"helmet_1":-1,"eyebrows_5":0,"pants_2":1,"chin_2":0,"bracelets_2":0,"makeup_2":0,"skin_dad":0,"bracelets_1":-1,"age_2":0,"tshirt_2":1,"blush_1":0,"jaw_1":0,"blush_3":0,"chest_1":0,"glasses_2":0,"lipstick_2":0,"decals_1":0,"cheeks_3":0,"bodyb_4":0,"bodyb_3":-1,"neck_thickness":0,"chest_3":0,"tshirt_1":160,"mask_1":0,"lip_thickness":0,"mom":21,"torso_2":0,"face_3":5,"blemishes_2":0,"chin_3":0,"nose_4":5,"skin_color":0,"eye_squint":0,"shoes_1":109,"eyebrows_1":12,"sun_1":0,"makeup_3":0,"watches_1":-1,"cheeks_2":0,"eyebrows_4":0,"ears_1":-1,"chain_2":0,"skin":12,"ears_2":-1,"skin_opacity":0.3,"face_md_weight":50,"face_2":21}', '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":10,"decals_2":0,"beard_2":10,"complexion_1":0,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":2,"bproof_1":53,"moles_2":0,"moles_1":0,"jaw_2":0,"chin_4":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"chin_2":0,"mom":23,"decals_1":0,"eyebrows_6":0,"chain_2":0,"nose_2":0,"bags_1":0,"makeup_2":0,"shoes_1":10,"torso_2":0,"skin":12,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"eyebrows_4":0,"tshirt_1":33,"cheeks_2":0,"glasses_1":8,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"shoes_2":0,"nose_5":0,"blemishes_1":0,"tshirt_2":0,"nose_1":0,"bodyb_3":-1,"helmet_1":-1,"age_2":0,"mask_2":0,"eyebrows_3":0,"chain_1":0,"chest_2":0,"glasses_2":0,"eye_color":0,"bracelets_2":0,"blush_3":0,"hair_1":37,"sun_1":0,"face_2":21,"ears_1":-1,"makeup_1":0,"beard_3":0,"makeup_4":0,"arms":20,"hair_2":0,"eyebrows_5":0,"bodyb_1":-1,"eye_squint":0,"nose_4":0,"skin_md_weight":50,"face_md_weight":48,"lipstick_4":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"cheeks_1":0,"pants_2":0,"pants_1":24,"sun_2":0,"ears_2":-1,"eyebrows_2":10,"lipstick_1":0,"bags_2":0,"hair_color_2":0,"eyebrows_1":30,"torso_1":29,"age_1":0,"hair_color_1":0,"jaw_1":0,"beard_1":10,"chest_3":0}', '{"chin_4":-3,"ears_2":-1,"chin_1":1,"glasses_2":-1,"complexion_2":0,"tshirt_1":67,"nose_4":10,"chain_2":0,"lipstick_3":22,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-3,"chin_3":-7,"sex":1,"hair_2":0,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":3,"moles_1":3,"ears_1":-1,"mask_1":0,"beard_2":0,"mom":21,"glasses_1":-1,"beard_4":0,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-2,"neck_thickness":-10,"sun_1":0,"pants_2":1,"eyebrows_4":3,"face_2":21,"face_3":6,"skin":12,"nose_3":10,"dad":0,"arms_2":0,"lipstick_2":5,"tshirt_2":0,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"watches_2":-1,"age_1":0,"bracelets_1":-1,"bags_2":0,"hair_1":545,"face_md_weight":0,"arms":23,"cheeks_2":0,"lipstick_1":4,"nose_6":0,"blush_3":5,"shoes_1":108,"shoes_2":1,"eyebrows_5":0,"chest_3":0,"lipstick_4":22,"jaw_2":-1,"bproof_1":54,"eyebrows_3":3,"complexion_1":10,"skin_md_weight":45,"chest_2":0,"pants_1":6,"helmet_2":-1,"blemishes_1":0,"mask_2":2,"age_2":0,"makeup_4":7,"nose_1":-8,"blush_2":5,"eyebrows_1":0,"torso_1":1627,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"sun_2":0,"bodyb_2":0,"beard_3":0,"torso_2":0,"chain_1":460,"makeup_3":2,"cheeks_1":0,"nose_2":0,"eyebrows_6":0,"watches_1":-1,"face_1":0,"jaw_1":-1,"decals_1":0}', '{"chin_4":-3,"ears_2":0,"chin_1":1,"glasses_2":0,"complexion_2":0,"tshirt_1":14,"nose_4":10,"chain_2":0,"lipstick_3":22,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-3,"chin_3":-7,"sex":1,"hair_2":0,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":3,"moles_1":3,"ears_1":24,"mask_1":0,"beard_2":0,"mom":21,"glasses_1":74,"beard_4":0,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-2,"neck_thickness":-10,"sun_1":0,"pants_2":1,"eyebrows_4":3,"face_2":21,"face_3":6,"skin":12,"nose_3":10,"dad":0,"arms_2":0,"lipstick_2":5,"tshirt_2":0,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"watches_2":-1,"age_1":0,"bracelets_1":-1,"bags_2":0,"hair_1":545,"face_md_weight":0,"arms":23,"cheeks_2":0,"lipstick_1":4,"nose_6":0,"blush_3":5,"shoes_1":108,"shoes_2":1,"eyebrows_5":0,"chest_3":0,"lipstick_4":22,"jaw_2":-1,"bproof_1":53,"eyebrows_3":3,"complexion_1":10,"skin_md_weight":45,"chest_2":0,"pants_1":6,"helmet_2":-1,"blemishes_1":0,"mask_2":2,"age_2":0,"makeup_4":7,"nose_1":-8,"blush_2":5,"eyebrows_1":0,"torso_1":103,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"sun_2":0,"bodyb_2":0,"beard_3":0,"torso_2":0,"chain_1":460,"makeup_3":2,"cheeks_1":0,"nose_2":0,"eyebrows_6":0,"watches_1":-1,"face_1":0,"jaw_1":-1,"decals_1":0}', '[]', '[{"status":true,"label":"Ford"},{"status":true,"label":"FBI 2"},{"status":true,"label":"FBI"},{"status":true,"label":"pdbuff"},{"status":true,"label":"vpi fbi"}]', '[]', '[{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"latte"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"phone"},{"status":true,"name":"cookie"}]'),
	(104, 'fbi', 3, 'specialforce', 'Senior Agent', 3600, '{"arms":28,"hair_2":0,"bags_1":0,"jaw_1":0,"shoes_1":10,"bproof_2":0,"lip_thickness":0,"glasses_2":0,"chin_1":0,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":8,"blush_3":0,"skin_md_weight":50,"bproof_1":0,"skin":12,"torso_1":1221,"eyebrows_2":0,"lipstick_1":0,"pants_1":24,"face_md_weight":50,"skin_dad":0,"sex":0,"eyebrows_6":0,"chin_2":0,"sun_1":0,"mask_2":2,"bags_2":0,"face_1":0,"blush_2":0,"makeup_1":0,"beard_3":0,"bodyb_4":0,"eye_color":0,"ears_2":-1,"dad":0,"bodyb_3":-1,"moles_2":0,"blush_1":0,"nose_2":0,"bodyb_1":-1,"bracelets_1":-1,"nose_4":0,"cheeks_1":0,"complexion_1":0,"decals_2":0,"blemishes_1":0,"ears_1":-1,"complexion_2":0,"hair_color_2":0,"watches_1":-1,"skin_color":0,"face_2":21,"chain_1":0,"makeup_3":0,"tshirt_1":160,"shoes_2":0,"pants_2":0,"nose_3":0,"lipstick_3":0,"cheeks_2":0,"neck_thickness":0,"chest_3":0,"eye_squint":0,"age_1":0,"eyebrows_1":0,"nose_5":0,"eyebrows_5":0,"face_3":5,"mom":21,"chest_1":0,"nose_6":0,"chin_3":0,"arms_2":0,"lipstick_2":0,"chain_2":0,"makeup_4":0,"age_2":0,"lipstick_4":0,"chest_2":0,"hair_color_1":0,"watches_2":-1,"moles_1":0,"cheeks_3":0,"mask_1":0,"skin_mom":21,"bodyb_2":0,"torso_2":0,"helmet_2":-1,"sun_2":0,"jaw_2":0,"blemishes_2":0,"helmet_1":-1,"beard_1":0,"bracelets_2":0,"decals_1":0,"beard_4":0,"beard_2":0,"chin_4":0,"makeup_2":0,"skin_opacity":0.3,"hair_1":13,"nose_1":0}', '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":10,"decals_2":0,"beard_2":10,"complexion_1":0,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":2,"bproof_1":53,"moles_2":0,"moles_1":0,"jaw_2":0,"chin_4":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"chin_2":0,"mom":23,"decals_1":0,"eyebrows_6":0,"chain_2":0,"nose_2":0,"bags_1":0,"makeup_2":0,"shoes_1":10,"torso_2":0,"skin":12,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"eyebrows_4":0,"tshirt_1":33,"cheeks_2":0,"glasses_1":7,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"shoes_2":0,"nose_5":0,"blemishes_1":0,"tshirt_2":0,"nose_1":0,"bodyb_3":-1,"helmet_1":-1,"age_2":0,"mask_2":2,"eyebrows_3":0,"chain_1":0,"chest_2":0,"glasses_2":0,"eye_color":0,"bracelets_2":0,"blush_3":0,"hair_1":37,"sun_1":0,"face_2":21,"ears_1":-1,"makeup_1":0,"beard_3":0,"makeup_4":0,"arms":20,"hair_2":0,"eyebrows_5":0,"bodyb_1":-1,"eye_squint":0,"nose_4":0,"skin_md_weight":50,"face_md_weight":48,"lipstick_4":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"cheeks_1":0,"pants_2":0,"pants_1":24,"sun_2":0,"ears_2":-1,"eyebrows_2":10,"lipstick_1":0,"bags_2":0,"hair_color_2":0,"eyebrows_1":30,"torso_1":29,"age_1":0,"hair_color_1":0,"jaw_1":0,"beard_1":10,"chest_3":0}', '{"chin_2":3,"eye_squint":0,"nose_3":10,"jaw_2":2,"arms":19,"ears_2":0,"arms_2":0,"beard_3":0,"cheeks_3":-2,"chest_2":0,"lip_thickness":-3,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":45,"skin":12,"blush_3":2,"bproof_2":0,"sun_2":0,"mask_2":2,"glasses_2":0,"cheeks_1":0,"nose_1":-8,"sun_1":0,"age_1":0,"face_2":21,"dad":0,"complexion_1":11,"eyebrows_3":3,"tshirt_2":0,"bodyb_4":0,"chin_4":-3,"complexion_2":7,"mom":21,"eye_color":3,"chest_1":0,"age_2":0,"torso_1":1627,"hair_color_1":3,"nose_5":-1,"decals_1":0,"bproof_1":0,"blemishes_2":0,"eyebrows_4":3,"hair_color_2":3,"face_md_weight":0,"watches_1":0,"shoes_1":421,"watches_2":0,"neck_thickness":-10,"bracelets_1":-1,"lipstick_1":0,"eyebrows_5":0,"helmet_1":-1,"bracelets_2":0,"glasses_1":74,"bodyb_2":0,"beard_4":0,"blush_2":10,"chin_1":1,"beard_1":0,"chain_2":0,"nose_2":0,"eyebrows_2":10,"face_3":6,"blush_1":3,"jaw_1":-1,"bodyb_3":-1,"blemishes_1":0,"sex":1,"nose_4":10,"bags_1":0,"beard_2":0,"makeup_2":"10","lipstick_3":35,"hair_1":545,"nose_6":0,"helmet_2":-1,"makeup_4":7,"chin_3":-10,"pants_2":3,"torso_2":0,"face_1":0,"bags_2":0,"tshirt_1":195,"chain_1":0,"hair_2":0,"pants_1":253,"bodyb_1":0,"lipstick_4":35,"makeup_1":1,"decals_2":0,"chest_3":0,"ears_1":0,"lipstick_2":10,"moles_2":0,"mask_1":0,"moles_1":0,"shoes_2":0,"eyebrows_6":0,"makeup_3":2}', '{"chin_4":-3,"ears_2":0,"chin_1":1,"glasses_2":0,"complexion_2":0,"tshirt_1":67,"nose_4":10,"chain_2":0,"lipstick_3":22,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-3,"chin_3":-7,"sex":1,"hair_2":0,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":3,"moles_1":3,"ears_1":24,"mask_1":0,"beard_2":0,"mom":21,"glasses_1":74,"beard_4":0,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-2,"neck_thickness":-10,"sun_1":0,"pants_2":3,"eyebrows_4":3,"face_2":21,"face_3":6,"skin":12,"nose_3":10,"dad":0,"arms_2":0,"lipstick_2":5,"tshirt_2":3,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"watches_2":0,"age_1":0,"bracelets_1":-1,"bags_2":0,"hair_1":545,"face_md_weight":0,"arms":41,"cheeks_2":0,"lipstick_1":4,"nose_6":0,"blush_3":5,"shoes_1":421,"shoes_2":0,"eyebrows_5":0,"chest_3":0,"lipstick_4":22,"jaw_2":-1,"bproof_1":53,"eyebrows_3":3,"complexion_1":10,"skin_md_weight":45,"chest_2":0,"pants_1":253,"helmet_2":-1,"blemishes_1":0,"mask_2":2,"age_2":0,"makeup_4":7,"nose_1":-8,"blush_2":5,"eyebrows_1":0,"torso_1":364,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"sun_2":0,"bodyb_2":0,"beard_3":0,"torso_2":0,"chain_1":463,"makeup_3":2,"cheeks_1":0,"nose_2":0,"eyebrows_6":0,"watches_1":0,"face_1":0,"jaw_1":-1,"decals_1":0}', '[{"model":"clothingManagement","status":false},{"model":"divisionManagement","status":false}]', '[{"label":"Charger","status":true},{"label":"FBI 2","status":true},{"label":"pf 1","status":true},{"label":"Ford","status":true},{"label":"Van","status":true},{"status":true,"label":"urus"},{"status":true,"label":"FBI"},{"status":true,"label":"poldubs"},{"status":true,"label":"vpi fbi"},{"status":true,"label":"pdbuff"}]', '[]', '[{"name":"weapon_stungun","status":true},{"name":"handcuff","status":true},{"name":"pistol_ammo","status":true},{"name":"weapon_combatpistol","status":true},{"name":"handcuffkey","status":true},{"name":"cookie","status":true},{"name":"latte","status":true}]'),
	(105, 'fbi', 4, 'intelligence', 'SupervisorAgent', 3800, '{"eyebrows_6":0,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":27,"sex":0,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"torso_1":1221,"beard_2":10,"lipstick_4":0,"nose_1":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"skin_mom":21,"lipstick_3":0,"chin_4":0,"moles_2":0,"jaw_2":0,"bproof_2":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":-1,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":0,"helmet_2":-1,"lipstick_1":0,"hair_1":623,"blush_2":0,"bags_2":0,"beard_1":11,"dad":0,"bags_1":0,"eyebrows_2":10,"decals_2":0,"complexion_2":0,"nose_3":4,"pants_1":24,"sun_2":0,"makeup_1":0,"cheeks_1":0,"nose_2":0,"moles_1":0,"chain_1":0,"arms":27,"eye_color":2,"makeup_4":0,"hair_color_2":28,"hair_color_1":26,"helmet_1":-1,"eyebrows_5":0,"pants_2":0,"chin_2":0,"bracelets_2":0,"makeup_2":0,"skin_dad":0,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"blush_1":0,"jaw_1":0,"blush_3":0,"chest_1":0,"glasses_2":-1,"lipstick_2":0,"decals_1":0,"cheeks_3":0,"bodyb_4":0,"bodyb_3":-1,"neck_thickness":0,"chest_3":0,"tshirt_1":160,"mask_1":0,"lip_thickness":0,"mom":21,"torso_2":0,"face_3":5,"blemishes_2":0,"chin_3":0,"nose_4":5,"skin_color":0,"eye_squint":0,"shoes_1":10,"eyebrows_1":12,"sun_1":0,"makeup_3":0,"watches_1":-1,"cheeks_2":0,"eyebrows_4":0,"ears_1":-1,"chain_2":0,"skin":12,"ears_2":-1,"skin_opacity":0.3,"face_md_weight":50,"face_2":21}', '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":10,"decals_2":0,"beard_2":10,"complexion_1":0,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":2,"bproof_1":53,"moles_2":0,"moles_1":0,"jaw_2":0,"chin_4":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"chin_2":0,"mom":23,"decals_1":0,"eyebrows_6":0,"chain_2":0,"nose_2":0,"bags_1":0,"makeup_2":0,"shoes_1":10,"torso_2":0,"skin":12,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"eyebrows_4":0,"tshirt_1":33,"cheeks_2":0,"glasses_1":7,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"shoes_2":0,"nose_5":0,"blemishes_1":0,"tshirt_2":0,"nose_1":0,"bodyb_3":-1,"helmet_1":-1,"age_2":0,"mask_2":2,"eyebrows_3":0,"chain_1":0,"chest_2":0,"glasses_2":0,"eye_color":0,"bracelets_2":0,"blush_3":0,"hair_1":37,"sun_1":0,"face_2":21,"ears_1":-1,"makeup_1":0,"beard_3":0,"makeup_4":0,"arms":20,"hair_2":0,"eyebrows_5":0,"bodyb_1":-1,"eye_squint":0,"nose_4":0,"skin_md_weight":50,"face_md_weight":48,"lipstick_4":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"cheeks_1":0,"pants_2":0,"pants_1":28,"sun_2":0,"ears_2":-1,"eyebrows_2":10,"lipstick_1":0,"bags_2":0,"hair_color_2":0,"eyebrows_1":30,"torso_1":29,"age_1":0,"hair_color_1":0,"jaw_1":0,"beard_1":10,"chest_3":0}', '{"chin_4":-3,"ears_2":0,"chin_1":1,"glasses_2":0,"complexion_2":0,"tshirt_1":195,"nose_4":10,"chain_2":0,"lipstick_3":22,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-3,"chin_3":-7,"sex":1,"hair_2":0,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":3,"moles_1":3,"ears_1":23,"mask_1":0,"beard_2":0,"mom":21,"glasses_1":83,"beard_4":0,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-2,"neck_thickness":-10,"sun_1":0,"pants_2":2,"eyebrows_4":3,"face_2":21,"face_3":6,"skin":12,"nose_3":10,"dad":0,"arms_2":0,"lipstick_2":5,"tshirt_2":0,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"watches_2":0,"age_1":0,"bracelets_1":-1,"bags_2":0,"hair_1":545,"face_md_weight":0,"arms":19,"cheeks_2":0,"lipstick_1":4,"nose_6":0,"blush_3":5,"shoes_1":421,"shoes_2":0,"eyebrows_5":0,"chest_3":0,"lipstick_4":22,"jaw_2":-1,"bproof_1":0,"eyebrows_3":3,"complexion_1":10,"skin_md_weight":45,"chest_2":0,"pants_1":52,"helmet_2":-1,"blemishes_1":0,"mask_2":2,"age_2":0,"makeup_4":7,"nose_1":-8,"blush_2":5,"eyebrows_1":0,"torso_1":1627,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"sun_2":0,"bodyb_2":0,"beard_3":0,"torso_2":0,"chain_1":0,"makeup_3":2,"cheeks_1":0,"nose_2":0,"eyebrows_6":0,"watches_1":0,"face_1":0,"jaw_1":-1,"decals_1":0}', '{"chin_4":-3,"ears_2":0,"chin_1":1,"glasses_2":0,"complexion_2":0,"tshirt_1":14,"nose_4":10,"chain_2":0,"lipstick_3":22,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-3,"chin_3":-7,"sex":1,"hair_2":0,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":3,"moles_1":3,"ears_1":23,"mask_1":0,"beard_2":0,"mom":21,"glasses_1":74,"beard_4":0,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-2,"neck_thickness":-10,"sun_1":0,"pants_2":2,"eyebrows_4":3,"face_2":21,"face_3":6,"skin":12,"nose_3":10,"dad":0,"arms_2":0,"lipstick_2":5,"tshirt_2":0,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"watches_2":0,"age_1":0,"bracelets_1":-1,"bags_2":0,"hair_1":545,"face_md_weight":0,"arms":19,"cheeks_2":0,"lipstick_1":4,"nose_6":0,"blush_3":5,"shoes_1":421,"shoes_2":0,"eyebrows_5":0,"chest_3":0,"lipstick_4":22,"jaw_2":-1,"bproof_1":53,"eyebrows_3":3,"complexion_1":10,"skin_md_weight":45,"chest_2":0,"pants_1":52,"helmet_2":-1,"blemishes_1":0,"mask_2":2,"age_2":0,"makeup_4":7,"nose_1":-8,"blush_2":5,"eyebrows_1":0,"torso_1":366,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"sun_2":0,"bodyb_2":0,"beard_3":0,"torso_2":9,"chain_1":463,"makeup_3":2,"cheeks_1":0,"nose_2":0,"eyebrows_6":0,"watches_1":0,"face_1":0,"jaw_1":-1,"decals_1":0}', '[]', '[{"label":"pf 1","status":true},{"label":"Charger","status":true},{"label":"Van","status":true},{"label":"Ford","status":true},{"label":"FBI 2","status":true},{"label":"FBI","status":true},{"status":true,"label":"poldubs"},{"status":true,"label":"urus"},{"status":true,"label":"vpi fbi"},{"status":true,"label":"pdbuff"}]', '[{"label":"Buzzard 2","status":true}]', '[{"name":"weapon_stungun","status":true},{"name":"handcuffkey","status":true},{"name":"weapon_combatpistol","status":true},{"name":"pistol_ammo","status":true},{"name":"handcuff","status":true},{"name":"cb_milkshake","status":true}]'),
	(106, 'fbi', 5, 'criminal', 'Ab Darchi', 0, '{"makeup_3":0,"cheeks_3":0,"beard_3":27,"shoes_1":20,"lipstick_3":0,"skin_dad":0,"nose_4":5,"sun_1":0,"nose_3":4,"watches_2":0,"glasses_2":0,"glasses_1":5,"blemishes_1":0,"bracelets_1":11,"bags_1":0,"torso_1":292,"face_3":5,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":-1,"hair_color_2":28,"bproof_2":0,"arms":4,"eyebrows_4":0,"skin_mom":21,"bodyb_4":0,"dad":0,"hair_color_1":26,"chin_2":0,"chin_4":0,"decals_1":0,"skin_color":0,"decals_2":0,"blush_2":0,"blemishes_2":0,"age_1":0,"shoes_2":3,"bags_2":0,"bracelets_2":0,"age_2":0,"chest_1":0,"arms_2":0,"neck_thickness":0,"eyebrows_6":0,"eyebrows_5":0,"beard_2":10,"cheeks_1":0,"lipstick_4":0,"blush_1":0,"moles_2":0,"mom":21,"chin_1":0,"torso_2":15,"hair_2":0,"skin_opacity":0.3,"nose_1":0,"lipstick_1":0,"face_md_weight":50,"eye_color":2,"eyebrows_2":10,"face_2":21,"chin_3":0,"mask_2":2,"pants_2":5,"watches_1":0,"sun_2":0,"jaw_2":0,"eyebrows_1":12,"eyebrows_3":0,"chest_2":0,"helmet_1":-1,"nose_6":0,"bodyb_2":0,"tshirt_1":31,"skin_md_weight":50,"makeup_1":0,"complexion_2":0,"tshirt_2":0,"skin":12,"hair_1":623,"lip_thickness":0,"beard_4":0,"chain_2":0,"nose_5":0,"complexion_1":0,"helmet_2":-1,"beard_1":11,"bproof_1":0,"mask_1":0,"chain_1":10,"moles_1":0,"ears_1":0,"pants_1":24,"makeup_2":0,"lipstick_2":0,"makeup_4":0,"jaw_1":0,"ears_2":0,"sex":0,"cheeks_2":0,"chest_3":0,"eye_squint":0,"blush_3":0}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"FBI"}]', '[]', '[{"name":"latte","status":true},{"name":"chargingcable","status":true},{"name":"cookie","status":true}]'),
	(107, 'fbi', 6, 'headoff', 'OFF', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(108, 'fbi', 7, 'staff', 'OFF', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(109, 'fbi', 8, 'supervisor', 'OFF', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(110, 'fbi', 9, 'director', 'OFF', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(111, 'fbi', 10, 'deputydirector', 'OFF', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(112, 'fbi', 11, 'chief', 'OFF', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(113, 'fbi', 12, 'deputychief', 'OFF', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"handcuff"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"radio"}]'),
	(114, 'fbi', 13, 'chiefmanager', 'AssociateDeputy', 4000, '{"shoes_2":0,"bodyb_3":-1,"tshirt_2":0,"beard_2":10,"sun_1":0,"makeup_1":0,"jaw_2":0,"complexion_2":0,"chin_1":0,"cheeks_1":0,"tshirt_1":160,"skin_md_weight":50,"neck_thickness":0,"hair_1":658,"helmet_1":-1,"nose_1":0,"moles_2":0,"nose_4":5,"skin_mom":21,"ears_1":-1,"beard_4":0,"face_2":21,"torso_2":1,"makeup_2":0,"chest_1":0,"decals_1":0,"jaw_1":0,"face_3":5,"age_1":0,"bags_2":0,"blush_2":0,"mom":21,"bracelets_2":0,"bodyb_1":-1,"skin_color":0,"glasses_2":0,"chin_4":0,"sun_2":0,"bproof_1":0,"chin_3":0,"makeup_4":0,"lipstick_2":0,"skin":12,"eyebrows_5":0,"eyebrows_4":0,"nose_5":0,"nose_3":4,"skin_dad":0,"skin_opacity":0.3,"chain_1":0,"bags_1":0,"helmet_2":-1,"lipstick_1":0,"cheeks_2":0,"ears_2":-1,"pants_2":0,"beard_3":0,"face_md_weight":50,"makeup_3":0,"face_1":0,"hair_color_1":1,"sex":0,"chain_2":0,"mask_2":0,"bproof_2":0,"watches_2":-1,"eyebrows_2":10,"beard_1":11,"mask_1":0,"nose_6":0,"eyebrows_6":0,"bracelets_1":-1,"pants_1":24,"chest_3":0,"cheeks_3":0,"eye_squint":0,"dad":0,"bodyb_4":0,"blush_3":0,"lipstick_4":0,"nose_2":0,"arms":28,"bodyb_2":0,"age_2":0,"glasses_1":5,"hair_color_2":29,"hair_2":0,"lipstick_3":0,"moles_1":0,"decals_2":0,"lip_thickness":0,"complexion_1":0,"blemishes_1":0,"arms_2":0,"blemishes_2":0,"blush_1":0,"eyebrows_1":12,"chest_2":0,"eye_color":2,"chin_2":0,"shoes_1":10,"eyebrows_3":0,"watches_1":-1,"torso_1":1229}', '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":10,"decals_2":0,"beard_2":10,"complexion_1":0,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":2,"bproof_1":53,"moles_2":0,"moles_1":0,"jaw_2":0,"chin_4":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"chin_2":0,"mom":23,"decals_1":0,"eyebrows_6":0,"chain_2":0,"nose_2":0,"bags_1":0,"makeup_2":0,"shoes_1":10,"torso_2":0,"skin":12,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"eyebrows_4":0,"tshirt_1":33,"cheeks_2":0,"glasses_1":7,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"shoes_2":0,"nose_5":0,"blemishes_1":0,"tshirt_2":0,"nose_1":0,"bodyb_3":-1,"helmet_1":-1,"age_2":0,"mask_2":2,"eyebrows_3":0,"chain_1":0,"chest_2":0,"glasses_2":0,"eye_color":0,"bracelets_2":0,"blush_3":0,"hair_1":37,"sun_1":0,"face_2":21,"ears_1":-1,"makeup_1":0,"beard_3":0,"makeup_4":0,"arms":20,"hair_2":0,"eyebrows_5":0,"bodyb_1":-1,"eye_squint":0,"nose_4":0,"skin_md_weight":50,"face_md_weight":48,"lipstick_4":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"cheeks_1":0,"pants_2":0,"pants_1":28,"sun_2":0,"ears_2":-1,"eyebrows_2":10,"lipstick_1":0,"bags_2":0,"hair_color_2":0,"eyebrows_1":30,"torso_1":31,"age_1":0,"hair_color_1":0,"jaw_1":0,"beard_1":10,"chest_3":0}', '{"eyebrows_4":3,"ears_2":0,"jaw_2":-2,"glasses_2":0,"complexion_2":2,"tshirt_1":789,"nose_4":10,"age_1":0,"lipstick_3":22,"decals_2":0,"chest_3":0,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-9,"chin_3":-7,"sex":1,"face_3":6,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":4,"moles_1":0,"ears_1":23,"mask_1":0,"chain_1":460,"mom":21,"bodyb_2":0,"blush_3":5,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-1,"neck_thickness":-10,"torso_1":1627,"arms_2":0,"eyebrows_5":0,"shoes_2":0,"glasses_1":74,"skin":12,"nose_3":10,"eyebrows_1":0,"sun_1":0,"lipstick_2":5,"tshirt_2":9,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"bags_2":0,"face_2":21,"bracelets_1":-1,"helmet_1":-1,"hair_1":545,"face_md_weight":0,"arms":23,"cheeks_2":0,"lipstick_1":4,"watches_1":0,"blush_2":5,"shoes_1":421,"age_2":0,"beard_4":0,"hair_2":0,"lipstick_4":22,"pants_2":3,"nose_6":0,"eyebrows_3":3,"dad":0,"skin_md_weight":45,"chest_2":0,"pants_1":253,"helmet_2":-1,"blemishes_1":0,"nose_2":0,"sun_2":0,"makeup_4":7,"nose_1":-8,"face_1":0,"beard_2":0,"mask_2":2,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"watches_2":0,"bproof_1":54,"beard_3":0,"chin_4":-3,"decals_1":0,"makeup_3":2,"cheeks_1":0,"torso_2":1,"eyebrows_6":0,"chin_1":1,"complexion_1":10,"jaw_1":-2,"chain_2":0}', '{"chin_4":-3,"ears_2":0,"chin_1":1,"glasses_2":0,"complexion_2":0,"tshirt_1":14,"nose_4":10,"chain_2":0,"lipstick_3":22,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-3,"chin_3":-7,"sex":1,"hair_2":0,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":3,"moles_1":3,"ears_1":23,"mask_1":0,"beard_2":0,"mom":21,"glasses_1":74,"beard_4":0,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-2,"neck_thickness":-10,"sun_1":0,"pants_2":3,"eyebrows_4":3,"face_2":21,"face_3":6,"skin":12,"nose_3":10,"dad":0,"arms_2":0,"lipstick_2":5,"tshirt_2":0,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"watches_2":0,"age_1":0,"bracelets_1":-1,"bags_2":0,"hair_1":545,"face_md_weight":0,"arms":23,"cheeks_2":0,"lipstick_1":4,"nose_6":0,"blush_3":5,"shoes_1":421,"shoes_2":0,"eyebrows_5":0,"chest_3":0,"lipstick_4":22,"jaw_2":-1,"bproof_1":53,"eyebrows_3":3,"complexion_1":10,"skin_md_weight":45,"chest_2":0,"pants_1":253,"helmet_2":-1,"blemishes_1":0,"mask_2":2,"age_2":0,"makeup_4":7,"nose_1":-8,"blush_2":5,"eyebrows_1":0,"torso_1":136,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"sun_2":0,"bodyb_2":0,"beard_3":0,"torso_2":3,"chain_1":463,"makeup_3":2,"cheeks_1":0,"nose_2":0,"eyebrows_6":0,"watches_1":0,"face_1":0,"jaw_1":-1,"decals_1":0}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"divisionManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"heliManagement","status":false}]', '[{"status":true,"label":"pf 1"},{"status":true,"label":"poldubs"},{"status":true,"label":"FBI"},{"status":true,"label":"FBI 2"},{"status":true,"label":"Ford"},{"status":true,"label":"Van"},{"status":true,"label":"Charger"},{"status":true,"label":"urus"},{"status":true,"label":"vpi fbi"},{"status":true,"label":"pdbuff"}]', '[{"label":"Buzzard 2","status":true}]', '[{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"weapon_assaultrifle"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"lockpick"},{"status":true,"name":"weapon_specialcarbine"},{"status":true,"name":"carkey"},{"status":true,"name":"blowtorch"},{"status":true,"name":"latte"},{"status":true,"name":"suppressor_attachment"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"seed_marijuana"},{"status":true,"name":"cookie"},{"status":true,"name":"marijuana"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"cocaine"},{"status":true,"name":"shotgun_ammo"},{"status":true,"name":"smg_ammo"},{"status":true,"name":"bandage"},{"status":true,"name":"flour"},{"status":true,"name":"seed_cocaine"},{"status":true,"name":"weapon_combatpistol"}]'),
	(115, 'fbi', 14, 'manager', 'Director Team', 4500, '{"eye_squint":0,"skin":12,"chin_3":0,"chin_2":0,"moles_2":0,"tshirt_2":4,"blush_1":0,"helmet_1":-1,"lipstick_4":0,"blemishes_2":0,"hair_1":48,"bodyb_1":-1,"eyebrows_5":0,"decals_2":0,"blush_2":0,"ears_2":-1,"beard_4":0,"complexion_1":0,"makeup_1":0,"nose_5":0,"bags_2":0,"lip_thickness":0,"dad":0,"beard_2":0,"chest_1":0,"eye_color":0,"ears_1":-1,"blemishes_1":0,"jaw_2":0,"cheeks_1":0,"hair_color_2":26,"tshirt_1":178,"glasses_2":0,"nose_1":0,"neck_thickness":0,"cheeks_3":0,"cheeks_2":0,"skin_opacity":0.3,"nose_3":0,"face_md_weight":50,"sex":0,"moles_1":0,"sun_2":0,"bodyb_3":-1,"eyebrows_4":0,"eyebrows_2":0,"eyebrows_1":0,"blush_3":0,"watches_1":-1,"chain_1":376,"shoes_2":0,"face_1":0,"makeup_2":0,"mom":21,"hair_2":0,"bproof_1":54,"skin_md_weight":50,"chest_3":0,"chest_2":0,"arms_2":0,"torso_1":1229,"torso_2":1,"glasses_1":5,"helmet_2":-1,"beard_3":0,"nose_4":0,"chin_4":0,"eyebrows_3":0,"skin_color":0,"age_1":0,"bracelets_2":0,"bags_1":179,"bodyb_2":0,"bproof_2":0,"skin_mom":21,"complexion_2":0,"mask_1":0,"hair_color_1":0,"makeup_3":0,"jaw_1":0,"bodyb_4":0,"nose_6":0,"lipstick_3":0,"age_2":0,"pants_1":24,"face_2":21,"decals_1":0,"mask_2":2,"eyebrows_6":0,"makeup_4":0,"skin_dad":0,"beard_1":0,"nose_2":0,"watches_2":-1,"bracelets_1":-1,"chin_1":0,"lipstick_2":0,"chain_2":0,"face_3":5,"shoes_1":10,"sun_1":0,"pants_2":0,"arms":22,"lipstick_1":0}', '{"nose_4":0,"bodyb_4":0,"face_3":5,"makeup_3":0,"blemishes_2":0,"skin_color":0,"watches_2":-1,"chin_3":0,"eyebrows_4":0,"complexion_2":0,"cheeks_1":0,"bproof_2":2,"eye_squint":0,"hair_2":0,"chain_2":0,"sun_2":0,"beard_1":0,"bags_2":0,"arms_2":0,"eyebrows_1":0,"jaw_2":0,"dad":0,"lipstick_2":0,"skin_opacity":0.3,"torso_2":25,"pants_2":0,"skin_dad":0,"complexion_1":0,"chest_1":0,"nose_2":0,"bags_1":0,"helmet_1":119,"age_1":0,"makeup_4":0,"ears_1":-1,"lipstick_3":0,"sex":0,"hair_1":48,"skin":12,"neck_thickness":0,"nose_1":0,"eye_color":0,"glasses_1":9,"decals_2":0,"arms":26,"makeup_1":0,"eyebrows_6":0,"beard_3":0,"face_1":0,"nose_6":0,"nose_3":0,"blemishes_1":0,"cheeks_2":0,"skin_mom":21,"face_2":21,"sun_1":0,"chest_2":0,"beard_4":0,"jaw_1":0,"tshirt_2":0,"eyebrows_2":0,"decals_1":0,"hair_color_1":0,"eyebrows_5":0,"helmet_2":0,"moles_2":0,"chin_4":0,"blush_1":0,"torso_1":1232,"hair_color_2":26,"pants_1":47,"bracelets_1":-1,"mask_2":2,"lipstick_4":0,"watches_1":-1,"blush_2":0,"chest_3":0,"chin_1":0,"makeup_2":0,"glasses_2":0,"shoes_1":25,"chin_2":0,"bproof_1":172,"bodyb_3":-1,"chain_1":112,"bodyb_2":0,"cheeks_3":0,"blush_3":0,"eyebrows_3":0,"shoes_2":0,"nose_5":0,"age_2":0,"ears_2":-1,"lip_thickness":0,"face_md_weight":50,"lipstick_1":0,"bracelets_2":0,"mask_1":0,"beard_2":0,"skin_md_weight":50,"bodyb_1":-1,"moles_1":0,"mom":21,"tshirt_1":332}', '{"eyebrows_4":3,"ears_2":0,"jaw_2":-2,"glasses_2":0,"complexion_2":2,"tshirt_1":77,"nose_4":10,"age_1":0,"lipstick_3":22,"decals_2":0,"chest_3":0,"blemishes_2":0,"bodyb_1":0,"lip_thickness":-9,"chin_3":-7,"sex":1,"face_3":6,"eyebrows_2":10,"bodyb_4":0,"eye_squint":0,"blush_1":4,"moles_1":0,"ears_1":23,"mask_1":0,"chain_1":460,"mom":21,"bodyb_2":0,"blush_3":5,"chest_1":0,"bags_1":0,"eye_color":3,"nose_5":-1,"makeup_2":"10","beard_1":0,"cheeks_3":-1,"neck_thickness":-10,"torso_1":1627,"arms_2":0,"eyebrows_5":0,"shoes_2":0,"glasses_1":74,"skin":12,"nose_3":10,"eyebrows_1":0,"sun_1":0,"lipstick_2":5,"tshirt_2":3,"bracelets_2":0,"moles_2":4,"hair_color_1":3,"bags_2":0,"face_2":21,"bracelets_1":-1,"helmet_1":-1,"hair_1":545,"face_md_weight":0,"arms":23,"cheeks_2":0,"lipstick_1":4,"watches_1":0,"blush_2":5,"shoes_1":421,"age_2":0,"beard_4":0,"hair_2":0,"lipstick_4":22,"pants_2":3,"nose_6":0,"eyebrows_3":3,"dad":0,"skin_md_weight":45,"chest_2":0,"pants_1":253,"helmet_2":-1,"blemishes_1":0,"nose_2":0,"sun_2":0,"makeup_4":7,"nose_1":-8,"face_1":0,"beard_2":0,"mask_2":2,"bodyb_3":-1,"hair_color_2":3,"chin_2":0,"bproof_2":0,"makeup_1":1,"watches_2":0,"bproof_1":54,"beard_3":0,"chin_4":-3,"decals_1":0,"makeup_3":2,"cheeks_1":0,"torso_2":1,"eyebrows_6":0,"chin_1":1,"complexion_1":10,"jaw_1":-2,"chain_2":0}', '{"bracelets_1":-1,"tshirt_2":0,"lipstick_4":22,"chin_4":-3,"eyebrows_4":3,"hair_color_1":3,"hair_1":545,"makeup_2":"10","decals_2":0,"bodyb_3":-1,"eyebrows_6":0,"beard_4":0,"ears_1":23,"lipstick_3":22,"chain_1":463,"face_1":0,"face_3":6,"mask_1":0,"helmet_2":-1,"bproof_2":0,"cheeks_3":-1,"chest_1":0,"watches_1":0,"blush_3":5,"watches_2":0,"lipstick_1":4,"blush_1":4,"mask_2":2,"pants_2":3,"bproof_1":54,"chest_2":0,"hair_2":0,"blemishes_1":0,"moles_2":4,"beard_1":0,"eyebrows_2":10,"eyebrows_5":0,"bodyb_1":0,"lipstick_2":5,"makeup_3":2,"age_2":0,"torso_2":5,"nose_5":-1,"makeup_1":1,"age_1":0,"face_md_weight":0,"face_2":21,"neck_thickness":-10,"eyebrows_1":0,"glasses_1":74,"helmet_1":-1,"arms":23,"bodyb_4":0,"chin_3":-7,"bracelets_2":0,"bags_1":0,"shoes_2":0,"decals_1":0,"chest_3":0,"eye_squint":0,"bags_2":0,"pants_1":253,"sun_2":0,"cheeks_1":0,"sun_1":0,"hair_color_2":3,"complexion_2":2,"arms_2":0,"complexion_1":10,"eyebrows_3":3,"torso_1":366,"nose_3":10,"dad":0,"jaw_2":-2,"chin_2":0,"blush_2":5,"shoes_1":421,"sex":1,"jaw_1":-2,"lip_thickness":-9,"glasses_2":0,"bodyb_2":0,"nose_1":-8,"ears_2":0,"nose_6":0,"chain_2":0,"cheeks_2":0,"blemishes_2":0,"mom":21,"eye_color":3,"tshirt_1":14,"skin_md_weight":45,"nose_4":10,"beard_3":0,"moles_1":0,"chin_1":1,"skin":12,"makeup_4":7,"beard_2":0,"nose_2":0}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"divisionManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"}]', '[{"label":"pf 1","status":true},{"label":"Charger","status":true},{"label":"Van","status":true},{"label":"Ford","status":true},{"label":"FBI 2","status":true},{"label":"FBI","status":true},{"label":"poldubs","status":true},{"label":"vpi fbi","status":true},{"label":"urus","status":true},{"label":"pdbuff","status":true},{"label":"fcahl","status":true}]', '[{"status":true,"label":"Buzzard CID"},{"status":true,"label":"Buzzard 2"}]', '[{"name":"pistol_ammo","status":true},{"name":"handcuff","status":true},{"name":"handcuffkey","status":true},{"name":"weapon_stungun","status":true},{"status":true,"name":"drum_attachment"},{"status":true,"name":"suppressor_attachment"},{"status":true,"name":"weapon_specialcarbine"},{"status":true,"name":"shotgun_ammo"},{"status":true,"name":"weapon_pistol"},{"status":true,"name":"rifle_ammo"},{"name":"flour","status":true},{"name":"weapon_assaultrifle","status":true},{"name":"seed_marijuana","status":true},{"name":"seed_amphetamine","status":true},{"name":"chomochi","status":true},{"name":"latte","status":true},{"name":"phone","status":true},{"name":"weapon_snspistol","status":true},{"name":"seed_cocaine","status":true},{"name":"marijuana","status":true},{"name":"cocaine","status":true},{"name":"blowtorch","status":true},{"name":"weapon_smg","status":true},{"name":"chargingcable","status":true},{"name":"lockpick","status":true},{"name":"weapon_combatpistol","status":true},{"name":"bank_card","status":true},{"name":"radio","status":true},{"name":"bandage","status":true},{"name":"weapon_carbinerifle","status":true},{"status":true,"name":"cookie"}]'),
	(116, 'fbi', 16, 'boss', 'Director Team', 5000, '{"eyebrows_4":0,"ears_2":-1,"chin_1":0,"glasses_2":0,"complexion_2":0,"tshirt_1":178,"nose_4":0,"chain_2":0,"lipstick_3":0,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":-1,"nose_6":0,"chin_3":0,"age_2":0,"hair_2":0,"eyebrows_2":0,"bodyb_4":0,"eye_squint":0,"blush_1":0,"moles_1":0,"ears_1":-1,"mask_1":345,"beard_2":0,"mom":21,"glasses_1":5,"blush_3":0,"chest_1":0,"bags_1":0,"eye_color":0,"nose_5":0,"skin_color":0,"makeup_2":0,"beard_1":0,"blush_2":0,"dad":0,"cheeks_3":0,"mask_2":5,"chain_1":376,"lipstick_1":0,"skin_mom":21,"nose_1":0,"chest_2":0,"shoes_2":0,"skin":12,"nose_3":0,"chest_3":0,"arms_2":0,"lipstick_2":0,"tshirt_2":4,"bracelets_2":0,"moles_2":0,"hair_color_1":0,"watches_2":-1,"eyebrows_1":0,"bracelets_1":-1,"sex":0,"hair_1":48,"face_md_weight":50,"arms":22,"cheeks_2":0,"bproof_1":55,"age_1":0,"skin_opacity":0.3,"shoes_1":10,"face_2":21,"lip_thickness":0,"neck_thickness":0,"lipstick_4":0,"hair_color_2":26,"chin_4":0,"eyebrows_5":0,"face_3":5,"skin_md_weight":50,"face_1":0,"watches_1":-1,"helmet_2":-1,"blemishes_1":0,"complexion_1":0,"chin_2":0,"makeup_4":0,"nose_2":0,"beard_4":0,"decals_1":0,"eyebrows_3":0,"bodyb_3":-1,"torso_2":1,"sun_1":0,"bproof_2":0,"makeup_1":0,"bodyb_2":0,"beard_3":0,"torso_1":1229,"pants_1":24,"sun_2":0,"makeup_3":0,"cheeks_1":0,"pants_2":0,"eyebrows_6":0,"skin_dad":0,"bags_2":0,"jaw_1":0,"jaw_2":0}', '{"arms":22,"hair_2":0,"bags_1":0,"jaw_1":0,"shoes_1":24,"bproof_2":2,"lip_thickness":0,"glasses_2":0,"chin_1":0,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":15,"blush_3":0,"nose_5":0,"bproof_1":181,"skin":12,"torso_1":1235,"eyebrows_2":10,"lipstick_1":0,"pants_1":31,"face_md_weight":50,"skin_dad":0,"sex":0,"eyebrows_6":0,"beard_2":10,"sun_1":0,"mask_2":13,"hair_1":658,"face_1":0,"makeup_4":0,"makeup_1":0,"beard_3":0,"ears_1":-1,"blush_2":0,"ears_2":-1,"bracelets_2":0,"bodyb_3":-1,"mom":21,"blush_1":0,"nose_2":0,"bodyb_1":-1,"bracelets_1":-1,"nose_4":5,"eyebrows_1":12,"complexion_1":0,"decals_2":0,"chest_2":0,"skin_mom":21,"complexion_2":0,"eyebrows_5":0,"face_3":5,"skin_color":0,"face_2":21,"watches_1":-1,"makeup_3":0,"tshirt_1":312,"shoes_2":0,"sun_2":0,"nose_6":0,"hair_color_2":29,"chain_1":376,"eye_color":2,"age_2":0,"eye_squint":0,"chest_1":0,"chest_3":0,"bodyb_4":0,"moles_1":0,"arms_2":0,"skin_md_weight":50,"nose_1":0,"lipstick_3":0,"age_1":0,"makeup_2":0,"lipstick_2":0,"chain_2":0,"chin_2":0,"neck_thickness":0,"lipstick_4":0,"cheeks_2":0,"hair_color_1":1,"watches_2":-1,"blemishes_1":0,"pants_2":0,"mask_1":169,"bags_2":0,"bodyb_2":0,"torso_2":8,"dad":0,"helmet_2":0,"jaw_2":0,"blemishes_2":0,"helmet_1":119,"beard_1":11,"cheeks_3":0,"decals_1":0,"beard_4":0,"cheeks_1":0,"chin_4":0,"moles_2":0,"skin_opacity":0.3,"nose_3":4,"chin_3":0}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"label":"pf 1","status":true},{"label":"poldubs","status":true},{"label":"FBI","status":true},{"label":"FBI 2","status":true},{"label":"Ford","status":true},{"label":"Van","status":true},{"status":true,"label":"fcahl"},{"label":"Charger","status":true},{"status":true,"label":"pdbuff"},{"status":true,"label":"vpi fbi"},{"status":true,"label":"urus"}]', '[{"status":true,"label":"Buzzard CID"},{"status":true,"label":"Buzzard 2"}]', '[{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"shotgun_ammo"},{"status":true,"name":"drum_attachment"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"weapon_smg"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"weapon_specialcarbine"},{"status":true,"name":"chargingcable"},{"status":true,"name":"weapon_assaultrifle"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"carkey"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"weapon_pistol"},{"status":true,"name":"blowtorch"},{"status":true,"name":"latte"},{"status":true,"name":"chomochi"},{"status":true,"name":"lockpick"},{"status":true,"name":"suppressor_attachment"},{"status":true,"name":"bank_card"},{"status":true,"name":"cocaine"},{"status":true,"name":"phone"},{"status":true,"name":"flour"},{"status":true,"name":"seed_marijuana"},{"status":true,"name":"marijuana"},{"status":true,"name":"seed_amphetamine"},{"status":true,"name":"seed_cocaine"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"cookie"},{"status":true,"name":"radio"}]'),
	(123, 'ambulance', 8, 'specialist', 'Doctor', 3500, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1250,"skin_dad":0,"bracelets_2":0,"torso_2":10,"arms_2":3,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":0,"arms":176,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":372,"glasses_2":0,"shoes_2":1,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":-1,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":34,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":303,"hair_2":0,"lipstick_2":0,"helmet_2":-1,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":1,"nose_6":0,"nose_3":0,"ears_2":0,"complexion_1":1,"bodyb_2":0,"tshirt_1":342,"chest_1":1,"pants_1":24,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"helmet_1":-1}', '{}', '{"mom":21,"pants_2":3,"mask_1":0,"torso_2":9,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":406,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":14,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":11,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":1639,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":88,"tshirt_2":0,"pants_1":253,"nose_4":0,"shoes_2":0,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[]', '[{"status":true,"label":"Ambulance"},{"status":true,"label":"Ambulance 2"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(124, 'ambulance', 9, 'supervisor', 'Specialist', 3800, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1224,"skin_dad":0,"bracelets_2":0,"torso_2":0,"arms_2":0,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":2,"arms":93,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":331,"glasses_2":0,"shoes_2":0,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":-1,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":35,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":303,"hair_2":0,"lipstick_2":0,"helmet_2":-1,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":1,"nose_6":0,"nose_3":0,"ears_2":-1,"complexion_1":1,"bodyb_2":0,"tshirt_1":60,"chest_1":1,"pants_1":24,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"helmet_1":-1}', '{}', '{"mom":21,"pants_2":3,"mask_1":0,"torso_2":18,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":352,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":14,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":24,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":1637,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":235,"tshirt_2":0,"pants_1":253,"nose_4":0,"shoes_2":1,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[{"status":false,"model":"divisionManagement"}]', '[{"status":true,"label":"Ambulance"}]', '[]', '[{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(125, 'ambulance', 10, 'medicaldirector', 'Resident', 4000, '{"age_1":0,"makeup_4":0,"moles_1":6,"mom":31,"dad":12,"chain_1":331,"lipstick_2":1,"chest_1":0,"helmet_2":-1,"pants_1":24,"eye_color":3,"age_2":0,"nose_4":8,"chin_1":1,"bodyb_2":0,"chest_3":0,"jaw_1":6,"hair_1":376,"makeup_3":0,"hair_color_1":2,"hair_2":0,"blemishes_2":0,"face_1":0,"bracelets_2":0,"bags_2":0,"complexion_1":2,"bproof_2":0,"mask_1":0,"bodyb_3":-1,"arms":12,"bproof_1":0,"chin_3":8,"skin_md_weight":50,"blush_3":0,"watches_1":-1,"helmet_1":-1,"jaw_2":4,"skin_mom":21,"cheeks_3":4,"shoes_2":0,"decals_1":0,"pants_2":1,"glasses_2":-1,"skin_color":0,"mask_2":2,"eyebrows_6":8,"neck_thickness":1,"glasses_1":-1,"watches_2":-1,"complexion_2":3,"chin_4":3,"lipstick_4":0,"nose_2":2,"bodyb_4":0,"cheeks_2":7,"sun_2":0,"face_3":5,"eyebrows_3":0,"face_2":21,"nose_6":0,"blush_1":0,"makeup_2":0,"ears_1":-1,"cheeks_1":3,"nose_1":2,"beard_4":0,"torso_1":1225,"sex":0,"bracelets_1":9,"shoes_1":15,"tshirt_1":349,"eyebrows_2":10,"eyebrows_4":0,"moles_2":7,"nose_5":-3,"skin":12,"arms_2":0,"nose_3":7,"sun_1":0,"torso_2":5,"face_md_weight":47,"ears_2":-1,"eyebrows_1":32,"skin_dad":0,"lip_thickness":-4,"eye_squint":3,"beard_1":11,"blemishes_1":0,"blush_2":0,"makeup_1":0,"beard_2":10,"lipstick_1":0,"eyebrows_5":2,"bags_1":0,"tshirt_2":8,"chain_2":1,"decals_2":0,"lipstick_3":54,"hair_color_2":3,"skin_opacity":0.3,"chin_2":10,"bodyb_1":-1,"beard_3":3,"chest_2":0}', '{}', '{"mom":21,"pants_2":1,"mask_1":0,"torso_2":5,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":304,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":14,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":11,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":1639,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":88,"tshirt_2":0,"pants_1":37,"nose_4":0,"shoes_2":0,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[{"status":false,"model":"divisionManagement"}]', '[{"status":true,"label":"Ambulance"}]', '[]', '[{"name":"radio","status":true},{"name":"bandage","status":true},{"name":"medikit","status":true}]'),
	(126, 'ambulance', 11, 'boss', 'Medic Director', 4200, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":1225,"skin_dad":0,"bracelets_2":0,"torso_2":10,"arms_2":0,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":0,"arms":0,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":331,"glasses_2":0,"shoes_2":1,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":12,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":5,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":303,"hair_2":0,"lipstick_2":0,"helmet_2":-1,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":1,"nose_6":0,"nose_3":0,"ears_2":-1,"complexion_1":1,"bodyb_2":0,"tshirt_1":348,"chest_1":1,"pants_1":540,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":10,"helmet_1":-1}', '{}', '{"mom":21,"pants_2":1,"mask_1":0,"torso_2":1,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":27,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":64,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":11,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":57,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":28,"tshirt_2":0,"pants_1":6,"nose_4":0,"shoes_2":0,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[{"model":"divisionManagement","status":false},{"model":"boss","status":false},{"model":"heliManagement","status":false},{"model":"inventoryManagement","status":false}]', '[{"status":true,"label":"Ambulance"}]', '[{"status":true,"label":"buzzard"}]', '[{"name":"radio","status":true},{"name":"medikit","status":true},{"name":"bandage","status":true}]'),
	(127, 'ambulance', 12, 'boss', 'Assistant Chief', 4500, '{"chin_4":2,"ears_2":-1,"chin_1":0,"glasses_2":12,"complexion_2":10,"tshirt_1":69,"nose_4":4,"age_1":8,"lipstick_3":0,"decals_2":0,"helmet_1":-1,"blemishes_2":0,"bodyb_1":-1,"lip_thickness":-1,"chin_3":2,"sex":0,"hair_2":0,"eyebrows_2":10,"bodyb_4":0,"eyebrows_1":12,"blush_1":0,"moles_1":1,"ears_1":-1,"mask_1":0,"beard_2":"10","mom":21,"pants_2":11,"sun_2":0,"chest_1":0,"bags_1":0,"eye_color":45,"nose_5":0,"arms_2":0,"makeup_2":0,"bproof_1":0,"face_2":21,"torso_1":10,"cheeks_3":0,"neck_thickness":4,"nose_2":2,"chest_3":0,"skin_mom":21,"chain_1":331,"chest_2":0,"decals_1":0,"skin":12,"nose_3":5,"pants_1":28,"watches_2":-1,"lipstick_2":0,"tshirt_2":1,"bracelets_2":0,"moles_2":3,"hair_color_1":0,"bags_2":0,"helmet_2":-1,"bracelets_1":12,"age_2":0,"hair_1":79,"face_md_weight":50,"arms":14,"cheeks_2":4,"skin_dad":0,"eyebrows_4":0,"skin_opacity":0.3,"shoes_1":97,"nose_6":0,"mask_2":0,"shoes_2":0,"lipstick_4":0,"eyebrows_3":0,"bodyb_2":0,"eyebrows_5":1,"complexion_1":0,"skin_md_weight":50,"face_1":0,"watches_1":-1,"lipstick_1":0,"blemishes_1":0,"dad":12,"jaw_2":10,"makeup_4":0,"nose_1":-3,"skin_color":0,"chain_2":0,"beard_1":10,"bodyb_3":-1,"hair_color_2":9,"sun_1":0,"bproof_2":0,"makeup_1":0,"face_3":5,"blush_3":0,"beard_3":0,"chin_2":10,"torso_2":2,"makeup_3":0,"cheeks_1":5,"eye_squint":0,"eyebrows_6":0,"blush_2":0,"glasses_1":34,"jaw_1":5,"beard_4":0}', '{}', '{"mom":21,"pants_2":0,"mask_1":0,"torso_2":5,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":1,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":304,"nose_5":0,"beard_2":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"jaw_1":0,"decals_2":0,"eyebrows_2":0,"eyebrows_3":0,"bags_1":0,"beard_4":0,"beard_1":0,"sun_1":0,"skin":12,"beard_3":0,"skin_md_weight":50,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":39,"lip_thickness":0,"complexion_1":0,"decals_1":0,"eye_color":0,"face_1":0,"lipstick_3":21,"bracelets_1":-1,"dad":0,"bodyb_1":-1,"ears_1":-1,"nose_2":0,"chest_1":0,"nose_6":0,"moles_1":0,"ears_2":-1,"eyebrows_4":0,"chin_3":0,"blush_2":0,"makeup_2":"10","bodyb_3":-1,"glasses_1":20,"neck_thickness":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":553,"chin_2":0,"torso_1":57,"helmet_1":-1,"bags_2":0,"face_md_weight":50,"eyebrows_5":0,"chin_1":0,"hair_color_1":0,"chin_4":0,"sun_2":0,"arms":25,"tshirt_2":2,"pants_1":23,"nose_4":0,"shoes_2":1,"bracelets_2":0,"hair_2":0,"helmet_2":-1,"age_2":0,"nose_3":0,"sex":1,"chest_2":0,"blush_3":0,"lipstick_2":"6","bproof_1":0,"makeup_4":0,"makeup_3":0,"mask_2":2,"face_2":21,"eyebrows_6":0,"cheeks_3":0,"age_1":0,"cheeks_1":0,"face_3":6,"makeup_1":6,"chain_1":96}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"vehiclesManagement","status":false},{"model":"heliManagement","status":false},{"model":"inventoryManagement","status":false},{"model":"divisionManagement","status":true}]', '[{"status":true,"label":"Ambulance"},{"status":true,"label":"Urus"}]', '[{"label":"buzzard","status":true}]', '[{"name":"weapon_stungun","status":true},{"name":"icecream_strawberry","status":true},{"name":"radio","status":true},{"name":"medikit","status":true},{"name":"bandage","status":true},{"name":"weapon_combatpistol","status":true}]'),
	(128, 'ambulance', 13, 'boss', 'Deputy Chief', 4800, '{"mom":37,"eyebrows_6":-10,"bodyb_1":-1,"face_2":21,"complexion_2":1,"neck_thickness":0,"skin_opacity":0.3,"chin_4":0,"makeup_4":0,"skin_color":0,"torso_1":24,"skin_dad":0,"bracelets_2":0,"torso_2":7,"arms_2":0,"watches_1":-1,"blemishes_2":0,"bodyb_4":0,"decals_1":0,"makeup_1":0,"lipstick_3":0,"eyebrows_2":10,"skin":12,"beard_2":10,"mask_2":0,"arms":14,"skin_md_weight":50,"chin_3":0,"jaw_2":0,"chest_3":0,"age_2":0,"blush_3":0,"sex":0,"hair_1":110,"bodyb_3":-1,"beard_3":28,"bproof_2":0,"nose_4":4,"cheeks_1":-2,"makeup_3":0,"eyebrows_5":5,"hair_color_2":28,"dad":2,"beard_1":24,"nose_2":-1,"decals_2":0,"chain_1":331,"glasses_2":0,"shoes_2":1,"sun_2":0,"face_3":5,"eyebrows_1":2,"moles_1":0,"beard_4":0,"bags_1":0,"jaw_1":0,"age_1":0,"face_1":0,"cheeks_2":1,"nose_5":0,"bracelets_1":9,"blemishes_1":0,"eyebrows_4":0,"chest_2":10,"eye_squint":0,"hair_color_1":28,"lip_thickness":-9,"nose_1":-10,"glasses_1":39,"bags_2":0,"blush_1":0,"mask_1":0,"chin_2":0,"chin_1":0,"shoes_1":104,"hair_2":0,"lipstick_2":0,"helmet_2":-1,"watches_2":-1,"cheeks_3":-4,"eye_color":6,"lipstick_1":0,"pants_2":14,"nose_6":0,"nose_3":0,"ears_2":-1,"complexion_1":1,"bodyb_2":0,"tshirt_1":69,"chest_1":1,"pants_1":28,"sun_1":0,"skin_mom":21,"bproof_1":0,"eyebrows_3":0,"ears_1":-1,"moles_2":0,"blush_2":0,"chain_2":0,"lipstick_4":0,"makeup_2":0,"face_md_weight":50,"tshirt_2":0,"helmet_1":-1}', '{}', '{"age_1":0,"nose_4":10,"bodyb_4":0,"hair_1":581,"beard_2":0,"pants_2":0,"jaw_2":5,"cheeks_2":10,"arms_2":0,"bodyb_3":-1,"mom":21,"lipstick_2":4,"glasses_1":11,"glasses_2":0,"dad":0,"cheeks_3":-8,"chest_2":0,"chin_1":8,"nose_5":-1,"bodyb_2":0,"skin_md_weight":50,"eyebrows_5":0,"mask_2":2,"makeup_1":2,"hair_color_2":28,"eyebrows_2":10,"chin_4":-10,"decals_2":0,"nose_6":0,"bproof_2":19,"blemishes_2":0,"helmet_2":-1,"makeup_3":56,"face_md_weight":0,"blush_2":10,"eye_squint":0,"bproof_1":236,"bracelets_2":0,"face_1":0,"age_2":0,"beard_1":0,"chin_3":-2,"shoes_1":352,"eyebrows_6":0,"eyebrows_1":2,"tshirt_1":40,"bags_1":0,"ears_1":-1,"blush_1":3,"eye_color":2,"lipstick_1":1,"bracelets_1":-1,"makeup_2":10,"eyebrows_4":0,"chain_1":96,"neck_thickness":-10,"face_3":6,"chain_2":0,"torso_1":57,"beard_4":0,"torso_2":0,"complexion_2":0,"blemishes_1":0,"arms":21,"nose_1":-8,"watches_2":-1,"cheeks_1":-10,"helmet_1":-1,"sex":1,"mask_1":0,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"sun_2":0,"eyebrows_3":2,"watches_1":-1,"hair_2":0,"shoes_2":1,"chest_1":0,"skin":12,"lipstick_4":0,"moles_2":0,"tshirt_2":5,"pants_1":6,"decals_1":0,"lipstick_3":51,"hair_color_1":4,"face_2":21,"beard_3":0,"blush_3":13,"lip_thickness":-10,"makeup_4":0,"jaw_1":5,"ears_2":-1,"nose_3":10,"moles_1":0,"nose_2":0,"sun_1":0,"bags_2":0,"chin_2":5}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"status":true,"label":"BMW KM1000"},{"status":true,"label":"Virgilio"},{"status":true,"label":"Urus"},{"status":true,"label":"Ambulance"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"pdd"},{"status":true,"label":"Ambulance 2"},{"status":true,"label":"fchal"}]', '[{"status":true,"label":"buzzard"}]', '[{"name":"weapon_stungun","status":true},{"name":"icecream_strawberry","status":true},{"name":"radio","status":true},{"name":"bandage","status":true},{"name":"medikit","status":true}]'),
	(129, 'ambulance', 16, 'boss', 'Chief Of Medic', 5000, '{"mom":31,"pants_2":0,"mask_1":0,"torso_2":0,"blemishes_1":0,"blush_1":0,"blemishes_2":0,"moles_2":0,"glasses_2":0,"eye_squint":0,"lipstick_1":0,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"shoes_1":195,"nose_5":-2,"bags_2":0,"eyebrows_6":2,"bodyb_2":0,"complexion_2":0,"jaw_1":6,"decals_2":0,"eyebrows_2":10,"eyebrows_3":0,"bags_1":0,"beard_4":0,"torso_1":1232,"sun_1":0,"skin":12,"chin_4":-10,"chin_3":9,"eyebrows_1":0,"jaw_2":3,"bproof_2":0,"tshirt_1":15,"lip_thickness":-1,"makeup_2":0,"makeup_1":0,"face_2":21,"bodyb_1":-1,"lipstick_3":0,"bracelets_1":13,"cheeks_2":0,"neck_thickness":10,"cheeks_1":0,"chest_2":0,"ears_2":-1,"nose_6":0,"moles_1":0,"bodyb_3":-1,"face_1":0,"hair_2":2,"blush_2":0,"chain_1":126,"makeup_4":0,"eyebrows_4":0,"cheeks_3":-9,"arms_2":1,"bodyb_4":0,"nose_1":-6,"chest_3":0,"hair_color_2":4,"hair_1":127,"chin_2":3,"nose_3":2,"helmet_1":-1,"beard_3":3,"skin_md_weight":50,"eye_color":12,"chin_1":3,"ears_1":-1,"nose_2":4,"sun_2":0,"arms":92,"tshirt_2":0,"beard_2":"10","nose_4":10,"shoes_2":0,"bracelets_2":0,"age_1":1,"glasses_1":74,"age_2":3,"helmet_2":0,"sex":0,"chest_1":0,"blush_3":0,"lipstick_2":0,"bproof_1":0,"beard_1":11,"makeup_3":0,"mask_2":0,"pants_1":370,"complexion_1":0,"eyebrows_5":1,"hair_color_1":3,"decals_1":0,"face_3":5,"face_md_weight":61,"dad":0}', '{}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"label":"Virgilio","status":true},{"label":"Urus","status":true},{"label":"BMW KM1000","status":true},{"label":"Ambulance","status":true},{"label":"POLDUBS","status":true},{"label":"pdd","status":true},{"label":"sunsetfbi","status":true},{"label":"Ambulance 2","status":true}]', '[{"status":true,"label":"buzzard"}]', '[{"name":"medikit","status":true},{"name":"radio","status":true},{"name":"handcuffkey","status":true}]'),
	(130, 'offambulance', 8, 'specialist', 'Specialist', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(131, 'offambulance', 9, 'supervisor', 'Supervisor', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(132, 'offambulance', 10, 'medicaldirector', 'Medical Director', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(133, 'offambulance', 11, 'boss', 'Deputy Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(134, 'offambulance', 12, 'boss', 'Assistant Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(135, 'offambulance', 13, 'boss', 'Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(136, 'offambulance', 16, 'boss', 'Chief Of Medic', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(137, 'sheriff', 1, 'cadet', 'Deputy Trainee', 2500, '{"mom":21,"pants_2":1,"nose_2":0,"torso_2":1,"blemishes_1":0,"blush_1":0,"dad":0,"moles_2":0,"glasses_2":5,"eye_squint":0,"lipstick_1":0,"watches_1":-1,"chain_2":0,"watches_2":-1,"lipstick_4":0,"decals_1":0,"nose_5":0,"cheeks_3":0,"cheeks_2":0,"bodyb_2":0,"complexion_2":0,"skin_md_weight":50,"decals_2":0,"eyebrows_2":0,"chain_1":399,"bags_1":176,"beard_4":0,"beard_1":10,"sun_1":0,"skin":12,"chin_4":0,"blemishes_2":0,"eyebrows_1":0,"jaw_2":0,"bproof_2":0,"tshirt_1":15,"lip_thickness":0,"sex":0,"makeup_4":0,"bodyb_1":-1,"face_2":21,"lipstick_3":0,"bracelets_1":-1,"age_1":0,"neck_thickness":0,"makeup_2":0,"chin_2":0,"eye_color":0,"nose_6":0,"moles_1":0,"nose_4":0,"eyebrows_4":0,"hair_2":0,"blush_2":0,"cheeks_1":0,"face_md_weight":50,"hair_color_1":28,"eyebrows_5":0,"arms_2":0,"bodyb_4":0,"nose_1":0,"chest_3":0,"hair_color_2":0,"hair_1":10,"chest_1":0,"mask_1":0,"helmet_1":257,"chin_3":0,"arms":19,"eyebrows_3":0,"chin_1":0,"jaw_1":0,"torso_1":1220,"sun_2":0,"ears_2":-1,"tshirt_2":0,"bags_2":0,"complexion_1":0,"shoes_2":0,"bracelets_2":0,"face_1":0,"beard_3":27,"age_2":0,"helmet_2":0,"glasses_1":5,"chest_2":0,"blush_3":0,"lipstick_2":0,"bproof_1":0,"nose_3":0,"makeup_3":0,"mask_2":2,"pants_1":22,"eyebrows_6":0,"beard_2":10,"ears_1":-1,"shoes_1":24,"face_3":5,"makeup_1":0,"bodyb_3":-1}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Ford V"}]', '[]', '[{"name":"weapon_stungun","status":true}]'),
	(138, 'sheriff', 2, 'po1', 'Deputy I', 2500, '{"eyebrows_4":1,"ears_2":-1,"jaw_2":0,"glasses_2":0,"complexion_2":0,"tshirt_1":15,"nose_4":0,"chain_2":0,"lipstick_3":0,"decals_2":1,"helmet_1":-1,"blemishes_2":0,"bodyb_1":-1,"nose_6":0,"chin_3":0,"age_2":0,"face_3":5,"eyebrows_2":10,"bodyb_4":0,"eyebrows_1":23,"blush_1":0,"moles_1":0,"ears_1":-1,"mask_1":0,"beard_2":10,"mom":5,"glasses_1":5,"sun_2":0,"chest_1":0,"bags_1":176,"eye_color":5,"nose_5":0,"beard_4":0,"makeup_2":0,"bproof_1":182,"skin_color":0,"face_2":21,"cheeks_3":0,"mask_2":2,"eyebrows_3":1,"lip_thickness":0,"skin_mom":21,"neck_thickness":0,"nose_2":0,"age_1":0,"skin":12,"nose_3":0,"pants_2":0,"watches_2":-1,"lipstick_2":0,"tshirt_2":0,"bracelets_2":0,"moles_2":0,"hair_color_1":26,"shoes_2":0,"arms_2":0,"bracelets_1":-1,"bodyb_2":0,"hair_1":68,"face_md_weight":64,"arms":20,"cheeks_2":0,"chest_3":0,"chest_2":0,"skin_opacity":0.3,"shoes_1":27,"bags_2":0,"lipstick_1":0,"torso_1":1211,"lipstick_4":0,"chain_1":399,"watches_1":-1,"eyebrows_5":9,"decals_1":289,"skin_md_weight":50,"face_1":0,"pants_1":33,"helmet_2":0,"blemishes_1":0,"complexion_1":0,"blush_3":0,"makeup_4":0,"nose_1":0,"beard_1":11,"chin_1":0,"hair_2":0,"bodyb_3":-1,"torso_2":3,"sun_1":0,"bproof_2":7,"makeup_1":0,"dad":0,"hair_color_2":0,"beard_3":0,"chin_2":0,"blush_2":0,"makeup_3":0,"cheeks_1":0,"eye_squint":4,"eyebrows_6":7,"skin_dad":0,"sex":0,"jaw_1":0,"chin_4":0}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Ford V"},{"status":true,"label":"Sheriff"},{"status":true,"label":"Sheriff 2"}]', '[]', '[{"name":"handcuffkey","status":true},{"name":"weapon_snspistol","status":true},{"name":"radio","status":true},{"name":"weapon_pistol","status":true},{"name":"weapon_stungun","status":true}]'),
	(139, 'sheriff', 3, 'po2', 'Deputy II', 2500, '{"eyebrows_4":1,"ears_2":-1,"jaw_2":0,"glasses_2":0,"complexion_2":0,"tshirt_1":15,"nose_4":0,"chain_2":0,"lipstick_3":0,"decals_2":1,"helmet_1":-1,"blemishes_2":0,"bodyb_1":-1,"nose_6":0,"chin_3":0,"age_2":0,"face_3":5,"eyebrows_2":10,"bodyb_4":0,"eyebrows_1":23,"blush_1":0,"moles_1":0,"ears_1":-1,"mask_1":0,"beard_2":10,"mom":5,"glasses_1":5,"sun_2":0,"chest_1":0,"bags_1":175,"eye_color":5,"nose_5":0,"beard_4":0,"makeup_2":0,"bproof_1":182,"skin_color":0,"face_2":21,"cheeks_3":0,"mask_2":2,"eyebrows_3":1,"lip_thickness":0,"skin_mom":21,"neck_thickness":0,"nose_2":0,"age_1":0,"skin":12,"nose_3":0,"pants_2":0,"watches_2":-1,"lipstick_2":0,"tshirt_2":0,"bracelets_2":0,"moles_2":0,"hair_color_1":26,"shoes_2":0,"arms_2":0,"bracelets_1":-1,"bodyb_2":0,"hair_1":68,"face_md_weight":64,"arms":22,"cheeks_2":0,"chest_3":0,"chest_2":0,"skin_opacity":0.3,"shoes_1":24,"bags_2":0,"lipstick_1":0,"torso_1":1211,"lipstick_4":0,"chain_1":403,"watches_1":-1,"eyebrows_5":9,"decals_1":290,"skin_md_weight":50,"face_1":0,"pants_1":33,"helmet_2":0,"blemishes_1":0,"complexion_1":0,"blush_3":0,"makeup_4":0,"nose_1":0,"beard_1":11,"chin_1":0,"hair_2":0,"bodyb_3":-1,"torso_2":3,"sun_1":0,"bproof_2":7,"makeup_1":0,"dad":0,"hair_color_2":0,"beard_3":0,"chin_2":0,"blush_2":0,"makeup_3":0,"cheeks_1":0,"eye_squint":4,"eyebrows_6":7,"skin_dad":0,"sex":0,"jaw_1":0,"chin_4":0}', '{}', '{}', '{}', '[]', '[{"label":"fchal","status":true},{"label":"Ford V","status":true},{"status":true,"label":"Sheriff"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"PDBUFF"}]', '[]', '[{"name":"handcuffkey","status":true},{"name":"weapon_pistol","status":true},{"name":"radio","status":true},{"name":"phone","status":true},{"name":"weapon_stungun","status":true}]'),
	(140, 'sheriff', 4, 'po3', 'Deputy III', 2800, '{"eyebrows_4":1,"ears_2":0,"jaw_2":0,"glasses_2":0,"complexion_2":0,"tshirt_1":122,"nose_4":0,"chain_2":0,"lipstick_3":0,"decals_2":3,"helmet_1":-1,"blemishes_2":0,"bodyb_1":-1,"nose_6":0,"chin_3":0,"age_2":0,"face_3":5,"eyebrows_2":10,"bodyb_4":0,"eyebrows_1":23,"blush_1":0,"moles_1":0,"ears_1":-1,"mask_1":0,"beard_2":10,"mom":5,"glasses_1":5,"sun_2":0,"chest_1":0,"bags_1":176,"eye_color":5,"nose_5":0,"beard_4":0,"makeup_2":0,"bproof_1":182,"skin_color":0,"face_2":21,"cheeks_3":0,"mask_2":2,"eyebrows_3":1,"lip_thickness":0,"skin_mom":21,"neck_thickness":0,"nose_2":0,"age_1":0,"skin":12,"nose_3":0,"pants_2":0,"watches_2":-1,"lipstick_2":0,"tshirt_2":0,"bracelets_2":0,"moles_2":0,"hair_color_1":26,"shoes_2":0,"arms_2":0,"bracelets_1":-1,"bodyb_2":0,"hair_1":68,"face_md_weight":64,"arms":20,"cheeks_2":0,"chest_3":0,"chest_2":0,"skin_opacity":0.3,"shoes_1":24,"bags_2":0,"lipstick_1":0,"torso_1":1211,"lipstick_4":0,"chain_1":399,"watches_1":-1,"eyebrows_5":9,"decals_1":291,"skin_md_weight":50,"face_1":0,"pants_1":33,"helmet_2":0,"blemishes_1":0,"complexion_1":0,"blush_3":0,"makeup_4":0,"nose_1":0,"beard_1":11,"chin_1":0,"hair_2":0,"bodyb_3":-1,"torso_2":3,"sun_1":0,"bproof_2":7,"makeup_1":0,"dad":0,"hair_color_2":0,"beard_3":0,"chin_2":0,"blush_2":0,"makeup_3":0,"cheeks_1":0,"eye_squint":4,"eyebrows_6":7,"skin_dad":0,"sex":0,"jaw_1":0,"chin_4":0}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Ford V"},{"status":true,"label":"Urus"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"Sheriff"}]', '[]', '[{"name":"weapon_carbinerifle","status":true},{"name":"weapon_pistol","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"phone","status":true},{"name":"radio","status":true},{"name":"pistol_ammo","status":true},{"name":"weapon_stungun","status":true}]'),
	(141, 'sheriff', 5, 'posenior', 'Senior Deputy', 3000, '{"blemishes_2":0,"face_1":0,"shoes_2":0,"eye_color":0,"lipstick_3":0,"bodyb_2":0,"hair_1":9,"arms_2":0,"eyebrows_3":0,"bags_2":0,"age_2":10,"glasses_2":5,"face_3":5,"bracelets_2":0,"cheeks_3":0,"blush_3":0,"blush_2":0,"lipstick_2":0,"lipstick_4":0,"eyebrows_1":33,"nose_2":0,"nose_6":0,"chin_3":0,"tshirt_1":15,"tshirt_2":0,"chest_1":0,"cheeks_1":0,"mask_1":345,"jaw_2":0,"chest_3":0,"neck_thickness":0,"chest_2":10,"beard_4":0,"ears_2":-1,"eyebrows_4":0,"jaw_1":0,"bodyb_3":-1,"bproof_1":182,"beard_2":"10","hair_color_1":28,"skin_md_weight":50,"skin_opacity":0.3,"hair_color_2":0,"nose_3":0,"complexion_1":0,"decals_1":292,"nose_5":0,"skin_mom":21,"nose_1":0,"torso_2":7,"helmet_1":254,"blush_1":0,"sun_2":0,"watches_2":-1,"chin_1":0,"bags_1":171,"pants_1":180,"eyebrows_6":0,"makeup_3":0,"skin":12,"chin_4":0,"chain_2":0,"moles_1":0,"shoes_1":81,"chain_1":399,"moles_2":0,"beard_1":21,"makeup_4":0,"lipstick_1":0,"watches_1":-1,"makeup_1":0,"eye_squint":0,"lip_thickness":0,"skin_color":0,"face_2":21,"arms":22,"glasses_1":5,"beard_3":28,"torso_1":1250,"helmet_2":3,"decals_2":3,"sun_1":0,"hair_2":0,"age_1":2,"skin_dad":0,"bodyb_1":-1,"ears_1":-1,"pants_2":0,"bodyb_4":0,"mask_2":9,"nose_4":0,"eyebrows_5":0,"bproof_2":7,"bracelets_1":-1,"cheeks_2":0,"chin_2":0,"eyebrows_2":10,"sex":0,"face_md_weight":50,"dad":0,"makeup_2":0,"complexion_2":0,"blemishes_1":0,"mom":21}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Urus"},{"status":true,"label":"Ford V"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"Sheriff"},{"status":true,"label":"Sheriff 2"}]', '[]', '[{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true},{"name":"weapon_combatpistol","status":true},{"name":"pistol_ammo","status":true},{"name":"weapon_assaultrifle","status":true}]'),
	(142, 'sheriff', 6, 'sergeant', 'Corporal', 3200, '{"chin_2":0,"eye_squint":0,"nose_3":0,"eyebrows_5":0,"arms":19,"skin_dad":0,"arms_2":0,"beard_3":0,"watches_1":-1,"chest_2":0,"lip_thickness":0,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":6,"helmet_2":0,"beard_2":10,"pants_1":24,"cheeks_1":0,"nose_1":0,"sun_1":0,"neck_thickness":0,"face_2":21,"dad":0,"complexion_1":0,"skin_opacity":0.3,"eyebrows_3":0,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"bodyb_1":-1,"mom":33,"chain_1":399,"hair_1":238,"chest_1":0,"age_2":0,"torso_1":1213,"hair_color_1":28,"hair_color_2":28,"glasses_1":-1,"lipstick_1":0,"decals_1":0,"makeup_1":0,"chin_3":0,"eyebrows_4":0,"lipstick_3":0,"face_md_weight":48,"makeup_3":0,"shoes_1":51,"bodyb_2":0,"ears_2":-1,"bracelets_1":-1,"bags_1":177,"skin_color":0,"helmet_1":-1,"bracelets_2":0,"blush_1":0,"blemishes_2":0,"beard_4":0,"sun_2":0,"cheeks_3":0,"beard_1":1,"face_3":5,"nose_2":0,"chin_1":0,"nose_4":0,"age_1":0,"nose_5":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"eye_color":0,"chain_2":0,"blush_2":0,"lipstick_4":0,"bproof_1":183,"complexion_2":0,"makeup_2":0,"nose_6":0,"makeup_4":0,"watches_2":-1,"pants_2":0,"torso_2":5,"mask_2":0,"bags_2":0,"tshirt_1":15,"moles_2":0,"hair_2":0,"face_1":0,"eyebrows_2":0,"glasses_2":-1,"jaw_1":0,"decals_2":0,"chest_3":0,"ears_1":-1,"lipstick_2":0,"jaw_2":0,"mask_1":0,"moles_1":0,"shoes_2":0,"eyebrows_6":0,"skin_mom":21}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Urus"},{"status":true,"label":"Ford V"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"POLROS"},{"status":true,"label":"riot2"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"Sheriff"}]', '[]', '[{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true},{"name":"weapon_assaultrifle","status":true},{"name":"radio","status":true},{"name":"phone","status":true}]'),
	(143, 'sheriff', 7, 'sergeant2', 'Sergeant', 3400, '{"chin_2":0,"eye_squint":0,"nose_3":0,"eyebrows_5":0,"arms":19,"skin_dad":0,"arms_2":0,"beard_3":0,"watches_1":-1,"chest_2":0,"lip_thickness":0,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":4,"helmet_2":0,"beard_2":10,"pants_1":25,"cheeks_1":0,"nose_1":0,"sun_1":0,"neck_thickness":0,"face_2":21,"dad":0,"complexion_1":0,"skin_opacity":0.3,"eyebrows_3":0,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"bodyb_1":-1,"mom":33,"chain_1":399,"hair_1":238,"chest_1":0,"age_2":0,"torso_1":1213,"hair_color_1":28,"hair_color_2":28,"glasses_1":-1,"lipstick_1":0,"decals_1":0,"makeup_1":0,"chin_3":0,"eyebrows_4":0,"lipstick_3":0,"face_md_weight":48,"makeup_3":0,"shoes_1":51,"bodyb_2":0,"ears_2":0,"bracelets_1":-1,"bags_1":173,"skin_color":0,"helmet_1":-1,"bracelets_2":0,"blush_1":0,"blemishes_2":0,"beard_4":0,"sun_2":0,"cheeks_3":0,"beard_1":1,"face_3":5,"nose_2":0,"chin_1":0,"nose_4":0,"age_1":0,"nose_5":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"eye_color":0,"chain_2":0,"blush_2":0,"lipstick_4":0,"bproof_1":184,"complexion_2":0,"makeup_2":0,"nose_6":0,"makeup_4":0,"watches_2":-1,"pants_2":0,"torso_2":5,"mask_2":2,"bags_2":0,"tshirt_1":57,"moles_2":0,"hair_2":0,"face_1":0,"eyebrows_2":0,"glasses_2":-1,"jaw_1":0,"decals_2":0,"chest_3":0,"ears_1":-1,"lipstick_2":0,"jaw_2":0,"mask_1":0,"moles_1":0,"shoes_2":0,"eyebrows_6":0,"skin_mom":21}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Urus"},{"status":true,"label":"Ford V"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"Sheriff"},{"status":true,"label":"POLROS"},{"status":true,"label":"riot2"}]', '[]', '[{"name":"weapon_carbinerifle","status":true},{"name":"rifle_ammo","status":true},{"name":"pistol_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true}]'),
	(144, 'sheriff', 8, 'lieutenant', 'Sergeant II', 3600, '{"blemishes_2":0,"pants_1":25,"complexion_1":0,"blush_2":0,"face_3":5,"skin_opacity":0.3,"helmet_2":-1,"chin_2":0,"eyebrows_6":0,"hair_1":21,"lip_thickness":0,"skin":12,"lipstick_4":0,"torso_1":1221,"bracelets_2":0,"cheeks_1":0,"makeup_2":0,"bproof_1":0,"mask_2":0,"ears_2":-1,"age_1":2,"mom":21,"beard_3":28,"chest_1":0,"tshirt_1":10,"makeup_1":0,"neck_thickness":0,"blush_1":0,"bodyb_2":0,"blush_3":0,"bags_1":0,"shoes_2":0,"chin_1":0,"chain_2":0,"eyebrows_2":0,"skin_mom":21,"helmet_1":-1,"chain_1":0,"face_md_weight":50,"chest_2":0,"hair_2":0,"decals_2":0,"makeup_3":0,"nose_4":0,"sex":0,"jaw_2":0,"blemishes_1":0,"nose_2":0,"lipstick_1":0,"moles_2":0,"bodyb_3":-1,"arms":22,"lipstick_2":0,"bodyb_4":0,"complexion_2":0,"bags_2":0,"face_1":0,"chin_4":0,"decals_1":0,"beard_1":10,"beard_4":0,"dad":0,"hair_color_1":28,"eyebrows_3":0,"lipstick_3":0,"cheeks_2":0,"shoes_1":20,"eyebrows_1":0,"nose_3":0,"nose_5":0,"arms_2":0,"eyebrows_4":0,"nose_1":0,"watches_1":-1,"glasses_2":0,"jaw_1":0,"eye_squint":0,"skin_md_weight":50,"tshirt_2":2,"chin_3":0,"mask_1":0,"chest_3":0,"watches_2":-1,"cheeks_3":0,"moles_1":0,"sun_2":0,"bodyb_1":-1,"glasses_1":0,"eye_color":0,"age_2":10,"makeup_4":0,"bracelets_1":5,"beard_2":10,"nose_6":0,"skin_dad":0,"torso_2":9,"hair_color_2":28,"pants_2":0,"skin_color":0,"ears_1":-1,"sun_1":0,"face_2":21,"bproof_2":0,"eyebrows_5":0}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Ford V"},{"status":true,"label":"Urus"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"Sheriff"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"POLROS"},{"status":true,"label":"sunsetfbi"}]', '[]', '[{"name":"weapon_stungun","status":true},{"name":"weapon_carbinerifle","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"weapon_combatpistol","status":true},{"name":"weapon_assaultrifle","status":true}]'),
	(145, 'sheriff', 9, 'captain', 'Lieutenant', 3800, '{"chin_2":0,"eye_squint":0,"nose_3":0,"eyebrows_5":0,"arms":20,"skin_dad":0,"arms_2":0,"beard_3":0,"watches_1":-1,"chest_2":0,"lip_thickness":0,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":0,"helmet_2":0,"beard_2":10,"pants_1":539,"cheeks_1":0,"nose_1":0,"sun_1":0,"neck_thickness":0,"face_2":21,"dad":0,"complexion_1":0,"skin_opacity":0.3,"eyebrows_3":0,"tshirt_2":3,"bodyb_4":0,"chin_4":0,"bodyb_1":-1,"mom":33,"chain_1":0,"hair_1":238,"chest_1":0,"age_2":0,"torso_1":1221,"hair_color_1":28,"hair_color_2":28,"glasses_1":5,"lipstick_1":0,"decals_1":0,"makeup_1":0,"chin_3":0,"eyebrows_4":0,"lipstick_3":0,"face_md_weight":48,"makeup_3":0,"shoes_1":109,"bodyb_2":0,"ears_2":-1,"bracelets_1":-1,"bags_1":0,"skin_color":0,"helmet_1":-1,"bracelets_2":0,"blush_1":0,"blemishes_2":0,"beard_4":0,"sun_2":0,"cheeks_3":0,"beard_1":1,"face_3":5,"nose_2":0,"chin_1":0,"nose_4":0,"age_1":0,"nose_5":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"eye_color":0,"chain_2":0,"blush_2":0,"lipstick_4":0,"bproof_1":0,"complexion_2":0,"makeup_2":0,"nose_6":0,"makeup_4":0,"watches_2":-1,"pants_2":4,"torso_2":9,"mask_2":2,"bags_2":0,"tshirt_1":72,"moles_2":0,"hair_2":0,"face_1":0,"eyebrows_2":0,"glasses_2":2,"jaw_1":0,"decals_2":0,"chest_3":0,"ears_1":-1,"lipstick_2":0,"jaw_2":0,"mask_1":0,"moles_1":0,"shoes_2":4,"eyebrows_6":0,"skin_mom":21}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Ford V"},{"status":true,"label":"Urus"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"riot2"},{"status":true,"label":"POLROS"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"Sheriff"}]', '[]', '[{"name":"weapon_carbinerifle","status":true},{"name":"pistol_ammo","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true},{"name":"radio","status":true},{"name":"weapon_snspistol","status":true},{"name":"weapon_combatpistol","status":true},{"name":"phone","status":true},{"name":"weapon_assaultrifle","status":true}]'),
	(146, 'sheriff', 10, 'boss', 'Captain', 4100, '{"chin_2":0,"eye_squint":0,"nose_3":0,"jaw_2":0,"arms":26,"ears_2":-1,"arms_2":0,"pants_2":0,"cheeks_3":0,"chest_2":10,"lip_thickness":0,"eyebrows_1":33,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":6,"helmet_2":-1,"beard_2":"10","glasses_2":0,"cheeks_1":0,"nose_1":0,"sun_1":0,"age_1":2,"face_2":21,"dad":0,"complexion_1":0,"eyebrows_3":0,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"complexion_2":0,"mom":21,"eye_color":0,"chest_1":0,"age_2":10,"torso_1":319,"bracelets_1":-1,"nose_5":0,"decals_1":0,"bproof_1":183,"makeup_3":0,"eyebrows_4":0,"nose_6":0,"face_md_weight":50,"bodyb_1":-1,"shoes_1":25,"lipstick_3":0,"chain_2":0,"jaw_1":0,"glasses_1":5,"pants_1":33,"helmet_1":-1,"bracelets_2":0,"chin_3":0,"chain_1":376,"beard_4":0,"eyebrows_2":10,"hair_color_1":28,"beard_1":21,"eyebrows_5":0,"nose_2":0,"chin_1":0,"face_3":5,"sun_2":0,"ears_1":-1,"bodyb_3":-1,"blemishes_1":0,"sex":0,"makeup_2":0,"chest_3":0,"makeup_1":0,"lipstick_4":0,"moles_2":0,"blemishes_2":0,"beard_3":28,"face_1":0,"makeup_4":0,"watches_2":-1,"eyebrows_6":0,"torso_2":8,"bags_1":0,"bags_2":0,"tshirt_1":318,"hair_1":9,"hair_2":0,"bodyb_2":0,"nose_4":0,"mask_2":0,"hair_color_2":0,"decals_2":0,"lipstick_1":0,"blush_2":0,"lipstick_2":0,"watches_1":-1,"mask_1":266,"moles_1":0,"shoes_2":0,"neck_thickness":0,"blush_1":0}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Urus"},{"status":true,"label":"Ford V"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"vvpi"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"riot2"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"Sheriff"},{"status":true,"label":"POLROS"}]', '[]', '[{"name":"weapon_carbinerifle","status":true},{"name":"pistol_ammo","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true},{"name":"radio","status":true},{"name":"weapon_combatpistol","status":true},{"name":"weapon_assaultrifle","status":true}]'),
	(147, 'sheriff', 11, 'boss', 'Major', 4300, '{"chin_2":0,"eye_squint":0,"nose_3":0,"eyebrows_5":0,"arms":30,"skin_dad":0,"arms_2":0,"beard_3":0,"watches_1":-1,"chest_2":0,"lip_thickness":0,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":1,"helmet_2":0,"beard_2":10,"pants_1":540,"cheeks_1":0,"nose_1":0,"sun_1":0,"neck_thickness":0,"face_2":21,"dad":0,"complexion_1":0,"skin_opacity":0.3,"eyebrows_3":0,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"bodyb_1":-1,"mom":33,"chain_1":399,"hair_1":245,"chest_1":0,"age_2":0,"torso_1":1220,"hair_color_1":28,"hair_color_2":28,"glasses_1":-1,"lipstick_1":0,"decals_1":0,"makeup_1":0,"chin_3":0,"eyebrows_4":0,"lipstick_3":0,"face_md_weight":48,"makeup_3":0,"shoes_1":10,"bodyb_2":0,"ears_2":-1,"bracelets_1":-1,"bags_1":0,"skin_color":0,"helmet_1":256,"bracelets_2":0,"blush_1":0,"blemishes_2":0,"beard_4":0,"sun_2":0,"cheeks_3":0,"beard_1":1,"face_3":5,"nose_2":0,"chin_1":0,"nose_4":0,"age_1":0,"nose_5":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"eye_color":0,"chain_2":0,"blush_2":0,"lipstick_4":0,"bproof_1":167,"complexion_2":0,"makeup_2":0,"nose_6":0,"makeup_4":0,"watches_2":-1,"pants_2":1,"torso_2":0,"mask_2":0,"bags_2":0,"tshirt_1":334,"moles_2":0,"hair_2":0,"face_1":0,"eyebrows_2":0,"glasses_2":-1,"jaw_1":0,"decals_2":0,"chest_3":0,"ears_1":-1,"lipstick_2":0,"jaw_2":0,"mask_1":0,"moles_1":0,"shoes_2":0,"eyebrows_6":0,"skin_mom":21}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Urus"},{"status":true,"label":"Ford V"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"Sheriff"},{"status":true,"label":"vvpi"},{"status":true,"label":"riot2"},{"status":true,"label":"POLROS"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"FChal"}]', '[]', '[{"name":"weapon_carbinerifle","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"weapon_combatpistol","status":true},{"name":"weapon_assaultrifle","status":true},{"name":"pistol_ammo","status":true},{"name":"weapon_snspistol","status":true},{"name":"radio","status":true},{"name":"weapon_pistol","status":true},{"name":"suppressor_attachment","status":true}]'),
	(148, 'sheriff', 12, 'boss', 'Assistant Chief', 4500, '{"eyebrows_4":1,"ears_2":0,"jaw_2":0,"glasses_2":3,"complexion_2":0,"tshirt_1":15,"nose_4":0,"chain_2":0,"lipstick_3":0,"decals_2":0,"helmet_1":256,"blemishes_2":0,"bodyb_1":-1,"nose_6":0,"chin_3":0,"age_2":0,"face_3":5,"eyebrows_2":10,"bodyb_4":0,"eyebrows_1":23,"blush_1":0,"moles_1":0,"ears_1":-1,"mask_1":0,"beard_2":10,"mom":5,"glasses_1":5,"sun_2":0,"chest_1":0,"bags_1":179,"eye_color":5,"nose_5":0,"beard_4":0,"makeup_2":0,"bproof_1":161,"skin_color":0,"face_2":21,"cheeks_3":0,"mask_2":0,"eyebrows_3":1,"lip_thickness":0,"skin_mom":21,"neck_thickness":0,"nose_2":0,"age_1":0,"skin":12,"nose_3":0,"pants_2":0,"watches_2":-1,"lipstick_2":0,"tshirt_2":0,"bracelets_2":0,"moles_2":0,"hair_color_1":26,"shoes_2":0,"arms_2":0,"bracelets_1":-1,"bodyb_2":0,"hair_1":68,"face_md_weight":64,"arms":20,"cheeks_2":0,"chest_3":0,"chest_2":0,"skin_opacity":0.3,"shoes_1":10,"bags_2":0,"lipstick_1":0,"torso_1":1250,"lipstick_4":0,"chain_1":399,"watches_1":-1,"eyebrows_5":9,"decals_1":296,"skin_md_weight":50,"face_1":0,"pants_1":24,"helmet_2":1,"blemishes_1":0,"complexion_1":0,"blush_3":0,"makeup_4":0,"nose_1":0,"beard_1":11,"chin_1":0,"hair_2":0,"bodyb_3":-1,"torso_2":9,"sun_1":0,"bproof_2":0,"makeup_1":0,"dad":0,"hair_color_2":0,"beard_3":0,"chin_2":0,"blush_2":0,"makeup_3":0,"cheeks_1":0,"eye_squint":4,"eyebrows_6":7,"skin_dad":0,"sex":0,"jaw_1":0,"chin_4":0}', '{"bags_2":0,"lipstick_1":0,"makeup_4":0,"skin_color":0,"pants_1":33,"neck_thickness":10,"complexion_2":0,"bproof_2":0,"beard_2":8,"skin_opacity":0.3,"arms":20,"age_1":0,"sex":0,"torso_1":1250,"mask_2":9,"lipstick_4":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":-10,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"ears_2":0,"moles_1":0,"lipstick_3":0,"eye_squint":0,"nose_5":0,"eyebrows_1":0,"jaw_2":-1,"nose_3":0,"bags_1":0,"eye_color":12,"chin_2":0,"age_2":0,"helmet_2":0,"glasses_2":3,"skin_mom":21,"bproof_1":161,"blush_1":0,"lip_thickness":1,"tshirt_2":0,"skin_dad":0,"dad":0,"bodyb_4":0,"face_md_weight":73,"chest_2":0,"eyebrows_2":0,"mom":21,"helmet_1":118,"eyebrows_5":0,"face_2":21,"beard_3":0,"watches_1":-1,"shoes_1":24,"makeup_3":0,"tshirt_1":15,"chain_2":0,"watches_2":-1,"eyebrows_3":0,"skin":12,"beard_4":0,"nose_4":1,"chain_1":399,"lipstick_2":0,"bracelets_2":0,"blemishes_2":0,"bodyb_1":-1,"decals_1":296,"skin_md_weight":50,"moles_2":0,"cheeks_2":-1,"sun_1":0,"chin_1":0,"blemishes_1":0,"cheeks_3":1,"eyebrows_6":0,"complexion_1":0,"makeup_2":0,"pants_2":2,"nose_6":0,"hair_color_2":1,"chin_3":0,"nose_2":1,"torso_2":9,"sun_2":0,"beard_1":11,"arms_2":0,"hair_color_1":0,"glasses_1":5,"hair_1":299,"mask_1":169,"chin_4":0,"nose_1":-6,"bodyb_2":0,"face_3":5,"face_1":0,"bracelets_1":-1,"ears_1":-1,"decals_2":0,"chest_1":0,"jaw_1":2}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"divisionManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"clothingManagement"}]', '[{"label":"fchal","status":true},{"label":"Urus","status":true},{"label":"Ford V","status":true},{"label":"PDBUFF","status":true},{"label":"POLROS","status":true},{"label":"POLDUBS","status":true},{"label":"FChal","status":true},{"label":"Sheriff","status":true},{"label":"Sheriff 2","status":true},{"label":"vvpi","status":true},{"label":"sunsetfbi","status":true},{"label":"riot2","status":true}]', '[{"status":true,"label":"Buzzard"}]', '[{"name":"rifle_ammo","status":true},{"name":"weapon_carbinerifle","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"radio"},{"status":true,"name":"lighter"},{"status":true,"name":"weapon_assaultrifle"},{"status":true,"name":"mg_ammo"},{"status":true,"name":"weapon_pistol"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"suppressor_attachment"}]'),
	(149, 'sheriff', 13, 'boss', 'Deputy Chief', 4800, '{"skin_mom":21,"bracelets_1":-1,"tshirt_2":0,"lipstick_4":0,"chin_4":0,"eyebrows_4":0,"hair_color_1":28,"sun_2":0,"lip_thickness":0,"decals_2":0,"bodyb_3":-1,"eyebrows_6":0,"beard_4":0,"ears_1":0,"lipstick_3":0,"chain_1":0,"face_1":0,"face_3":5,"mask_1":345,"helmet_2":0,"bproof_2":4,"cheeks_3":0,"chest_1":0,"watches_1":-1,"blush_3":0,"watches_2":-1,"lipstick_1":0,"blush_1":0,"eye_color":0,"pants_2":4,"bproof_1":164,"skin_md_weight":50,"hair_2":0,"blemishes_1":0,"moles_2":0,"beard_1":10,"eyebrows_2":0,"eyebrows_5":0,"bodyb_1":-1,"lipstick_2":0,"makeup_3":0,"age_2":10,"torso_2":17,"face_2":21,"makeup_4":0,"skin":12,"chin_2":0,"age_1":2,"glasses_2":5,"shoes_2":0,"mask_2":9,"torso_1":1217,"eyebrows_1":0,"glasses_1":5,"chin_1":0,"arms":34,"bodyb_4":0,"sun_1":0,"bracelets_2":0,"bags_1":0,"pants_1":130,"chest_2":0,"neck_thickness":0,"cheeks_1":0,"bags_2":0,"face_md_weight":50,"nose_2":0,"arms_2":0,"mom":21,"sex":0,"complexion_2":0,"beard_2":10,"complexion_1":0,"eyebrows_3":0,"hair_1":21,"helmet_1":-1,"chin_3":0,"eye_squint":0,"skin_opacity":0.3,"blush_2":0,"makeup_2":0,"chest_3":0,"jaw_1":0,"shoes_1":35,"nose_3":0,"bodyb_2":0,"nose_1":0,"ears_2":0,"decals_1":0,"chain_2":0,"hair_color_2":28,"blemishes_2":0,"nose_5":0,"makeup_1":0,"tshirt_1":318,"dad":0,"nose_4":0,"beard_3":28,"skin_color":0,"moles_1":0,"cheeks_2":0,"skin_dad":0,"jaw_2":0,"nose_6":0}', '{"bags_2":0,"lipstick_1":0,"moles_2":0,"skin":12,"chin_2":0,"neck_thickness":0,"age_2":10,"bproof_2":1,"beard_2":10,"skin_opacity":0.3,"arms":33,"age_1":2,"sex":0,"torso_1":1235,"mask_2":3,"chest_2":0,"blush_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"chin_3":0,"moles_1":0,"hair_color_2":28,"eye_squint":0,"nose_5":0,"makeup_2":0,"bags_1":0,"face_1":0,"pants_1":130,"face_md_weight":50,"sun_2":0,"mom":21,"eye_color":0,"glasses_2":5,"face_2":21,"complexion_1":0,"blush_1":0,"decals_2":0,"tshirt_2":0,"mask_1":230,"dad":0,"bodyb_4":0,"skin_dad":0,"jaw_2":0,"eyebrows_2":0,"skin_mom":21,"helmet_1":118,"eyebrows_5":0,"eyebrows_3":0,"beard_3":28,"decals_1":0,"shoes_1":35,"makeup_3":0,"jaw_1":0,"face_3":5,"watches_2":-1,"lip_thickness":0,"eyebrows_1":0,"beard_4":0,"nose_4":0,"chain_1":0,"lipstick_2":0,"pants_2":4,"lipstick_3":0,"bodyb_1":-1,"watches_1":-1,"skin_md_weight":50,"skin_color":0,"cheeks_2":0,"sun_1":0,"chin_1":0,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":0,"bproof_1":168,"helmet_2":0,"bracelets_2":0,"nose_6":0,"blemishes_2":0,"bracelets_1":-1,"complexion_2":0,"torso_2":11,"nose_3":0,"beard_1":10,"arms_2":0,"hair_color_1":28,"glasses_1":5,"hair_1":21,"chain_2":0,"chin_4":0,"nose_1":0,"bodyb_2":0,"ears_2":0,"tshirt_1":318,"lipstick_4":0,"ears_1":0,"nose_2":0,"chest_1":0,"makeup_4":0}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Urus"},{"status":true,"label":"Ford V"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"riot2"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"Sheriff"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"vvpi"},{"status":true,"label":"POLROS"},{"status":true,"label":"FChal"}]', '[{"status":true,"label":"Buzzard"}]', '[{"name":"weapon_carbinerifle","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"phone","status":true},{"name":"weapon_snspistol","status":true},{"name":"weapon_combatpistol","status":true},{"name":"mixberry","status":true},{"name":"weapon_smg","status":true},{"name":"weapon_assaultrifle","status":true},{"name":"weapon_specialcarbine","status":true},{"name":"suppressor_attachment","status":true},{"name":"lighter","status":true},{"name":"lockpick","status":true},{"name":"drum_attachment","status":true},{"name":"smg_ammo","status":true},{"name":"weapon_pistol","status":true},{"name":"smallscope_attachment","status":true},{"name":"pistol_ammo","status":true},{"name":"handcuff","status":true},{"name":"weapon_stungun","status":true},{"name":"radio","status":true}]'),
	(150, 'sheriff', 16, 'boss', 'Chief of Sheriff', 5000, '{"chin_2":0,"cheeks_3":0,"beard_3":28,"shoes_1":35,"lipstick_3":0,"sex":0,"nose_4":0,"sun_1":0,"neck_thickness":0,"blush_2":0,"glasses_2":0,"eyebrows_3":0,"blemishes_1":0,"arms_2":0,"bags_1":0,"torso_1":1217,"face_3":5,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":-1,"hair_color_2":0,"bproof_2":5,"arms":236,"bags_2":0,"chain_1":380,"dad":0,"chin_4":0,"decals_1":0,"decals_2":0,"chain_2":3,"blemishes_2":0,"age_1":2,"beard_4":0,"makeup_1":0,"bracelets_2":0,"moles_2":0,"chest_1":0,"chest_2":10,"hair_2":0,"chin_3":0,"eyebrows_6":0,"nose_6":0,"cheeks_1":0,"lipstick_4":0,"tshirt_1":338,"beard_2":"10","mom":21,"mask_1":337,"torso_2":14,"bodyb_4":0,"chest_3":0,"nose_1":0,"lipstick_1":0,"ears_2":0,"eye_color":0,"eyebrows_2":10,"eye_squint":0,"skin":12,"shoes_2":0,"pants_2":4,"hair_color_1":28,"sun_2":0,"jaw_2":0,"eyebrows_1":33,"lipstick_2":0,"face_md_weight":50,"helmet_1":-1,"skin_md_weight":50,"bproof_1":188,"tshirt_2":0,"makeup_3":0,"eyebrows_4":0,"blush_1":0,"watches_2":-1,"nose_5":0,"ears_1":-1,"complexion_2":0,"hair_1":9,"pants_1":130,"face_2":21,"complexion_1":0,"helmet_2":0,"beard_1":21,"bodyb_2":0,"nose_3":0,"chin_1":0,"moles_1":0,"jaw_1":0,"mask_2":2,"makeup_2":0,"glasses_1":5,"makeup_4":0,"watches_1":-1,"lip_thickness":0,"eyebrows_5":0,"cheeks_2":0,"bracelets_1":-1,"age_2":10,"blush_3":0}', '{"chin_2":0,"cheeks_3":0,"beard_3":28,"shoes_1":35,"lipstick_3":0,"sex":0,"nose_4":0,"sun_1":0,"neck_thickness":0,"blush_2":0,"glasses_2":0,"eyebrows_3":0,"blemishes_1":0,"arms_2":0,"bags_1":0,"torso_1":151,"face_3":5,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":-1,"hair_color_2":0,"bproof_2":0,"arms":0,"bags_2":0,"chain_1":380,"dad":0,"chin_4":0,"decals_1":0,"decals_2":0,"chain_2":3,"blemishes_2":0,"age_1":2,"beard_4":0,"makeup_1":0,"bracelets_2":0,"moles_2":0,"chest_1":0,"chest_2":10,"hair_2":0,"chin_3":0,"eyebrows_6":0,"nose_6":0,"cheeks_1":0,"lipstick_4":0,"tshirt_1":150,"beard_2":"10","mom":21,"mask_1":337,"torso_2":0,"bodyb_4":0,"chest_3":0,"nose_1":0,"lipstick_1":0,"ears_2":0,"eye_color":0,"eyebrows_2":10,"eye_squint":0,"skin":12,"shoes_2":0,"pants_2":0,"hair_color_1":28,"sun_2":0,"jaw_2":0,"eyebrows_1":33,"lipstick_2":0,"face_md_weight":50,"helmet_1":256,"skin_md_weight":50,"bproof_1":0,"tshirt_2":0,"makeup_3":0,"eyebrows_4":0,"blush_1":0,"watches_2":-1,"nose_5":0,"ears_1":-1,"complexion_2":0,"hair_1":9,"pants_1":130,"face_2":21,"complexion_1":0,"helmet_2":0,"beard_1":21,"bodyb_2":0,"nose_3":0,"chin_1":0,"moles_1":0,"jaw_1":0,"mask_2":2,"makeup_2":0,"glasses_1":5,"makeup_4":0,"watches_1":-1,"lip_thickness":0,"eyebrows_5":0,"cheeks_2":0,"bracelets_1":-1,"age_2":10,"blush_3":0}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"status":true,"label":"fchal"},{"status":true,"label":"Urus"},{"status":true,"label":"Ford V"},{"status":true,"label":"PDBUFF"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"riot2"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"FChal"},{"status":true,"label":"vvpi"},{"status":true,"label":"Sheriff 2"},{"status":true,"label":"Sheriff"},{"label":"POLROS","status":true}]', '[{"status":true,"label":"Buzzard"}]', '[{"name":"weapon_carbinerifle","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"name":"weapon_stungun","status":true},{"name":"suppressor_attachment","status":true},{"name":"weapon_snspistol","status":true},{"name":"lockpick","status":true},{"name":"weapon_smg","status":true},{"name":"weapon_assaultrifle","status":true},{"name":"radio","status":true},{"name":"lighter","status":true},{"name":"weapon_specialcarbine","status":true},{"name":"handcuff","status":true},{"name":"pistol_ammo","status":true},{"name":"phone","status":true},{"name":"blowtorch","status":true},{"name":"weapon_pistol","status":true},{"name":"smg_ammo","status":true},{"name":"marijuana","status":true},{"name":"carkey","status":true},{"name":"drum_attachment","status":true},{"name":"smallscope_attachment","status":true},{"name":"seed_marijuana","status":true},{"name":"heroinpack","status":true}]'),
	(151, 'offsheriff', 1, 'cadet', 'Cadet', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(152, 'offsheriff', 2, 'po1', 'Officer I', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(153, 'offsheriff', 3, 'po1', 'Officer II', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(154, 'offsheriff', 4, 'po3', 'Officer III', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(155, 'offsheriff', 5, 'posenior', 'Senior Officer', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(156, 'offsheriff', 7, 'sergeant2', 'Sergeant II', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(157, 'offsheriff', 8, 'lieutenant', 'Lieutenant', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(158, 'offsheriff', 9, 'captain', 'Captain', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(159, 'offsheriff', 10, 'boss', 'Commander', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(160, 'offsheriff', 11, 'boss', 'Deputy Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(161, 'offsheriff', 12, 'boss', 'Assistant Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(162, 'offsheriff', 13, 'boss', 'Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(163, 'offsheriff', 16, 'boss', 'Chief of Sheriff', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(164, 'oclub', 1, 'persunel', 'waiter', 1000, '{"complexion_2":0,"makeup_1":0,"makeup_3":0,"hair_color_2":3,"cheeks_3":0,"blemishes_1":0,"shoes_1":172,"blush_2":0,"nose_5":-1,"age_2":0,"neck_thickness":10,"mask_1":266,"beard_3":0,"moles_2":0,"cheeks_1":5,"age_1":0,"chest_1":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"nose_3":-7,"helmet_1":-1,"tshirt_1":15,"dad":10,"torso_2":0,"arms":190,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"bags_1":0,"sun_1":0,"bodyb_4":0,"torso_1":1072,"bodyb_2":0,"face_md_weight":41,"nose_6":0,"face_3":5,"moles_1":0,"bracelets_1":12,"decals_2":0,"chin_4":10,"lipstick_2":0,"sex":0,"face_2":21,"skin":12,"blush_3":0,"chin_1":1,"shoes_2":0,"tshirt_2":0,"pants_1":410,"bracelets_2":2,"eyebrows_6":0,"chest_3":0,"mask_2":0,"eyebrows_2":0,"blush_1":0,"eye_color":12,"hair_2":0,"hair_1":125,"jaw_2":10,"watches_2":-1,"lip_thickness":0,"ears_2":-1,"chain_2":0,"beard_2":10,"blemishes_2":4,"mom":21,"eyebrows_4":0,"chain_1":340,"bproof_1":0,"nose_4":0,"nose_2":4,"chin_3":3,"arms_2":0,"bproof_2":0,"lipstick_4":0,"nose_1":3,"eyebrows_3":0,"bodyb_3":-1,"helmet_2":-1,"chin_2":6,"cheeks_2":0,"lipstick_1":0,"jaw_1":10,"eyebrows_5":0,"hair_color_1":0,"skin_md_weight":50,"eyebrows_1":0,"sun_2":0,"bags_2":0,"pants_2":0,"eye_squint":0,"makeup_4":0,"glasses_1":76,"beard_1":11,"bodyb_1":-1,"glasses_2":1,"decals_1":0}', '{}', '{}', '{}', '[{"status":false,"model":"boss"}]', '[{"label":"Slam Van","status":true}]', '[]', '[{"status":true,"name":"water"}]'),
	(165, 'oclub', 2, 'Waiter', 'Bartender', 1500, '{"lipstick_1":0,"watches_1":-1,"age_2":0,"chin_3":3,"bproof_2":0,"decals_1":0,"lipstick_3":0,"face_md_weight":100,"chest_1":0,"eyebrows_4":0,"skin_color":0,"bodyb_2":0,"skin_md_weight":45,"blush_1":0,"neck_thickness":10,"glasses_1":57,"watches_2":-1,"makeup_3":0,"lipstick_2":0,"chin_2":1,"shoes_2":0,"beard_1":11,"beard_4":0,"hair_1":82,"chain_2":0,"helmet_2":-1,"dad":21,"nose_2":0,"chain_1":0,"eyebrows_6":3,"eye_squint":5,"cheeks_1":-10,"bracelets_2":2,"chest_2":0,"arms":14,"makeup_1":0,"torso_1":922,"pants_1":24,"moles_2":0,"tshirt_2":0,"nose_6":0,"chest_3":0,"blush_3":0,"eyebrows_5":5,"skin_opacity":0.3,"bags_1":0,"blush_2":0,"cheeks_2":6,"moles_1":0,"age_1":0,"skin_mom":21,"eyebrows_3":0,"blemishes_1":0,"pants_2":0,"nose_3":3,"jaw_2":6,"bodyb_1":-1,"mom":21,"face_1":0,"complexion_2":0,"glasses_2":0,"tshirt_1":15,"hair_color_2":0,"face_3":5,"bodyb_4":0,"sex":0,"chin_1":4,"ears_2":-1,"lipstick_4":0,"bproof_1":0,"shoes_1":289,"chin_4":0,"skin_dad":0,"beard_2":10,"complexion_1":0,"mask_1":266,"face_2":21,"hair_color_1":3,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"nose_4":4,"decals_2":0,"torso_2":3,"sun_2":0,"bracelets_1":12,"arms_2":0,"bags_2":0,"eyebrows_2":10,"mask_2":0,"nose_1":1,"hair_2":0,"eye_color":3,"nose_5":-1,"cheeks_3":3,"jaw_1":6,"makeup_2":0,"lip_thickness":1,"helmet_1":-1,"makeup_4":0,"beard_3":0,"eyebrows_1":12}', '{}', '{}', '{}', '[]', '[{"label":"Slam Van","status":true}]', '[]', '[{"status":true,"name":"water"},{"status":true,"name":"beer"},{"status":true,"name":"whiskey"},{"status":true,"name":"champagne"},{"status":true,"name":"tg_martini"},{"status":true,"name":"greenicetea"},{"status":true,"name":"fruitjuicemango"},{"status":true,"name":"cb_milkshake"},{"status":true,"name":"coffee_amrcno"},{"status":true,"name":"coffee_cpcno"},{"status":true,"name":"icecream_strawberry"},{"status":true,"name":"coffee_black"},{"status":true,"name":"soda_water"},{"status":true,"name":"orange"},{"status":true,"name":"mango"},{"status":true,"name":"lemon"},{"status":true,"name":"cutted_strawberry"},{"status":true,"name":"cutted_mango"},{"status":true,"name":"cutted_orange"},{"status":true,"name":"strawberry"},{"status":true,"name":"cutted_lemon"},{"status":true,"name":"chocolate"},{"status":true,"name":"milk"},{"status":true,"name":"seed_orange"},{"status":true,"name":"cheesecake"},{"status":true,"name":"seed_potato"},{"status":true,"name":"cutted_potato"},{"status":true,"name":"cream"},{"status":true,"name":"cheese"},{"status":true,"name":"cherrytarte"},{"status":true,"name":"egg"},{"status":true,"name":"seed_lemon"},{"status":true,"name":"potato"},{"status":true,"name":"flour"},{"status":true,"name":"fries"},{"status":true,"name":"cakeicecream"},{"status":true,"name":"seed_strawberry"}]'),
	(166, 'oclub', 3, 'bartender', 'Ashpaz', 2000, '{"lipstick_1":0,"watches_1":-1,"age_2":0,"chin_3":3,"bproof_2":0,"decals_1":0,"lipstick_3":0,"face_md_weight":100,"chest_1":0,"eyebrows_4":0,"skin_color":0,"bodyb_2":0,"skin_md_weight":45,"blush_1":0,"neck_thickness":10,"glasses_1":0,"watches_2":-1,"makeup_3":0,"lipstick_2":0,"chin_2":1,"shoes_2":0,"beard_1":11,"beard_4":0,"hair_1":82,"chain_2":1,"helmet_2":1,"dad":21,"nose_2":0,"chain_1":162,"eyebrows_6":3,"eye_squint":5,"cheeks_1":-10,"bracelets_2":2,"chest_2":0,"arms":194,"makeup_1":0,"torso_1":1072,"pants_1":438,"moles_2":0,"tshirt_2":0,"nose_6":0,"chest_3":0,"blush_3":0,"eyebrows_5":5,"skin_opacity":0.3,"bags_1":0,"blush_2":0,"cheeks_2":6,"moles_1":0,"age_1":0,"skin_mom":21,"eyebrows_3":0,"blemishes_1":0,"pants_2":1,"nose_3":3,"jaw_2":6,"bodyb_1":-1,"mom":21,"face_1":0,"complexion_2":0,"glasses_2":0,"tshirt_1":15,"hair_color_2":0,"face_3":5,"bodyb_4":0,"sex":0,"chin_1":4,"ears_2":-1,"lipstick_4":0,"bproof_1":0,"shoes_1":284,"chin_4":0,"skin_dad":0,"beard_2":10,"complexion_1":0,"mask_1":266,"face_2":21,"hair_color_1":3,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"nose_4":4,"decals_2":0,"torso_2":0,"sun_2":0,"bracelets_1":12,"arms_2":0,"bags_2":0,"eyebrows_2":10,"mask_2":0,"nose_1":1,"hair_2":0,"eye_color":3,"nose_5":-1,"cheeks_3":3,"jaw_1":6,"makeup_2":0,"lip_thickness":1,"helmet_1":14,"makeup_4":0,"beard_3":0,"eyebrows_1":12}', '{}', '{"mask_2":2,"bags_1":0,"eyebrows_1":29,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":4,"helmet_2":-1,"chest_2":0,"age_1":0,"watches_2":0,"eyebrows_3":0,"tshirt_2":0,"chin_4":-10,"eyebrows_5":-1,"lipstick_4":0,"watches_1":0,"eyebrows_2":10,"face_1":0,"nose_5":-3,"eye_color":10,"face_3":6,"glasses_1":5,"face_2":21,"cheeks_2":-2,"glasses_2":0,"chin_1":-1,"jaw_2":-7,"moles_1":0,"hair_color_1":29,"shoes_2":0,"arms":57,"lip_thickness":-10,"hair_1":485,"eyebrows_4":0,"mask_1":0,"lipstick_1":2,"blemishes_1":0,"bracelets_2":0,"beard_3":0,"nose_2":0,"complexion_1":5,"pants_1":240,"chin_3":-7,"makeup_3":0,"chain_1":0,"torso_2":3,"sex":1,"chain_2":0,"bodyb_3":-1,"bodyb_2":0,"makeup_4":29,"skin_color":45,"bodyb_4":0,"makeup_1":7,"jaw_1":-10,"eye_squint":-1,"makeup_2":"10","skin":12,"beard_2":0,"bproof_1":0,"mom":29,"dad":21,"skin_opacity":0.2,"skin_dad":0,"lipstick_3":19,"nose_6":0,"face_md_weight":89,"bags_2":0,"decals_1":285,"ears_2":0,"neck_thickness":-10,"chin_2":1,"lipstick_2":"3","sun_1":0,"chest_1":0,"sun_2":0,"hair_2":0,"nose_4":6,"blemishes_2":0,"complexion_2":5,"cheeks_1":2,"shoes_1":406,"arms_2":0,"tshirt_1":761,"bracelets_1":-1,"bodyb_1":-1,"nose_1":-10,"hair_color_2":29,"blush_2":4,"skin_mom":21,"blush_3":6,"bproof_2":0,"nose_3":10,"eyebrows_6":-2,"decals_2":3,"cheeks_3":-5,"moles_2":0,"torso_1":1485,"beard_4":0,"chest_3":0,"helmet_1":-1,"blush_color":20,"beard_1":0,"pants_2":0}', '{}', '[]', '[{"label":"Slam Van","status":true},{"label":"Speeder","status":true}]', '[]', '[{"status":true,"name":"water"},{"status":true,"name":"beer"},{"status":true,"name":"whiskey"},{"status":true,"name":"fries"},{"status":true,"name":"chocolate"},{"status":true,"name":"champagne"},{"status":true,"name":"flour"},{"status":true,"name":"tg_martini"},{"status":true,"name":"cutted_mango"},{"status":true,"name":"greenicetea"},{"status":true,"name":"cutted_lemon"},{"status":true,"name":"fruitjuicemango"},{"status":true,"name":"cutted_orange"},{"status":true,"name":"cherrytarte"},{"status":true,"name":"cheesecake"},{"status":true,"name":"cheese"},{"status":true,"name":"egg"},{"status":true,"name":"cutted_strawberry"},{"status":true,"name":"cream"},{"status":true,"name":"soda_water"},{"status":true,"name":"coffee_amrcno"},{"status":true,"name":"coffee_cpcno"},{"status":true,"name":"cakeicecream"},{"status":true,"name":"icecream_strawberry"},{"status":true,"name":"coffee_black"},{"status":true,"name":"cutted_potato"},{"status":true,"name":"mango"},{"status":true,"name":"potato"},{"status":true,"name":"orange"},{"status":true,"name":"lemon"},{"status":true,"name":"strawberry"},{"status":true,"name":"seed_strawberry"},{"status":true,"name":"seed_lemon"},{"status":true,"name":"seed_orange"},{"status":true,"name":"seed_potato"},{"status":true,"name":"milk"},{"status":true,"name":"cb_milkshake"}]'),
	(167, 'oclub', 4, 'boss', 'Malek', 5000, '{"arms":178,"hair_2":0,"bags_1":161,"jaw_1":7,"shoes_1":201,"bproof_2":0,"lip_thickness":0,"glasses_2":1,"chin_1":7,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":51,"blush_3":0,"nose_5":-3,"bproof_1":0,"skin":12,"torso_1":928,"mom":45,"lipstick_1":0,"pants_1":341,"face_md_weight":94,"skin_dad":0,"sex":0,"eyebrows_6":0,"chin_2":5,"sun_1":0,"nose_3":2,"skin_mom":21,"face_1":0,"nose_1":2,"makeup_1":0,"beard_3":0,"helmet_1":-1,"blush_2":0,"ears_2":0,"chain_1":190,"bodyb_3":-1,"hair_1":569,"blush_1":0,"nose_2":4,"bodyb_1":-1,"bracelets_1":9,"nose_4":0,"bags_2":0,"complexion_1":0,"decals_2":0,"blemishes_1":0,"skin_md_weight":50,"complexion_2":0,"cheeks_1":-1,"watches_1":0,"skin_color":0,"face_2":21,"eye_color":3,"makeup_3":0,"tshirt_1":15,"shoes_2":0,"cheeks_3":-5,"pants_2":4,"bodyb_4":0,"cheeks_2":5,"bracelets_2":1,"face_3":5,"eye_squint":0,"chest_1":0,"nose_6":-3,"dad":0,"neck_thickness":10,"mask_2":0,"chest_3":0,"arms_2":0,"helmet_2":0,"eyebrows_5":-4,"makeup_2":0,"lipstick_2":0,"chain_2":0,"eyebrows_2":10,"lipstick_3":0,"lipstick_4":0,"hair_color_2":0,"hair_color_1":0,"watches_2":0,"ears_1":36,"moles_1":0,"mask_1":0,"age_1":0,"bodyb_2":0,"torso_2":1,"moles_2":0,"sun_2":0,"jaw_2":3,"blemishes_2":0,"age_2":0,"beard_1":7,"chest_2":0,"decals_1":0,"beard_4":0,"makeup_4":0,"chin_4":-1,"beard_2":10,"skin_opacity":0.3,"eyebrows_1":28,"chin_3":4}', '{}', '{"mask_2":2,"bags_1":0,"eyebrows_1":29,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":4,"helmet_2":-1,"chest_2":0,"age_1":0,"watches_2":0,"eyebrows_3":0,"tshirt_2":4,"chin_4":-10,"eyebrows_5":-1,"lipstick_4":0,"watches_1":0,"eyebrows_2":10,"face_1":0,"nose_5":-3,"eye_color":10,"face_3":6,"glasses_1":59,"face_2":21,"cheeks_2":-2,"glasses_2":0,"chin_1":-1,"jaw_2":-7,"moles_1":0,"hair_color_1":29,"shoes_2":1,"arms":49,"lip_thickness":-10,"hair_1":485,"eyebrows_4":0,"mask_1":0,"lipstick_1":2,"blemishes_1":0,"bracelets_2":0,"beard_3":0,"nose_2":0,"complexion_1":5,"pants_1":240,"chin_3":-7,"makeup_3":0,"chain_1":0,"torso_2":0,"sex":1,"chain_2":0,"bodyb_3":-1,"bodyb_2":0,"makeup_4":29,"skin_color":45,"bodyb_4":0,"makeup_1":7,"jaw_1":-10,"eye_squint":-1,"makeup_2":"10","skin":12,"beard_2":0,"bproof_1":0,"mom":29,"dad":21,"skin_opacity":0.2,"skin_dad":0,"lipstick_3":19,"nose_6":0,"face_md_weight":89,"bags_2":0,"decals_1":285,"ears_2":0,"neck_thickness":-10,"chin_2":1,"lipstick_2":"3","sun_1":0,"chest_1":0,"sun_2":0,"hair_2":0,"nose_4":6,"blemishes_2":0,"complexion_2":5,"cheeks_1":2,"shoes_1":352,"arms_2":0,"tshirt_1":420,"bracelets_1":-1,"bodyb_1":-1,"nose_1":-10,"hair_color_2":29,"blush_2":4,"skin_mom":21,"blush_3":6,"bproof_2":0,"nose_3":10,"eyebrows_6":-2,"decals_2":1,"cheeks_3":-5,"moles_2":0,"torso_1":1411,"beard_4":0,"chest_3":0,"helmet_1":-1,"blush_color":20,"beard_1":0,"pants_2":0}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"divisionManagement","status":true}]', '[{"label":"Speeder","status":true},{"label":"Slam Van","status":true}]', '[]', '[{"status":true,"name":"water"},{"status":true,"name":"cutted_potato"},{"status":true,"name":"gametoken"},{"status":true,"name":"beer"},{"status":true,"name":"whiskey"},{"status":true,"name":"chocolate"},{"status":true,"name":"flour"},{"status":true,"name":"champagne"},{"status":true,"name":"tg_martini"},{"status":true,"name":"cutted_mango"},{"status":true,"name":"greenicetea"},{"status":true,"name":"cutted_lemon"},{"status":true,"name":"fruitjuicemango"},{"status":true,"name":"cutted_orange"},{"status":true,"name":"cherrytarte"},{"status":true,"name":"strawberry"},{"status":true,"name":"mango"},{"status":true,"name":"cheesecake"},{"status":true,"name":"cheese"},{"status":true,"name":"egg"},{"status":true,"name":"cutted_strawberry"},{"status":true,"name":"cream"},{"status":true,"name":"soda_water"},{"status":true,"name":"fries"},{"status":true,"name":"lemon"},{"status":true,"name":"orange"},{"status":true,"name":"coffee_amrcno"},{"status":true,"name":"coffee_cpcno"},{"status":true,"name":"cakeicecream"},{"status":true,"name":"icecream_strawberry"},{"status":true,"name":"potato"},{"status":true,"name":"coffee_black"},{"status":true,"name":"seed_lemon"},{"status":true,"name":"seed_orange"},{"status":true,"name":"seed_strawberry"},{"status":true,"name":"milk"},{"status":true,"name":"cb_milkshake"},{"status":true,"name":"boombox"}]'),
	(168, 'taxi', 1, 'train', 'Trainee Driver', 2400, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"ears_2":-1,"beard_4":0,"blush_2":0,"mask_2":2,"hair_2":0,"torso_1":1234,"beard_2":8,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"bproof_2":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"dad":0,"bags_1":0,"makeup_1":0,"chain_2":7,"helmet_2":1,"eyebrows_2":10,"eye_color":12,"sun_2":0,"nose_2":-5,"moles_1":0,"chain_1":22,"arms":26,"lip_thickness":1,"makeup_4":0,"hair_color_2":0,"bodyb_3":-1,"eyebrows_1":0,"eyebrows_5":3,"pants_2":4,"chest_3":0,"chin_3":1,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"chin_2":-6,"jaw_1":-5,"nose_4":0,"chest_1":0,"glasses_2":0,"lipstick_2":0,"decals_1":0,"sex":0,"bodyb_4":0,"jaw_2":-2,"decals_2":0,"helmet_1":113,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":3,"neck_thickness":-10,"blemishes_2":0,"hair_color_1":0,"makeup_3":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"complexion_2":0,"sun_1":0,"blush_1":0,"nose_1":1,"nose_3":0,"eyebrows_4":0,"ears_1":-1,"face_2":21,"skin":12,"lipstick_1":0,"watches_2":-1,"face_md_weight":50,"cheeks_3":-10}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":112,"tshirt_1":216,"dad":0,"torso_2":0,"arms":21,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":27,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":4,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":62,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"clothingManagement","status":false},{"model":"vehiclesManagement","status":false},{"model":"inventoryManagement","status":false}]', '[{"status":true,"label":"Taxi"},{"status":true,"label":"Karin"}]', '[]', '[{"name":"chargingcable","status":true},{"name":"matcha","status":true},{"name":"pastille","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(169, 'taxi', 2, 'rdriv', 'Rookie Driver', 2400, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"ears_2":-1,"beard_4":0,"blush_2":0,"mask_2":2,"hair_2":0,"torso_1":1243,"beard_2":8,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"bproof_2":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"dad":0,"bags_1":0,"makeup_1":0,"chain_2":7,"helmet_2":1,"eyebrows_2":10,"eye_color":12,"sun_2":0,"nose_2":-5,"moles_1":0,"chain_1":22,"arms":26,"lip_thickness":1,"makeup_4":0,"hair_color_2":0,"bodyb_3":-1,"eyebrows_1":0,"eyebrows_5":3,"pants_2":2,"chest_3":0,"chin_3":1,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"chin_2":-6,"jaw_1":-5,"nose_4":0,"chest_1":0,"glasses_2":0,"lipstick_2":0,"decals_1":0,"sex":0,"bodyb_4":0,"jaw_2":-2,"decals_2":0,"helmet_1":113,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":1,"neck_thickness":-10,"blemishes_2":0,"hair_color_1":0,"makeup_3":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"complexion_2":0,"sun_1":0,"blush_1":0,"nose_1":1,"nose_3":0,"eyebrows_4":0,"ears_1":-1,"face_2":21,"skin":12,"lipstick_1":0,"watches_2":-1,"face_md_weight":50,"cheeks_3":-10}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":112,"tshirt_1":216,"dad":0,"torso_2":0,"arms":20,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":27,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":4,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":62,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"divisionManagement","status":false},{"model":"inventoryManagement","status":false},{"model":"vehiclesManagement","status":false}]', '[{"status":true,"label":"Taxi"},{"status":true,"label":"Karin"},{"status":true,"label":"BMW 124"}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(170, 'taxi', 3, 'cdriv', 'City Driver', 2500, '{"watches_1":-1,"bproof_1":0,"nose_6":-1,"nose_5":0,"skin_md_weight":50,"beard_3":19,"cheeks_3":3,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"torso_1":1234,"beard_2":10,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":6,"bodyb_1":-1,"cheeks_1":7,"lipstick_3":0,"chin_4":-9,"moles_2":0,"jaw_2":2,"bproof_2":0,"arms_2":0,"neck_thickness":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":7,"pants_1":538,"hair_1":101,"bags_2":0,"beard_1":19,"dad":0,"bags_1":0,"eye_color":10,"nose_3":-1,"makeup_3":0,"chain_2":7,"makeup_1":0,"bodyb_3":-1,"nose_2":1,"chin_3":3,"chain_1":22,"decals_1":0,"blush_2":0,"makeup_4":0,"hair_color_2":21,"hair_color_1":0,"eyebrows_1":5,"eyebrows_5":-4,"pants_2":0,"nose_1":-9,"face_2":21,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":10,"tshirt_2":0,"arms":19,"eyebrows_2":10,"helmet_1":113,"chest_1":0,"glasses_2":0,"lipstick_2":0,"complexion_2":0,"moles_1":0,"bodyb_4":0,"ears_2":0,"jaw_1":4,"blush_1":0,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":26,"torso_2":0,"cheeks_2":4,"blemishes_2":0,"chest_3":0,"nose_4":2,"helmet_2":1,"eye_squint":0,"shoes_1":201,"eyebrows_3":10,"sun_1":0,"lipstick_1":0,"sun_2":0,"lip_thickness":0,"eyebrows_4":0,"ears_1":-1,"chin_2":-5,"skin":12,"eyebrows_6":5,"decals_2":0,"face_md_weight":90,"sex":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":112,"tshirt_1":216,"dad":0,"torso_2":15,"arms":20,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":23,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":4,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":62,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"clothingManagement","status":false},{"model":"vehiclesManagement","status":false},{"model":"heliManagement","status":false},{"model":"inventoryManagement","status":false},{"model":"divisionManagement","status":false}]', '[{"label":"Taxi","status":true},{"label":"Karin","status":true},{"label":"BMW 124","status":true}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(171, 'taxi', 4, 'sdriv', 'Senior Driver', 2600, '{"watches_1":-1,"bproof_1":0,"nose_6":-1,"nose_5":0,"skin_md_weight":50,"beard_3":19,"cheeks_3":3,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"torso_1":1234,"beard_2":10,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":6,"bodyb_1":-1,"cheeks_1":7,"lipstick_3":0,"chin_4":-9,"moles_2":0,"jaw_2":2,"bproof_2":0,"arms_2":0,"neck_thickness":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":7,"pants_1":538,"hair_1":101,"bags_2":0,"beard_1":19,"dad":0,"bags_1":0,"eye_color":10,"nose_3":-1,"makeup_3":0,"chain_2":7,"makeup_1":0,"bodyb_3":-1,"nose_2":1,"chin_3":3,"chain_1":22,"decals_1":0,"blush_2":0,"makeup_4":0,"hair_color_2":21,"hair_color_1":0,"eyebrows_1":5,"eyebrows_5":-4,"pants_2":0,"nose_1":-9,"face_2":21,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":10,"tshirt_2":0,"arms":37,"eyebrows_2":10,"helmet_1":113,"chest_1":0,"glasses_2":0,"lipstick_2":0,"complexion_2":0,"moles_1":0,"bodyb_4":0,"ears_2":-1,"jaw_1":4,"blush_1":0,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":26,"torso_2":6,"cheeks_2":4,"blemishes_2":0,"chest_3":0,"nose_4":2,"helmet_2":1,"eye_squint":0,"shoes_1":201,"eyebrows_3":10,"sun_1":0,"lipstick_1":0,"sun_2":0,"lip_thickness":0,"eyebrows_4":0,"ears_1":-1,"chin_2":-5,"skin":12,"eyebrows_6":5,"decals_2":0,"face_md_weight":90,"sex":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":112,"tshirt_1":216,"dad":0,"torso_2":15,"arms":20,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":23,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":4,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":62,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"inventoryManagement","status":false},{"model":"vehiclesManagement","status":false},{"model":"clothingManagement","status":false}]', '[{"status":true,"label":"BMW 124"},{"status":true,"label":"Taxi"},{"status":true,"label":"Karin"},{"status":true,"label":"Taxi 2"}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(172, 'taxi', 5, 'edriv', 'Elite Driver', 2800, '{"watches_1":-1,"bproof_1":0,"nose_6":-1,"nose_5":0,"skin_md_weight":50,"beard_3":19,"cheeks_3":3,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"torso_1":1234,"beard_2":10,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":6,"bodyb_1":-1,"cheeks_1":7,"lipstick_3":0,"chin_4":-9,"moles_2":0,"jaw_2":2,"bproof_2":0,"arms_2":0,"neck_thickness":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":7,"pants_1":538,"hair_1":101,"bags_2":0,"beard_1":19,"dad":0,"bags_1":0,"eye_color":10,"nose_3":-1,"makeup_3":0,"chain_2":7,"makeup_1":0,"bodyb_3":-1,"nose_2":1,"chin_3":3,"chain_1":22,"decals_1":0,"blush_2":0,"makeup_4":0,"hair_color_2":21,"hair_color_1":0,"eyebrows_1":5,"eyebrows_5":-4,"pants_2":0,"nose_1":-9,"face_2":21,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":10,"tshirt_2":0,"arms":19,"eyebrows_2":10,"helmet_1":113,"chest_1":0,"glasses_2":0,"lipstick_2":0,"complexion_2":0,"moles_1":0,"bodyb_4":0,"ears_2":-1,"jaw_1":4,"blush_1":0,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":26,"torso_2":8,"cheeks_2":4,"blemishes_2":0,"chest_3":0,"nose_4":2,"helmet_2":1,"eye_squint":0,"shoes_1":201,"eyebrows_3":10,"sun_1":0,"lipstick_1":0,"sun_2":0,"lip_thickness":0,"eyebrows_4":0,"ears_1":-1,"chin_2":-5,"skin":12,"eyebrows_6":5,"decals_2":0,"face_md_weight":90,"sex":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":112,"tshirt_1":216,"dad":0,"torso_2":16,"arms":20,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":34,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":4,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":62,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"vehiclesManagement","status":false},{"model":"inventoryManagement","status":false}]', '[{"label":"Taxi","status":true},{"label":"Karin","status":true},{"label":"BMW 124","status":true}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(173, 'taxi', 6, 'fsupv', 'Fleet Supervisor', 3000, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"sex":0,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"chin_2":-6,"beard_2":8,"lipstick_4":0,"nose_1":1,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"blush_1":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"complexion_2":0,"bags_1":0,"chain_2":6,"nose_3":0,"neck_thickness":-10,"blemishes_2":0,"eye_color":12,"helmet_1":7,"nose_2":-5,"moles_1":0,"chain_1":28,"arms":26,"blush_3":0,"makeup_4":0,"hair_color_2":0,"hair_color_1":0,"eyebrows_1":0,"eyebrows_5":3,"pants_2":0,"chest_3":0,"makeup_1":0,"makeup_2":0,"bproof_2":0,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"face_2":21,"chest_1":0,"face_3":5,"eyebrows_2":10,"glasses_2":0,"lipstick_2":0,"dad":0,"chin_3":1,"bodyb_4":0,"bodyb_3":-1,"sun_2":0,"ears_2":-1,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":4,"blush_2":0,"jaw_1":-5,"helmet_2":6,"nose_4":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"lipstick_1":0,"sun_1":0,"torso_1":1234,"makeup_3":0,"decals_1":0,"eyebrows_4":0,"ears_1":-1,"cheeks_3":-10,"skin":12,"jaw_2":-2,"lip_thickness":1,"face_md_weight":50,"decals_2":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":112,"tshirt_1":216,"dad":0,"torso_2":16,"arms":20,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":34,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":4,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":62,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"vehiclesManagement","status":false},{"model":"inventoryManagement","status":false}]', '[{"label":"Taxi","status":true},{"label":"Karin","status":true},{"label":"BMW 124","status":true}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(174, 'taxi', 7, 'oper', 'Operations Coordinator', 3300, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"sex":0,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"chin_2":-6,"beard_2":8,"lipstick_4":0,"nose_1":1,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"blush_1":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"complexion_2":0,"bags_1":0,"chain_2":3,"nose_3":0,"neck_thickness":-10,"blemishes_2":0,"eye_color":12,"helmet_1":7,"nose_2":-5,"moles_1":0,"chain_1":28,"arms":30,"blush_3":0,"makeup_4":0,"hair_color_2":0,"hair_color_1":0,"eyebrows_1":0,"eyebrows_5":3,"pants_2":0,"chest_3":0,"makeup_1":0,"makeup_2":0,"bproof_2":0,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"face_2":21,"chest_1":0,"face_3":5,"eyebrows_2":10,"glasses_2":0,"lipstick_2":0,"dad":0,"chin_3":1,"bodyb_4":0,"bodyb_3":-1,"sun_2":0,"ears_2":-1,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":7,"blush_2":0,"jaw_1":-5,"helmet_2":3,"nose_4":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"lipstick_1":0,"sun_1":0,"torso_1":1234,"makeup_3":0,"decals_1":0,"eyebrows_4":0,"ears_1":-1,"cheeks_3":-10,"skin":12,"jaw_2":-2,"lip_thickness":1,"face_md_weight":50,"decals_2":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":60,"dad":0,"torso_2":17,"arms":25,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":261,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":51,"chin_4":-9,"chest_1":0,"mask_2":0,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":0,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":-1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":-1,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":-1,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"vehiclesManagement","status":false},{"model":"inventoryManagement","status":false},{"model":"boss","status":false}]', '[{"label":"Taxi","status":true},{"label":"Karin","status":true},{"label":"BMW 124","status":true}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(175, 'taxi', 8, 'fmngr', 'Fleet Manager', 3500, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"sex":0,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"chin_2":-6,"beard_2":8,"lipstick_4":0,"nose_1":1,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"blush_1":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"complexion_2":0,"bags_1":0,"chain_2":7,"nose_3":0,"neck_thickness":-10,"blemishes_2":0,"eye_color":12,"helmet_1":7,"nose_2":-5,"moles_1":0,"chain_1":28,"arms":41,"blush_3":0,"makeup_4":0,"hair_color_2":0,"hair_color_1":0,"eyebrows_1":0,"eyebrows_5":3,"pants_2":0,"chest_3":0,"makeup_1":0,"makeup_2":0,"bproof_2":0,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"face_2":21,"chest_1":0,"face_3":5,"eyebrows_2":10,"glasses_2":0,"lipstick_2":0,"dad":0,"chin_3":1,"bodyb_4":0,"bodyb_3":-1,"sun_2":0,"ears_2":-1,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":5,"blush_2":0,"jaw_1":-5,"helmet_2":2,"nose_4":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"lipstick_1":0,"sun_1":0,"torso_1":1234,"makeup_3":0,"decals_1":0,"eyebrows_4":0,"ears_1":-1,"cheeks_3":-10,"skin":12,"jaw_2":-2,"lip_thickness":1,"face_md_weight":50,"decals_2":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":60,"dad":0,"torso_2":17,"arms":25,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":261,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":51,"chin_4":-9,"chest_1":0,"mask_2":0,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":0,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":-1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":-1,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":0,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":-1,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"vehiclesManagement","status":false},{"model":"inventoryManagement","status":false}]', '[{"status":true,"label":"BMW 124"},{"status":true,"label":"Karin"},{"status":true,"label":"Taxi"},{"status":true,"label":"Taxi 2"}]', '[]', '[{"name":"matcha","status":true},{"name":"cocacola","status":true},{"name":"water","status":true},{"name":"sandwitch","status":true},{"name":"bread","status":true}]'),
	(176, 'taxi', 9, 'logis', 'Logistics Manager', 3800, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"sex":0,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"chin_2":-6,"beard_2":8,"lipstick_4":0,"nose_1":1,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"blush_1":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"complexion_2":0,"bags_1":0,"chain_2":5,"nose_3":0,"neck_thickness":-10,"blemishes_2":0,"eye_color":12,"helmet_1":7,"nose_2":-5,"moles_1":0,"chain_1":28,"arms":26,"blush_3":0,"makeup_4":0,"hair_color_2":0,"hair_color_1":0,"eyebrows_1":0,"eyebrows_5":3,"pants_2":0,"chest_3":0,"makeup_1":0,"makeup_2":0,"bproof_2":0,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"face_2":21,"chest_1":0,"face_3":5,"eyebrows_2":10,"glasses_2":0,"lipstick_2":0,"dad":0,"chin_3":1,"bodyb_4":0,"bodyb_3":-1,"sun_2":0,"ears_2":-1,"tshirt_1":344,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":2,"blush_2":0,"jaw_1":-5,"helmet_2":4,"nose_4":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"lipstick_1":0,"sun_1":0,"torso_1":1234,"makeup_3":0,"decals_1":0,"eyebrows_4":0,"ears_1":-1,"cheeks_3":-10,"skin":12,"jaw_2":-2,"lip_thickness":1,"face_md_weight":50,"decals_2":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":60,"dad":0,"torso_2":18,"arms":25,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":261,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":6,"chin_4":-9,"chest_1":0,"mask_2":0,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":2,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":0,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":-1,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":1,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":-1,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[]', '[{"label":"Taxi","status":true},{"label":"Karin","status":true},{"label":"BMW 124","status":true}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(177, 'taxi', 10, 'regdr', 'Regional Director', 4000, '{"watches_1":-1,"bproof_1":0,"nose_6":-1,"nose_5":0,"skin_md_weight":50,"beard_3":19,"cheeks_3":3,"beard_4":0,"watches_2":-1,"mask_2":2,"hair_2":0,"torso_1":1245,"beard_2":10,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":6,"bodyb_1":-1,"cheeks_1":7,"lipstick_3":0,"chin_4":-9,"moles_2":0,"jaw_2":2,"bproof_2":0,"arms_2":0,"neck_thickness":0,"chest_2":0,"glasses_1":5,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":7,"pants_1":538,"hair_1":101,"bags_2":0,"beard_1":19,"dad":0,"bags_1":0,"eye_color":10,"nose_3":-1,"makeup_3":0,"chain_2":5,"makeup_1":0,"bodyb_3":-1,"nose_2":1,"chin_3":3,"chain_1":21,"decals_1":0,"blush_2":0,"makeup_4":0,"hair_color_2":21,"hair_color_1":0,"eyebrows_1":5,"eyebrows_5":-4,"pants_2":0,"nose_1":-9,"face_2":21,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":10,"tshirt_2":11,"arms":17,"eyebrows_2":10,"helmet_1":-1,"chest_1":0,"glasses_2":0,"lipstick_2":0,"complexion_2":0,"moles_1":0,"bodyb_4":0,"ears_2":-1,"jaw_1":4,"blush_1":0,"tshirt_1":150,"mask_1":0,"bracelets_2":0,"mom":26,"torso_2":0,"cheeks_2":4,"blemishes_2":0,"chest_3":0,"nose_4":2,"helmet_2":-1,"eye_squint":0,"shoes_1":201,"eyebrows_3":10,"sun_1":0,"lipstick_1":0,"sun_2":0,"lip_thickness":0,"eyebrows_4":0,"ears_1":-1,"chin_2":-5,"skin":12,"eyebrows_6":5,"decals_2":0,"face_md_weight":90,"sex":0}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":60,"dad":0,"torso_2":18,"arms":25,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":261,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":6,"chin_4":-9,"chest_1":0,"mask_2":0,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":2,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":-1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":-1,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":1,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":-1,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"inventoryManagement","status":false},{"model":"vehiclesManagement","status":false},{"model":"clothingManagement","status":false},{"model":"boss","status":false}]', '[{"label":"Taxi","status":true},{"label":"Karin","status":true},{"label":"BMW 124","status":true}]', '[]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(178, 'taxi', 11, 'opmgr', 'Operations Director', 4200, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"ears_2":-1,"beard_4":0,"blush_2":0,"mask_2":0,"hair_2":0,"torso_1":1245,"beard_2":8,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"bproof_2":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":17,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"dad":0,"bags_1":0,"makeup_1":0,"chain_2":0,"helmet_2":-1,"eyebrows_2":10,"eye_color":12,"sun_2":0,"nose_2":-5,"moles_1":0,"chain_1":38,"arms":20,"lip_thickness":1,"makeup_4":0,"hair_color_2":0,"bodyb_3":-1,"eyebrows_1":0,"eyebrows_5":3,"pants_2":0,"chest_3":0,"chin_3":1,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"chin_2":-6,"jaw_1":-5,"nose_4":0,"chest_1":0,"glasses_2":2,"lipstick_2":0,"decals_1":0,"sex":0,"bodyb_4":0,"jaw_2":-2,"decals_2":0,"helmet_1":-1,"tshirt_1":31,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":0,"neck_thickness":-10,"blemishes_2":0,"hair_color_1":0,"makeup_3":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"complexion_2":0,"sun_1":0,"blush_1":0,"nose_1":1,"nose_3":0,"eyebrows_4":0,"ears_1":-1,"face_2":21,"skin":12,"lipstick_1":0,"watches_2":-1,"face_md_weight":50,"cheeks_3":-10}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":60,"dad":0,"torso_2":19,"arms":25,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":261,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":154,"chin_4":-9,"chest_1":0,"mask_2":0,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":1,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":-1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":-1,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":2,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":-1,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"model":"clothingManagement","status":false},{"model":"vehiclesManagement","status":false},{"model":"inventoryManagement","status":false},{"model":"divisionManagement","status":false},{"model":"boss","status":false}]', '[{"label":"Taxi","status":true},{"label":"Karin","status":true},{"label":"BMW 124","status":true}]', '[]', '[{"name":"chargingcable","status":true},{"name":"matcha","status":true},{"name":"pastille","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(179, 'taxi', 12, 'deput', 'Deputy Director', 4500, '{"mom":26,"blush_1":0,"nose_2":1,"glasses_2":4,"ears_2":-1,"age_1":6,"shoes_1":15,"face_1":0,"hair_color_2":21,"skin_opacity":0.3,"sun_1":0,"nose_3":-1,"eye_squint":0,"face_2":21,"jaw_2":2,"skin":12,"lip_thickness":0,"lipstick_1":0,"bracelets_1":-1,"watches_2":-1,"makeup_1":0,"eyebrows_4":0,"beard_1":19,"chin_3":3,"shoes_2":0,"jaw_1":4,"mask_2":0,"decals_1":0,"glasses_1":5,"eyebrows_3":10,"chest_1":0,"hair_1":101,"age_2":10,"ears_1":-1,"neck_thickness":0,"chain_2":0,"nose_5":0,"makeup_2":0,"blush_2":0,"beard_2":10,"eyebrows_2":10,"bodyb_4":0,"blush_3":0,"skin_mom":21,"watches_1":-1,"moles_1":0,"nose_1":-9,"pants_2":3,"arms":22,"beard_4":0,"blemishes_1":0,"chin_2":-5,"dad":0,"lipstick_2":0,"bags_1":0,"eyebrows_1":5,"hair_2":0,"lipstick_4":0,"chest_3":0,"mask_1":0,"cheeks_3":3,"nose_4":2,"helmet_1":-1,"tshirt_1":75,"lipstick_3":0,"sun_2":0,"eye_color":10,"skin_md_weight":50,"blemishes_2":0,"arms_2":0,"chest_2":0,"makeup_4":0,"chain_1":38,"skin_color":0,"tshirt_2":3,"sex":0,"chin_1":7,"hair_color_1":0,"nose_6":-1,"face_md_weight":90,"bodyb_3":-1,"eyebrows_6":5,"face_3":5,"bracelets_2":0,"makeup_3":0,"complexion_2":0,"chin_4":-9,"eyebrows_5":-4,"decals_2":0,"skin_dad":0,"bproof_1":0,"pants_1":538,"beard_3":19,"torso_2":2,"bodyb_2":0,"moles_2":0,"complexion_1":0,"helmet_2":-1,"bags_2":0,"torso_1":1233,"cheeks_2":4,"bproof_2":0,"bodyb_1":-1,"cheeks_1":7}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":60,"dad":0,"torso_2":19,"arms":25,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":261,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":154,"chin_4":-9,"chest_1":0,"mask_2":0,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":1,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":-1,"hair_2":0,"torso_1":1636,"hair_color_2":21,"beard_2":10,"glasses_2":-1,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":2,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":-1,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"status":true,"model":"divisionManagement"},{"status":true,"model":"inventoryManagement"},{"status":false,"model":"heliManagement"},{"status":false,"model":"vehiclesManagement"},{"status":false,"model":"clothingManagement"},{"status":true,"model":"boss"}]', '[{"status":true,"label":"Taxi"},{"status":true,"label":"Taxi 2"},{"status":true,"label":"Karin"},{"status":true,"label":"BMW 124"}]', '[{"label":"Buzzard","status":true}]', '[{"name":"chargingcable","status":true},{"name":"pastille","status":true},{"name":"matcha","status":true},{"status":true,"name":"cb_milkshake"}]'),
	(180, 'taxi', 13, 'dirtr', 'Transportation Director', 4800, '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"ears_2":-1,"beard_4":0,"blush_2":0,"mask_2":2,"hair_2":0,"torso_1":1233,"beard_2":8,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":-4,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":-4,"bproof_2":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":38,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":5,"pants_1":538,"hair_1":12,"bags_2":0,"beard_1":7,"dad":0,"bags_1":0,"makeup_1":0,"chain_2":0,"helmet_2":-1,"eyebrows_2":10,"eye_color":12,"sun_2":0,"nose_2":-5,"moles_1":0,"chain_1":38,"arms":20,"lip_thickness":1,"makeup_4":0,"hair_color_2":0,"bodyb_3":-1,"eyebrows_1":0,"eyebrows_5":3,"pants_2":0,"chest_3":0,"chin_3":1,"makeup_2":0,"face_3":5,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"chin_2":-6,"jaw_1":-5,"nose_4":0,"chest_1":0,"glasses_2":0,"lipstick_2":0,"decals_1":0,"sex":0,"bodyb_4":0,"jaw_2":-2,"decals_2":0,"helmet_1":-1,"tshirt_1":72,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":0,"neck_thickness":-10,"blemishes_2":0,"hair_color_1":0,"makeup_3":0,"eyebrows_6":-4,"eye_squint":0,"shoes_1":201,"complexion_2":0,"sun_1":0,"blush_1":0,"nose_1":1,"nose_3":0,"eyebrows_4":0,"ears_1":-1,"face_2":21,"skin":12,"lipstick_1":0,"watches_2":-1,"face_md_weight":50,"cheeks_3":-10}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":38,"dad":0,"torso_2":0,"arms":26,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":37,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":2,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":-1,"hair_2":0,"torso_1":107,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":1,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":20,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":40,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"},{"status":true,"model":"boss"}]', '[{"label":"Taxi","status":true},{"label":"BMW 124","status":true},{"label":"Karin","status":true},{"label":"Taxi 2","status":true}]', '[{"status":true,"label":"Buzzard"}]', '[{"status":true,"name":"chargingcable"},{"status":true,"name":"pastille"},{"status":true,"name":"matcha"},{"status":true,"name":"cb_milkshake"}]'),
	(181, 'taxi', 16, 'boss', 'Chief', 5000, '{"bodyb_1":-1,"bracelets_2":0,"blemishes_2":0,"lip_thickness":0,"bproof_1":0,"mask_2":2,"skin_mom":21,"mask_1":0,"lipstick_4":0,"dad":0,"chest_3":0,"mom":26,"bags_1":154,"nose_1":-9,"moles_2":0,"eye_squint":0,"eyebrows_5":-4,"neck_thickness":0,"lipstick_1":0,"bodyb_2":0,"helmet_1":-1,"cheeks_2":4,"chest_2":0,"helmet_2":-1,"bags_2":0,"nose_6":-1,"eyebrows_2":10,"torso_2":0,"nose_4":2,"chain_2":5,"face_1":0,"sun_1":0,"bodyb_4":0,"beard_2":10,"cheeks_3":3,"arms":38,"skin_md_weight":50,"age_1":6,"age_2":10,"pants_1":538,"glasses_1":68,"complexion_1":0,"hair_1":101,"blemishes_1":0,"beard_1":19,"face_2":21,"sun_2":0,"glasses_2":0,"decals_1":0,"beard_3":19,"beard_4":0,"jaw_1":4,"eyebrows_4":0,"pants_2":0,"chin_1":7,"eyebrows_3":10,"ears_2":-1,"nose_3":-1,"eyebrows_1":5,"watches_1":-1,"chest_1":0,"complexion_2":0,"moles_1":0,"hair_2":0,"skin":12,"shoes_2":0,"skin_dad":0,"chain_1":23,"chin_2":-5,"hair_color_2":21,"bracelets_1":-1,"nose_5":0,"lipstick_2":0,"skin_opacity":0.3,"sex":0,"ears_1":-1,"blush_2":0,"blush_3":0,"cheeks_1":7,"nose_2":1,"eye_color":10,"makeup_1":0,"chin_4":-9,"torso_1":1233,"jaw_2":2,"hair_color_1":0,"face_md_weight":90,"face_3":5,"chin_3":3,"makeup_4":0,"bproof_2":0,"tshirt_1":150,"decals_2":0,"arms_2":0,"makeup_2":0,"shoes_1":201,"blush_1":0,"skin_color":0,"makeup_3":0,"lipstick_3":0,"watches_2":-1,"tshirt_2":10,"eyebrows_6":5,"bodyb_3":-1}', '{}', '{"complexion_2":0,"makeup_1":0,"eyebrows_4":0,"nose_6":-1,"cheeks_3":3,"blemishes_1":0,"shoes_1":42,"blush_2":0,"nose_5":0,"age_2":10,"neck_thickness":0,"lipstick_2":0,"beard_3":19,"moles_2":0,"cheeks_1":7,"age_1":6,"skin_dad":0,"makeup_2":0,"lipstick_3":0,"chest_2":0,"face_1":0,"eyebrows_6":5,"helmet_1":-1,"tshirt_1":38,"dad":0,"torso_2":0,"arms":26,"beard_4":0,"watches_1":-1,"complexion_1":0,"ears_1":-1,"mask_1":0,"bags_1":0,"bodyb_2":0,"sun_1":0,"bodyb_4":0,"eye_squint":0,"blush_3":0,"eyebrows_5":-4,"makeup_4":0,"face_md_weight":90,"makeup_3":0,"face_3":6,"moles_1":0,"bracelets_1":-1,"pants_1":37,"chin_4":-9,"chest_1":0,"mask_2":2,"arms_2":0,"skin":12,"skin_mom":21,"bags_2":0,"shoes_2":2,"tshirt_2":2,"decals_2":0,"bracelets_2":0,"lipstick_1":0,"chest_3":0,"watches_2":-1,"eyebrows_2":10,"skin_md_weight":50,"helmet_2":-1,"hair_2":0,"torso_1":107,"hair_color_2":21,"beard_2":10,"glasses_2":0,"bproof_1":0,"nose_2":1,"eye_color":10,"lip_thickness":0,"mom":26,"hair_1":101,"skin_color":0,"chain_2":0,"sun_2":0,"pants_2":1,"chin_3":3,"sex":1,"bproof_2":0,"lipstick_4":0,"nose_1":-9,"eyebrows_3":10,"bodyb_3":-1,"ears_2":-1,"chin_2":-5,"skin_opacity":0.3,"chain_1":0,"blemishes_2":0,"blush_1":0,"hair_color_1":0,"decals_1":0,"eyebrows_1":5,"cheeks_2":4,"jaw_1":4,"bodyb_1":-1,"nose_3":-1,"face_2":21,"glasses_1":40,"beard_1":19,"jaw_2":2,"nose_4":2,"chin_1":7}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"divisionManagement"}]', '[{"status":true,"label":"Taxi 2"},{"status":true,"label":"BMW 124"},{"status":true,"label":"Karin"},{"status":true,"label":"Taxi"}]', '[{"status":true,"label":"Buzzard"}]', '[{"status":true,"name":"chargingcable"},{"status":true,"name":"pastille"},{"status":true,"name":"matcha"},{"status":true,"name":"cb_milkshake"}]'),
	(182, 'offtaxi', 1, 'train', 'Trainee Driver', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(183, 'offtaxi', 2, 'rdriv', 'Rookie Driver', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(184, 'offtaxi', 3, 'cdriv', 'City Driver', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(185, 'offtaxi', 4, 'sdriv', 'Senior Driver', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(186, 'offtaxi', 5, 'edriv', 'Elite Driver', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(187, 'offtaxi', 7, 'fsupv', 'Operations Coordinator', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(188, 'offtaxi', 8, 'oper', 'Fleet Manager', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(189, 'offtaxi', 9, 'fmngr', 'Logistics Manager', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(190, 'offtaxi', 10, 'logis', 'Regional Director', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(191, 'offtaxi', 11, 'regdr', 'Operations Director', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(192, 'offtaxi', 12, 'deput', 'Deputy Director', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(193, 'offtaxi', 13, 'dirtr', 'Transportation Director', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(194, 'offtaxi', 16, 'boss', 'Chief of Transportation', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(195, 'justice', 1, 'blacklist', 'Feild Agent', 2000, '{"arms":0,"hair_2":0,"bags_1":172,"jaw_1":0,"shoes_1":104,"bproof_2":0,"lip_thickness":0,"glasses_2":3,"chin_1":2,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":8,"nose_6":0,"makeup_4":0,"bproof_1":224,"skin":12,"torso_1":1227,"eyebrows_2":10,"lipstick_1":0,"pants_1":49,"face_md_weight":50,"skin_dad":0,"sex":0,"eyebrows_6":-1,"beard_2":10,"sun_1":0,"watches_1":0,"bracelets_1":-1,"face_1":0,"age_1":0,"makeup_1":0,"beard_3":0,"neck_thickness":0,"arms_2":0,"ears_2":0,"helmet_1":-1,"bodyb_3":-1,"mom":0,"blush_1":0,"nose_2":0,"bodyb_1":-1,"mask_2":2,"nose_4":5,"torso_2":2,"complexion_1":0,"decals_2":0,"chest_2":0,"nose_5":0,"complexion_2":0,"eyebrows_5":0,"face_3":5,"skin_color":0,"face_2":21,"lipstick_2":0,"makeup_3":0,"tshirt_1":15,"shoes_2":1,"chain_2":0,"bags_2":0,"hair_color_2":27,"chain_1":0,"eye_color":3,"pants_2":1,"eye_squint":0,"chest_1":0,"chin_3":0,"skin_md_weight":45,"blemishes_1":0,"nose_3":5,"blush_3":0,"sun_2":0,"nose_1":-10,"hair_1":175,"makeup_2":0,"moles_2":0,"cheeks_1":0,"blush_2":0,"age_2":0,"lipstick_4":0,"dad":0,"hair_color_1":26,"watches_2":0,"cheeks_3":0,"moles_1":0,"mask_1":0,"cheeks_2":0,"bodyb_2":0,"skin_mom":21,"chin_2":1,"helmet_2":-1,"jaw_2":0,"blemishes_2":0,"chest_3":0,"beard_1":11,"bodyb_4":0,"decals_1":0,"beard_4":0,"bracelets_2":0,"chin_4":0,"lipstick_3":0,"skin_opacity":0.3,"eyebrows_1":30,"ears_1":-1}', '{}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":0,"chin_4":-3,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":21,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":14,"torso_2":6,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":366,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":74,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":461,"neck_thickness":-10}', '{}', '[]', '[{"status":true,"label":"vvpi"},{"status":true,"label":"sunsetpdd"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"FCahl2"},{"status":true,"label":"fchal"}]', '[]', '[]'),
	(196, 'justice', 2, 'ncomer', 'Special Agent', 2200, '{"face_md_weight":63,"arms":1,"complexion_1":0,"blush_2":0,"face_3":5,"skin_opacity":0.3,"skin_dad":0,"chin_2":0,"eyebrows_6":-10,"hair_1":0,"lip_thickness":0,"skin":12,"lipstick_3":0,"torso_1":349,"bracelets_2":0,"cheeks_1":0,"makeup_2":0,"bproof_1":0,"skin_mom":21,"ears_2":0,"nose_5":0,"complexion_2":0,"beard_3":0,"chest_1":0,"watches_2":-1,"makeup_1":0,"neck_thickness":3,"blush_1":0,"bodyb_2":0,"blush_3":0,"bags_1":0,"shoes_2":0,"face_2":21,"chain_2":2,"tshirt_2":0,"age_2":10,"lipstick_1":0,"chain_1":361,"helmet_1":-1,"chest_2":0,"hair_2":0,"decals_2":0,"moles_2":0,"nose_4":0,"sex":0,"jaw_2":0,"makeup_3":0,"mask_2":2,"nose_2":0,"makeup_4":0,"bodyb_3":-1,"eye_squint":0,"lipstick_2":0,"bodyb_4":0,"blemishes_1":0,"chin_3":0,"face_1":0,"chin_4":0,"blemishes_2":0,"beard_1":0,"beard_4":0,"eyebrows_5":8,"hair_color_1":27,"eyebrows_3":0,"bags_2":0,"cheeks_2":0,"chin_1":0,"eyebrows_1":27,"mask_1":0,"age_1":8,"arms_2":0,"eyebrows_4":0,"decals_1":0,"watches_1":-1,"sun_1":0,"jaw_1":0,"glasses_2":1,"skin_md_weight":50,"eye_color":0,"mom":22,"beard_2":10,"chest_3":0,"dad":13,"cheeks_3":0,"moles_1":0,"sun_2":0,"bodyb_1":-1,"pants_2":0,"bracelets_1":-1,"eyebrows_2":10,"tshirt_1":15,"shoes_1":10,"nose_3":0,"nose_6":0,"pants_1":28,"glasses_1":5,"hair_color_2":29,"helmet_2":-1,"skin_color":0,"ears_1":0,"nose_1":0,"lipstick_4":0,"bproof_2":0,"torso_2":0}', '{"nose_1":0,"shoes_2":9,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"cheeks_2":0,"mask_1":0,"blemishes_1":0,"hair_color_2":0,"lipstick_1":0,"bproof_2":0,"torso_1":1210,"beard_3":27,"lip_thickness":0,"chain_1":0,"makeup_3":0,"makeup_1":0,"pants_1":52,"eyebrows_6":0,"hair_2":0,"chest_2":0,"eye_color":0,"neck_thickness":10,"bproof_1":0,"blush_3":0,"beard_1":11,"bracelets_1":-1,"glasses_2":0,"arms_2":0,"face_md_weight":50,"cheeks_3":0,"hair_1":19,"arms":41,"beard_2":10,"nose_5":0,"face_3":5,"helmet_1":-1,"mask_2":2,"watches_2":-1,"chain_2":0,"ears_2":0,"face_2":21,"nose_4":0,"eyebrows_4":0,"nose_3":0,"age_2":0,"face_1":0,"chin_2":0,"sex":0,"skin":12,"dad":0,"makeup_2":0,"skin_md_weight":50,"cheeks_1":0,"jaw_1":0,"complexion_2":0,"mom":21,"helmet_2":-1,"bracelets_2":0,"sun_1":0,"bodyb_2":0,"eye_squint":0,"moles_2":0,"bodyb_4":0,"watches_1":-1,"glasses_1":5,"eyebrows_2":0,"chin_4":0,"nose_6":0,"decals_2":0,"blush_2":0,"lipstick_4":0,"sun_2":0,"chin_1":0,"hair_color_1":27,"shoes_1":40,"eyebrows_1":0,"bodyb_3":-1,"lipstick_2":0,"moles_1":0,"tshirt_1":15,"pants_2":2,"bags_1":0,"jaw_2":0,"decals_1":0,"eyebrows_3":0,"nose_2":0,"blush_1":0,"torso_2":24,"ears_1":1,"age_1":0,"tshirt_2":0,"blemishes_2":0,"eyebrows_5":0,"bags_2":0,"chest_1":0,"makeup_4":0,"beard_4":0,"chin_3":0,"lipstick_3":0}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":0,"chin_4":-3,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":67,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":14,"torso_2":1,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":366,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":74,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":460,"neck_thickness":-10}', '{}', '[]', '[{"status":true,"label":"FCahl2"},{"status":true,"label":"vvpi"},{"status":true,"label":"sunsetpdd"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"fchal"},{"status":true,"label":"Ford GT"}]', '[]', '[{"name":"id_card","status":true},{"status":true,"name":"radio"}]'),
	(197, 'justice', 3, 'intern', 'Assistant', 2500, '{"face_md_weight":63,"arms":1,"complexion_1":0,"blush_2":0,"face_3":5,"skin_opacity":0.3,"skin_dad":0,"chin_2":0,"eyebrows_6":-10,"hair_1":0,"lip_thickness":0,"skin":12,"lipstick_3":0,"torso_1":322,"bracelets_2":0,"cheeks_1":0,"makeup_2":0,"bproof_1":176,"skin_mom":21,"ears_2":0,"nose_5":0,"complexion_2":0,"beard_3":0,"chest_1":0,"watches_2":-1,"makeup_1":0,"neck_thickness":3,"blush_1":0,"bodyb_2":0,"blush_3":0,"bags_1":0,"shoes_2":1,"face_2":21,"chain_2":0,"tshirt_2":0,"age_2":10,"lipstick_1":0,"chain_1":361,"helmet_1":-1,"chest_2":0,"hair_2":0,"decals_2":0,"moles_2":0,"nose_4":0,"sex":0,"jaw_2":0,"makeup_3":0,"mask_2":2,"nose_2":0,"makeup_4":0,"bodyb_3":-1,"eye_squint":0,"lipstick_2":0,"bodyb_4":0,"blemishes_1":0,"chin_3":0,"face_1":0,"chin_4":0,"blemishes_2":0,"beard_1":0,"beard_4":0,"eyebrows_5":8,"hair_color_1":27,"eyebrows_3":0,"bags_2":0,"cheeks_2":0,"chin_1":0,"eyebrows_1":27,"mask_1":0,"age_1":8,"arms_2":0,"eyebrows_4":0,"decals_1":0,"watches_1":-1,"sun_1":0,"jaw_1":0,"glasses_2":1,"skin_md_weight":50,"eye_color":0,"mom":22,"beard_2":10,"chest_3":0,"dad":13,"cheeks_3":0,"moles_1":0,"sun_2":0,"bodyb_1":-1,"pants_2":0,"bracelets_1":-1,"eyebrows_2":10,"tshirt_1":15,"shoes_1":104,"nose_3":0,"nose_6":0,"pants_1":28,"glasses_1":5,"hair_color_2":29,"helmet_2":-1,"skin_color":0,"ears_1":0,"nose_1":0,"lipstick_4":0,"bproof_2":2,"torso_2":0}', '{}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":0,"chin_4":-3,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":19,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":14,"torso_2":5,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":136,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":74,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":463,"neck_thickness":-10}', '{}', '[{"model":"clothingManagement","status":true}]', '[{"label":"sunsetpdd","status":true},{"label":"Urus","status":true},{"status":true,"label":"FCahl2"},{"status":true,"label":"vvpi"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"fchal"}]', '[]', '[{"name":"id_card","status":true},{"status":true,"name":"radio"}]'),
	(198, 'justice', 4, 'caofficer', 'Legal Associate', 2800, '{"face_md_weight":63,"arms":4,"complexion_1":0,"blush_2":0,"face_3":5,"skin_opacity":0.3,"skin_dad":0,"chin_2":0,"eyebrows_6":-10,"hair_1":0,"lip_thickness":0,"skin":12,"lipstick_3":0,"torso_1":294,"bracelets_2":0,"cheeks_1":0,"makeup_2":0,"bproof_1":0,"skin_mom":21,"ears_2":-1,"nose_5":0,"complexion_2":0,"beard_3":0,"chest_1":0,"watches_2":-1,"makeup_1":0,"neck_thickness":3,"blush_1":0,"bodyb_2":0,"blush_3":0,"bags_1":0,"shoes_2":1,"face_2":21,"chain_2":1,"tshirt_2":0,"age_2":10,"lipstick_1":0,"chain_1":115,"helmet_1":-1,"chest_2":0,"hair_2":0,"decals_2":0,"moles_2":0,"nose_4":0,"sex":0,"jaw_2":0,"makeup_3":0,"mask_2":2,"nose_2":0,"makeup_4":0,"bodyb_3":-1,"eye_squint":0,"lipstick_2":0,"bodyb_4":0,"blemishes_1":0,"chin_3":0,"face_1":0,"chin_4":0,"blemishes_2":0,"beard_1":0,"beard_4":0,"eyebrows_5":8,"hair_color_1":27,"eyebrows_3":0,"bags_2":0,"cheeks_2":0,"chin_1":0,"eyebrows_1":27,"mask_1":0,"age_1":8,"arms_2":0,"eyebrows_4":0,"decals_1":0,"watches_1":-1,"sun_1":0,"jaw_1":0,"glasses_2":0,"skin_md_weight":50,"eye_color":0,"mom":22,"beard_2":10,"chest_3":0,"dad":13,"cheeks_3":0,"moles_1":0,"sun_2":0,"bodyb_1":-1,"pants_2":1,"bracelets_1":-1,"eyebrows_2":10,"tshirt_1":31,"shoes_1":104,"nose_3":0,"nose_6":0,"pants_1":24,"glasses_1":5,"hair_color_2":29,"helmet_2":-1,"skin_color":0,"ears_1":-1,"nose_1":0,"lipstick_4":0,"bproof_2":0,"torso_2":2}', '{"arms":208,"hair_2":0,"bags_1":171,"jaw_1":-10,"shoes_1":62,"bproof_2":5,"lip_thickness":-1,"glasses_2":6,"chin_1":5,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":8,"blush_3":0,"nose_5":-2,"bproof_1":181,"skin":12,"torso_1":1217,"mom":31,"lipstick_1":0,"pants_1":31,"face_md_weight":78,"skin_dad":0,"sex":0,"eyebrows_6":-10,"chin_2":-6,"sun_1":0,"dad":43,"chin_3":-6,"face_1":0,"cheeks_2":-6,"makeup_1":0,"beard_3":0,"bracelets_1":-1,"nose_3":10,"ears_2":-1,"ears_1":-1,"bodyb_3":-1,"beard_2":10,"blush_1":0,"nose_2":-2,"bodyb_1":-1,"mask_2":2,"nose_4":4,"torso_2":3,"complexion_1":0,"decals_2":0,"blemishes_1":0,"neck_thickness":-10,"complexion_2":0,"moles_2":0,"face_3":5,"skin_color":0,"eyebrows_5":2,"helmet_1":-1,"makeup_3":0,"tshirt_1":15,"shoes_2":0,"chest_3":0,"eyebrows_2":10,"lipstick_3":0,"chain_1":112,"blush_2":0,"makeup_4":0,"eye_squint":0,"chest_1":0,"bags_2":0,"helmet_2":-1,"bodyb_4":0,"skin_md_weight":50,"hair_1":234,"hair_color_2":2,"face_2":21,"chest_2":0,"makeup_2":0,"lipstick_2":0,"chain_2":2,"eye_color":1,"nose_6":-10,"lipstick_4":0,"age_1":0,"hair_color_1":0,"watches_2":-1,"cheeks_1":-7,"cheeks_3":-10,"mask_1":0,"pants_2":0,"bodyb_2":0,"skin_mom":21,"moles_1":0,"sun_2":0,"jaw_2":-6,"blemishes_2":0,"age_2":0,"beard_1":11,"arms_2":0,"decals_1":0,"beard_4":0,"watches_1":-1,"chin_4":10,"bracelets_2":0,"skin_opacity":0.3,"eyebrows_1":30,"nose_1":-10}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":24,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":0,"chin_4":-3,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":23,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":14,"torso_2":9,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":366,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":74,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":463,"neck_thickness":-10}', '{"watches_1":-1,"bproof_1":0,"nose_6":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"sex":1,"beard_4":0,"watches_2":-1,"mask_2":0,"hair_2":0,"torso_1":339,"beard_2":0,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":0,"lipstick_3":35,"chin_4":-3,"moles_2":0,"jaw_2":2,"blush_1":0,"arms_2":0,"eyebrows_3":0,"chest_2":0,"glasses_1":74,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":0,"pants_1":6,"hair_1":107,"bags_2":0,"face_3":6,"complexion_2":0,"bags_1":0,"blush_2":0,"nose_3":0,"dad":0,"sun_2":0,"makeup_1":5,"eye_color":2,"nose_2":0,"moles_1":0,"chain_1":0,"decals_1":0,"jaw_1":-1,"makeup_4":0,"hair_color_2":5,"bodyb_3":-1,"helmet_1":-1,"eyebrows_5":0,"pants_2":0,"hair_color_1":0,"decals_2":0,"makeup_2":10,"chain_2":0,"bracelets_1":-1,"age_2":0,"tshirt_2":0,"bproof_2":0,"beard_1":2,"eyebrows_6":0,"eyebrows_2":10,"glasses_2":0,"lipstick_2":10,"nose_1":-10,"helmet_2":0,"bodyb_4":0,"lip_thickness":0,"eyebrows_1":0,"makeup_3":34,"tshirt_1":64,"mask_1":0,"bracelets_2":0,"mom":21,"torso_2":0,"lipstick_1":1,"blemishes_2":0,"chest_1":0,"nose_4":0,"face_2":21,"eye_squint":0,"shoes_1":7,"cheeks_2":0,"sun_1":0,"neck_thickness":-10,"chin_3":-10,"chest_3":0,"eyebrows_4":0,"ears_1":24,"arms":9,"skin":12,"chin_2":3,"cheeks_3":0,"face_md_weight":50,"ears_2":0}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"divisionManagement","status":false}]', '[{"label":"Urus","status":true},{"label":"sunsetpdd","status":true},{"label":"BMW","status":true}]', '[]', '[{"status":true,"name":"id_card"}]'),
	(199, 'justice', 5, 'juassi', 'Attorney', 2800, '{"skin_mom":21,"bracelets_1":-1,"tshirt_2":2,"lipstick_4":0,"chin_4":0,"eyebrows_4":0,"hair_color_1":27,"hair_1":0,"makeup_2":0,"decals_2":0,"mom":22,"eyebrows_6":-10,"beard_4":0,"ears_1":-1,"lipstick_3":0,"chain_1":115,"face_1":0,"face_3":5,"mask_1":0,"helmet_2":-1,"bproof_2":0,"cheeks_3":0,"chest_1":0,"watches_1":-1,"blush_3":0,"watches_2":-1,"lipstick_1":0,"blush_1":0,"eye_color":0,"pants_2":1,"chest_3":0,"chin_1":0,"hair_2":0,"nose_6":0,"moles_2":0,"beard_1":0,"eyebrows_2":10,"eyebrows_5":8,"bodyb_1":-1,"lipstick_2":0,"decals_1":0,"age_2":10,"torso_2":2,"helmet_1":-1,"beard_2":10,"makeup_1":0,"mask_2":2,"age_1":8,"glasses_2":0,"blush_2":0,"dad":13,"sun_1":0,"eyebrows_1":27,"glasses_1":5,"neck_thickness":3,"arms":4,"bodyb_4":0,"pants_1":24,"bracelets_2":0,"bags_1":0,"makeup_4":0,"skin_md_weight":50,"blemishes_1":0,"cheeks_1":0,"bags_2":0,"sun_2":0,"nose_5":0,"arms_2":0,"shoes_1":104,"torso_1":294,"complexion_2":0,"chin_2":0,"complexion_1":0,"eyebrows_3":0,"lip_thickness":0,"face_2":21,"ears_2":-1,"jaw_2":0,"skin_dad":0,"sex":0,"makeup_3":0,"chest_2":0,"jaw_1":0,"moles_1":0,"chin_3":0,"bodyb_2":0,"nose_1":0,"hair_color_2":29,"face_md_weight":63,"chain_2":1,"eye_squint":0,"blemishes_2":0,"bproof_1":0,"nose_3":0,"tshirt_1":31,"skin_opacity":0.3,"nose_4":0,"beard_3":0,"skin_color":0,"nose_2":0,"bodyb_3":-1,"cheeks_2":0,"skin":12,"shoes_2":1}', '{"nose_1":0,"shoes_2":9,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"cheeks_2":0,"mask_1":0,"blemishes_1":0,"hair_color_2":0,"lipstick_1":0,"bproof_2":4,"torso_1":1211,"beard_3":27,"lip_thickness":0,"chain_1":0,"makeup_3":0,"makeup_1":0,"pants_1":52,"eyebrows_6":0,"hair_2":0,"chest_2":0,"eye_color":0,"neck_thickness":10,"bproof_1":181,"blush_3":0,"beard_1":11,"bracelets_1":-1,"glasses_2":0,"arms_2":0,"face_md_weight":50,"cheeks_3":0,"hair_1":19,"arms":38,"beard_2":10,"nose_5":0,"face_3":5,"helmet_1":-1,"mask_2":0,"watches_2":-1,"chain_2":0,"ears_2":-1,"face_2":21,"nose_4":0,"eyebrows_4":0,"nose_3":0,"age_2":0,"face_1":0,"chin_2":0,"sex":0,"skin":12,"dad":0,"makeup_2":0,"skin_md_weight":50,"cheeks_1":0,"jaw_1":0,"complexion_2":0,"mom":21,"helmet_2":-1,"bracelets_2":0,"sun_1":0,"bodyb_2":0,"eye_squint":0,"moles_2":0,"bodyb_4":0,"watches_1":-1,"glasses_1":5,"eyebrows_2":0,"chin_4":0,"nose_6":0,"decals_2":0,"blush_2":0,"lipstick_4":0,"sun_2":0,"chin_1":0,"hair_color_1":27,"shoes_1":40,"eyebrows_1":0,"bodyb_3":-1,"lipstick_2":0,"moles_1":0,"tshirt_1":15,"pants_2":2,"bags_1":0,"jaw_2":0,"decals_1":0,"eyebrows_3":0,"nose_2":0,"blush_1":0,"torso_2":15,"ears_1":-1,"age_1":0,"tshirt_2":0,"blemishes_2":0,"eyebrows_5":0,"bags_2":0,"chest_1":0,"makeup_4":0,"beard_4":0,"chin_3":0,"lipstick_3":0}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":0,"chin_4":-3,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":-1,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":19,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":14,"torso_2":0,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":136,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":-1,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":463,"neck_thickness":-10}', '{}', '[{"model":"vehiclesManagement","status":false},{"model":"boss","status":true},{"model":"clothingManagement","status":false},{"model":"divisionManagement","status":true},{"model":"inventoryManagement","status":true}]', '[{"status":true,"label":"Urus"},{"status":true,"label":"sunsetpdd"},{"status":true,"label":"sunsetfbi"}]', '[]', '[{"name":"id_card","status":true},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"radio"},{"status":true,"name":"phone"}]'),
	(200, 'justice', 6, 'super', 'Senior Attorney', 3000, '{"face_md_weight":63,"arms":4,"complexion_1":0,"blush_2":0,"face_3":5,"skin_opacity":0.3,"skin_dad":0,"chin_2":0,"eyebrows_6":-10,"hair_1":0,"lip_thickness":0,"skin":12,"lipstick_3":0,"torso_1":99,"bracelets_2":0,"cheeks_1":0,"makeup_2":0,"bproof_1":0,"skin_mom":21,"ears_2":-1,"nose_5":0,"complexion_2":0,"beard_3":0,"chest_1":0,"watches_2":-1,"makeup_1":0,"neck_thickness":3,"blush_1":0,"bodyb_2":0,"blush_3":0,"bags_1":0,"shoes_2":9,"face_2":21,"chain_2":1,"tshirt_2":0,"age_2":10,"lipstick_1":0,"chain_1":361,"helmet_1":-1,"chest_2":0,"hair_2":0,"decals_2":0,"moles_2":0,"nose_4":0,"sex":0,"jaw_2":0,"makeup_3":0,"mask_2":2,"nose_2":0,"makeup_4":0,"bodyb_3":-1,"eye_squint":0,"lipstick_2":0,"bodyb_4":0,"blemishes_1":0,"chin_3":0,"face_1":0,"chin_4":0,"blemishes_2":0,"beard_1":0,"beard_4":0,"eyebrows_5":8,"hair_color_1":27,"eyebrows_3":0,"bags_2":0,"cheeks_2":0,"chin_1":0,"eyebrows_1":27,"mask_1":0,"age_1":8,"arms_2":0,"eyebrows_4":0,"decals_1":0,"watches_1":-1,"sun_1":0,"jaw_1":0,"glasses_2":0,"skin_md_weight":50,"eye_color":0,"mom":22,"beard_2":10,"chest_3":0,"dad":13,"cheeks_3":0,"moles_1":0,"sun_2":0,"bodyb_1":-1,"pants_2":10,"bracelets_1":-1,"eyebrows_2":10,"tshirt_1":31,"shoes_1":40,"nose_3":0,"nose_6":0,"pants_1":28,"glasses_1":5,"hair_color_2":29,"helmet_2":-1,"skin_color":0,"ears_1":-1,"nose_1":0,"lipstick_4":0,"bproof_2":0,"torso_2":1}', '{"nose_1":0,"shoes_2":9,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"cheeks_2":0,"mask_1":0,"blemishes_1":0,"hair_color_2":0,"lipstick_1":0,"bproof_2":0,"torso_1":1217,"beard_3":27,"lip_thickness":0,"chain_1":380,"makeup_3":0,"makeup_1":0,"pants_1":52,"eyebrows_6":0,"hair_2":0,"chest_2":0,"eye_color":0,"neck_thickness":10,"bproof_1":0,"blush_3":0,"beard_1":11,"bracelets_1":-1,"glasses_2":0,"arms_2":0,"face_md_weight":50,"cheeks_3":0,"hair_1":19,"arms":30,"beard_2":10,"nose_5":0,"face_3":5,"helmet_1":-1,"mask_2":0,"watches_2":-1,"chain_2":0,"ears_2":-1,"face_2":21,"nose_4":0,"eyebrows_4":0,"nose_3":0,"age_2":0,"face_1":0,"chin_2":0,"sex":0,"skin":12,"dad":0,"makeup_2":0,"skin_md_weight":50,"cheeks_1":0,"jaw_1":0,"complexion_2":0,"mom":21,"helmet_2":-1,"bracelets_2":0,"sun_1":0,"bodyb_2":0,"eye_squint":0,"moles_2":0,"bodyb_4":0,"watches_1":-1,"glasses_1":5,"eyebrows_2":0,"chin_4":0,"nose_6":0,"decals_2":0,"blush_2":0,"lipstick_4":0,"sun_2":0,"chin_1":0,"hair_color_1":27,"shoes_1":40,"eyebrows_1":0,"bodyb_3":-1,"lipstick_2":0,"moles_1":0,"tshirt_1":310,"pants_2":2,"bags_1":0,"jaw_2":0,"decals_1":0,"eyebrows_3":0,"nose_2":0,"blush_1":0,"torso_2":3,"ears_1":-1,"age_1":0,"tshirt_2":1,"blemishes_2":0,"eyebrows_5":0,"bags_2":0,"chest_1":0,"makeup_4":0,"beard_4":0,"chin_3":0,"lipstick_3":0}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":0,"chin_4":-3,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":20,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":14,"torso_2":3,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":366,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":74,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":459,"neck_thickness":-10}', '{}', '[{"model":"inventoryManagement","status":false},{"model":"vehiclesManagement","status":true},{"model":"clothingManagement","status":true},{"model":"divisionManagement","status":true},{"model":"boss","status":true}]', '[{"status":true,"label":"Urus"},{"status":true,"label":"sunsetpdd"},{"status":true,"label":"sunsetfbi"}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"radio"},{"status":true,"name":"id_card"}]'),
	(201, 'justice', 7, 'manager', 'RegionalJustice', 3200, '{"eye_squint":0,"face_1":0,"chin_3":0,"chin_2":0,"moles_2":0,"tshirt_2":0,"blush_1":0,"bodyb_2":0,"lipstick_4":0,"blemishes_2":0,"hair_1":554,"bodyb_1":-1,"eyebrows_5":2,"decals_2":0,"blush_2":0,"ears_2":-1,"beard_4":0,"complexion_1":0,"makeup_1":0,"nose_5":0,"bags_2":0,"lip_thickness":2,"dad":43,"eyebrows_1":29,"chest_1":0,"eyebrows_2":10,"ears_1":-1,"blemishes_1":0,"jaw_2":3,"cheeks_1":0,"hair_color_2":0,"bags_1":0,"glasses_2":0,"nose_1":0,"neck_thickness":10,"cheeks_3":0,"cheeks_2":0,"skin_opacity":0.3,"nose_3":3,"chain_2":14,"sex":0,"moles_1":0,"sun_2":0,"bodyb_3":-1,"eyebrows_4":0,"helmet_1":-1,"bproof_2":0,"blush_3":0,"age_2":5,"chain_1":28,"shoes_2":4,"lipstick_1":0,"hair_2":0,"mom":31,"bracelets_2":0,"glasses_1":5,"skin_md_weight":50,"hair_color_1":0,"chest_2":0,"eyebrows_3":0,"beard_3":0,"torso_2":5,"chin_4":0,"helmet_2":0,"chest_3":0,"nose_4":0,"nose_6":0,"pants_2":6,"skin_color":0,"skin":12,"tshirt_1":31,"arms":4,"complexion_2":0,"skin_mom":21,"watches_1":-1,"sun_1":0,"beard_2":10,"makeup_2":0,"makeup_3":0,"jaw_1":0,"bodyb_4":0,"nose_2":0,"lipstick_3":0,"eye_color":3,"pants_1":24,"arms_2":0,"decals_1":0,"face_md_weight":50,"eyebrows_6":-2,"makeup_4":0,"skin_dad":0,"beard_1":11,"age_1":0,"watches_2":-1,"bracelets_1":-1,"chin_1":3,"lipstick_2":0,"shoes_1":104,"face_3":5,"mask_2":2,"face_2":21,"mask_1":0,"bproof_1":0,"torso_1":294}', '{"nose_1":0,"shoes_2":9,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"cheeks_2":0,"mask_1":0,"blemishes_1":0,"hair_color_2":0,"lipstick_1":0,"bproof_2":0,"torso_1":1211,"beard_3":27,"lip_thickness":0,"chain_1":380,"makeup_3":0,"makeup_1":0,"pants_1":52,"eyebrows_6":0,"hair_2":0,"chest_2":0,"eye_color":0,"neck_thickness":10,"bproof_1":0,"blush_3":0,"beard_1":11,"bracelets_1":-1,"glasses_2":0,"arms_2":0,"face_md_weight":50,"cheeks_3":0,"hair_1":19,"arms":22,"beard_2":10,"nose_5":0,"face_3":5,"helmet_1":-1,"mask_2":0,"watches_2":-1,"chain_2":0,"ears_2":-1,"face_2":21,"nose_4":0,"eyebrows_4":0,"nose_3":0,"age_2":0,"face_1":0,"chin_2":0,"sex":0,"skin":12,"dad":0,"makeup_2":0,"skin_md_weight":50,"cheeks_1":0,"jaw_1":0,"complexion_2":0,"mom":21,"helmet_2":0,"bracelets_2":0,"sun_1":0,"bodyb_2":0,"eye_squint":0,"moles_2":0,"bodyb_4":0,"watches_1":-1,"glasses_1":5,"eyebrows_2":0,"chin_4":0,"nose_6":0,"decals_2":0,"blush_2":0,"lipstick_4":0,"sun_2":0,"chin_1":0,"hair_color_1":27,"shoes_1":40,"eyebrows_1":0,"bodyb_3":-1,"lipstick_2":0,"moles_1":0,"tshirt_1":310,"pants_2":2,"bags_1":0,"jaw_2":0,"decals_1":0,"eyebrows_3":0,"nose_2":0,"blush_1":0,"torso_2":12,"ears_1":-1,"age_1":0,"tshirt_2":1,"blemishes_2":0,"eyebrows_5":0,"bags_2":0,"chest_1":0,"makeup_4":0,"beard_4":0,"chin_3":0,"lipstick_3":0}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":5,"chin_4":-3,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":-1,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":19,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":786,"torso_2":0,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":333,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":-1,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":459,"neck_thickness":-10}', '{}', '[{"model":"boss","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"clothingManagement","status":true},{"model":"divisionManagement","status":true}]', '[{"status":true,"label":"Urus"},{"status":true,"label":"sunsetpdd"},{"status":true,"label":"sunsetfbi"},{"status":true,"label":"cadil"}]', '[]', '[{"status":true,"name":"radio"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"id_card"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"}]'),
	(202, 'justice', 8, 'staff', '--------', 3500, '{"chin_2":0,"eye_squint":0,"nose_3":7,"eyebrows_5":-2,"arms":4,"skin_dad":0,"arms_2":0,"beard_3":1,"watches_1":-1,"chest_2":0,"lip_thickness":5,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":44,"skin":12,"blush_3":0,"bproof_2":0,"sun_2":0,"mask_2":0,"pants_1":52,"cheeks_1":0,"skin_mom":21,"sun_1":0,"age_1":14,"face_2":21,"dad":0,"complexion_1":0,"skin_opacity":0.3,"hair_1":55,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"bodyb_1":-1,"mom":0,"eye_color":0,"pants_2":2,"chest_1":0,"age_2":1,"nose_6":-8,"hair_color_1":26,"face_1":0,"ears_2":-1,"hair_color_2":1,"decals_1":0,"makeup_1":0,"glasses_1":5,"eyebrows_4":0,"eyebrows_6":-6,"face_md_weight":54,"moles_2":0,"shoes_1":10,"blush_2":0,"torso_1":403,"bracelets_1":-1,"nose_1":-5,"skin_color":0,"helmet_1":-1,"bracelets_2":0,"glasses_2":4,"eyebrows_2":0,"beard_4":0,"lipstick_1":0,"chain_1":115,"beard_1":18,"nose_5":0,"nose_2":-4,"chin_1":0,"nose_4":3,"bproof_1":0,"chain_2":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"chin_3":0,"lipstick_3":0,"jaw_1":0,"makeup_2":0,"chest_3":0,"makeup_3":0,"bags_1":0,"jaw_2":0,"makeup_4":0,"watches_2":-1,"helmet_2":-1,"torso_2":0,"complexion_2":0,"bags_2":0,"tshirt_1":60,"face_3":5,"hair_2":0,"bodyb_2":0,"blush_1":0,"neck_thickness":0,"blemishes_2":0,"decals_2":0,"beard_2":"6","ears_1":-1,"lipstick_2":0,"lipstick_4":0,"mask_1":0,"moles_1":0,"shoes_2":0,"cheeks_3":0,"eyebrows_3":0}', '{"glasses_2":0,"bodyb_3":-1,"bodyb_2":0,"makeup_2":0,"chain_1":380,"bags_2":0,"neck_thickness":10,"blemishes_2":0,"moles_1":0,"face_2":21,"watches_1":-1,"eye_squint":0,"ears_2":-1,"blemishes_1":0,"blush_3":0,"bracelets_2":0,"lip_thickness":0,"arms_2":0,"bproof_2":1,"skin":12,"eyebrows_4":0,"complexion_2":0,"hair_color_1":27,"sun_1":0,"chin_3":0,"decals_1":0,"hair_color_2":0,"moles_2":0,"hair_2":0,"skin_md_weight":50,"eyebrows_1":0,"lipstick_3":0,"eye_color":0,"eyebrows_3":0,"chain_2":0,"shoes_1":62,"torso_1":1227,"chin_1":0,"jaw_1":0,"jaw_2":0,"age_2":0,"mom":21,"lipstick_2":0,"cheeks_1":0,"beard_4":0,"eyebrows_6":0,"chest_2":0,"tshirt_1":318,"chin_2":0,"nose_5":0,"glasses_1":15,"face_1":0,"eyebrows_5":0,"watches_2":-1,"cheeks_3":0,"eyebrows_2":0,"nose_1":0,"helmet_2":1,"complexion_1":0,"hair_1":19,"face_3":5,"blush_2":0,"beard_1":11,"makeup_3":0,"age_1":0,"beard_3":27,"pants_1":130,"chin_4":0,"mask_1":0,"torso_2":4,"dad":0,"bracelets_1":-1,"ears_1":-1,"arms":30,"mask_2":2,"shoes_2":0,"bproof_1":188,"blush_1":0,"makeup_1":0,"bodyb_1":-1,"decals_2":0,"pants_2":3,"nose_2":0,"chest_3":0,"helmet_1":142,"nose_4":0,"makeup_4":0,"cheeks_2":0,"sex":0,"bodyb_4":0,"chest_1":0,"nose_3":0,"nose_6":0,"beard_2":10,"lipstick_4":0,"bags_1":0,"tshirt_2":0,"face_md_weight":50,"lipstick_1":0,"sun_2":0}', '{"mask_2":2,"bags_1":0,"eyebrows_1":0,"skin_md_weight":45,"ears_1":-1,"age_2":0,"blush_1":3,"helmet_2":-1,"skin":12,"bodyb_4":0,"watches_2":-1,"eyebrows_3":3,"tshirt_2":0,"chin_4":-3,"eyebrows_5":0,"ears_2":-1,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":2,"face_3":6,"beard_3":0,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":2,"moles_1":0,"eyebrows_6":0,"arms":19,"hair_1":545,"eyebrows_4":3,"mask_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":253,"hair_2":0,"tshirt_1":14,"torso_2":4,"lipstick_4":0,"chain_2":0,"bproof_2":0,"cheeks_3":0,"makeup_2":"10","bodyb_2":0,"lip_thickness":0,"makeup_1":1,"helmet_1":-1,"eye_squint":0,"makeup_3":2,"torso_1":366,"beard_2":0,"nose_4":0,"mom":21,"cheeks_2":0,"arms_2":0,"sex":1,"hair_color_2":3,"nose_6":0,"lipstick_3":35,"bags_2":0,"decals_1":0,"moles_2":0,"chest_2":0,"chin_2":3,"bproof_1":0,"face_md_weight":0,"chest_1":0,"sun_2":0,"pants_2":3,"bracelets_2":0,"blemishes_2":0,"complexion_2":0,"sun_1":0,"shoes_1":421,"bodyb_3":-1,"beard_1":2,"bracelets_1":-1,"glasses_1":74,"nose_1":-10,"jaw_1":-1,"blush_2":10,"age_1":0,"blush_3":0,"nose_3":0,"shoes_2":0,"hair_color_1":4,"decals_2":0,"chin_3":-10,"complexion_1":0,"makeup_4":7,"beard_4":0,"chest_3":0,"lipstick_2":10,"nose_5":0,"chain_1":460,"neck_thickness":-10}', '{}', '[{"status":true,"model":"boss"},{"status":false,"model":"clothingManagement"},{"status":false,"model":"divisionManagement"},{"status":true,"model":"inventoryManagement"},{"status":false,"model":"heliManagement"},{"status":true,"model":"vehiclesManagement"}]', '[{"label":"Urus","status":true},{"label":"cadil","status":true},{"label":"sunsetpdd","status":true},{"label":"sunsetfbi","status":true},{"label":"fchal","status":true},{"status":true,"label":"FCahl2"},{"status":true,"label":"vvpi"},{"status":true,"label":"Ford GT"},{"status":true,"label":"BMW"},{"status":true,"label":"Charger"}]', '[]', '[{"name":"id_card","status":true},{"name":"radio","status":true},{"name":"weapon_combatpistol","status":true},{"name":"sandwitch","status":true},{"name":"cocacola","status":true},{"name":"medikit","status":true},{"name":"weapon_knife","status":true},{"name":"weapon_pistol","status":true},{"name":"phone","status":true}]'),
	(203, 'justice', 9, 'specsta', 'Goverment', 3800, '{"chin_2":0,"eye_squint":0,"nose_3":7,"eyebrows_5":-2,"arms":4,"skin_dad":0,"arms_2":0,"beard_3":1,"watches_1":-1,"chest_2":0,"lip_thickness":5,"eyebrows_1":0,"cheeks_2":0,"skin_md_weight":44,"skin":12,"blush_3":0,"bproof_2":0,"sun_2":0,"mask_2":0,"pants_1":540,"cheeks_1":0,"skin_mom":21,"sun_1":0,"age_1":14,"face_2":21,"dad":0,"complexion_1":0,"skin_opacity":0.3,"hair_1":55,"tshirt_2":0,"bodyb_4":0,"chin_4":0,"bodyb_1":-1,"mom":0,"eye_color":0,"pants_2":3,"chest_1":0,"age_2":1,"nose_6":-8,"hair_color_1":26,"face_1":0,"ears_2":0,"hair_color_2":1,"decals_1":0,"makeup_1":0,"glasses_1":8,"eyebrows_4":0,"eyebrows_6":-6,"face_md_weight":54,"moles_2":0,"shoes_1":56,"blush_2":0,"torso_1":99,"bracelets_1":-1,"nose_1":-5,"skin_color":0,"helmet_1":-1,"bracelets_2":0,"glasses_2":6,"eyebrows_2":0,"beard_4":0,"lipstick_1":0,"chain_1":361,"beard_1":18,"nose_5":0,"nose_2":-4,"chin_1":0,"nose_4":3,"bproof_1":0,"chain_2":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"chin_3":0,"lipstick_3":0,"jaw_1":0,"makeup_2":0,"chest_3":0,"makeup_3":0,"bags_1":0,"jaw_2":0,"makeup_4":0,"watches_2":-1,"helmet_2":0,"torso_2":0,"complexion_2":0,"bags_2":0,"tshirt_1":60,"face_3":5,"hair_2":0,"bodyb_2":0,"blush_1":0,"neck_thickness":0,"blemishes_2":0,"decals_2":0,"beard_2":"6","ears_1":0,"lipstick_2":0,"lipstick_4":0,"mask_1":357,"moles_1":0,"shoes_2":0,"cheeks_3":0,"eyebrows_3":0}', '{"nose_1":0,"shoes_2":0,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"cheeks_2":0,"mask_1":0,"blemishes_1":0,"hair_color_2":0,"lipstick_1":0,"bproof_2":2,"torso_1":0,"beard_3":27,"lip_thickness":0,"chain_1":380,"makeup_3":0,"makeup_1":0,"pants_1":130,"eyebrows_6":0,"hair_2":0,"chest_2":0,"eye_color":0,"neck_thickness":10,"bproof_1":188,"blush_3":0,"beard_1":11,"bracelets_1":-1,"glasses_2":0,"arms_2":0,"face_md_weight":50,"cheeks_3":0,"hair_1":19,"arms":30,"beard_2":10,"nose_5":0,"face_3":5,"helmet_1":-1,"mask_2":0,"watches_2":-1,"chain_2":0,"ears_2":-1,"face_2":21,"nose_4":0,"eyebrows_4":0,"nose_3":0,"age_2":0,"face_1":0,"chin_2":0,"sex":0,"skin":12,"dad":0,"makeup_2":0,"skin_md_weight":50,"cheeks_1":0,"jaw_1":0,"complexion_2":0,"mom":21,"helmet_2":-1,"bracelets_2":0,"sun_1":0,"bodyb_2":0,"eye_squint":0,"moles_2":0,"bodyb_4":0,"watches_1":-1,"glasses_1":5,"eyebrows_2":0,"chin_4":0,"nose_6":0,"decals_2":0,"blush_2":0,"lipstick_4":0,"sun_2":0,"chin_1":0,"hair_color_1":27,"shoes_1":60,"eyebrows_1":0,"bodyb_3":-1,"lipstick_2":0,"moles_1":0,"tshirt_1":15,"pants_2":1,"bags_1":0,"jaw_2":0,"decals_1":0,"eyebrows_3":0,"nose_2":0,"blush_1":0,"torso_2":2,"ears_1":-1,"age_1":0,"tshirt_2":0,"blemishes_2":0,"eyebrows_5":0,"bags_2":0,"chest_1":0,"makeup_4":0,"beard_4":0,"chin_3":0,"lipstick_3":0}', '{"blemishes_1":0,"helmet_1":-1,"beard_1":2,"bproof_1":0,"sex":1,"bodyb_2":0,"helmet_2":-1,"mask_2":2,"neck_thickness":-10,"chest_3":0,"nose_4":0,"eyebrows_5":0,"ears_1":-1,"sun_1":0,"hair_color_1":4,"nose_2":0,"makeup_3":2,"face_3":6,"makeup_4":7,"eyebrows_2":10,"beard_3":0,"chain_2":0,"bodyb_4":0,"pants_2":3,"cheeks_1":0,"nose_5":0,"sun_2":0,"cheeks_2":0,"makeup_1":1,"ears_2":-1,"age_2":0,"moles_1":0,"eyebrows_4":3,"moles_2":0,"pants_1":253,"decals_2":0,"bracelets_1":-1,"chest_1":0,"decals_1":0,"skin":12,"lipstick_4":0,"hair_color_2":3,"arms_2":0,"bproof_2":0,"chin_1":0,"lip_thickness":0,"lipstick_3":35,"age_1":0,"watches_2":-1,"mask_1":0,"bracelets_2":0,"mom":21,"blush_1":3,"bodyb_1":-1,"face_2":21,"chin_3":-10,"chin_4":-3,"jaw_2":2,"cheeks_3":0,"blemishes_2":0,"shoes_2":0,"eyebrows_1":0,"eyebrows_3":3,"chin_2":3,"nose_1":-10,"tshirt_1":77,"eye_squint":0,"beard_2":0,"bags_2":0,"hair_1":545,"beard_4":0,"chest_2":0,"nose_3":0,"makeup_2":"10","eye_color":2,"blush_3":0,"face_md_weight":0,"dad":0,"lipstick_1":0,"arms":49,"blush_2":10,"nose_6":0,"skin_md_weight":45,"glasses_2":-1,"bodyb_3":-1,"glasses_1":-1,"bags_1":0,"tshirt_2":3,"eyebrows_6":0,"complexion_2":0,"torso_1":305,"hair_2":0,"face_1":0,"complexion_1":0,"chain_1":461,"shoes_1":6,"lipstick_2":10,"jaw_1":-1,"torso_2":0,"watches_1":-1}', '{}', '[{"model":"boss","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"divisionManagement","status":true},{"model":"clothingManagement","status":true}]', '[{"label":"sunsetpdd","status":true},{"label":"sunsetfbi","status":true},{"label":"fchal","status":true},{"label":"cadil","status":true},{"status":true,"label":"BMW"},{"status":true,"label":"Urus"},{"status":true,"label":"FCahl2"},{"status":true,"label":"vvpi"},{"status":true,"label":"Charger"},{"status":true,"label":"Ford GT"}]', '[]', '[{"status":true,"name":"radio"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"id_card"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"}]'),
	(204, 'justice', 10, 'attadv', 'Attorney Advisor', 4000, '{}', '{}', '{"makeup_3":2,"makeup_1":1,"beard_3":0,"shoes_1":421,"lipstick_3":35,"sex":1,"nose_4":0,"sun_1":0,"neck_thickness":-10,"watches_2":-1,"glasses_2":0,"eyebrows_3":3,"blemishes_1":0,"bracelets_1":-1,"bags_1":0,"torso_1":366,"face_3":6,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":-1,"hair_color_2":3,"bproof_2":0,"arms":49,"eyebrows_4":3,"bodyb_4":0,"dad":0,"chin_4":-3,"decals_1":311,"decals_2":0,"tshirt_1":14,"blemishes_2":0,"age_1":0,"lip_thickness":0,"complexion_1":11,"bracelets_2":0,"lipstick_2":10,"chest_1":0,"ears_2":0,"blush_1":3,"nose_6":0,"eyebrows_5":0,"beard_2":0,"cheeks_1":0,"lipstick_4":0,"pants_1":253,"blush_2":10,"skin_md_weight":45,"mask_1":0,"hair_2":0,"age_2":0,"chest_3":0,"nose_1":-10,"lipstick_1":0,"face_md_weight":0,"eye_color":2,"eyebrows_2":10,"chest_2":0,"blush_3":1,"mask_2":2,"hair_color_1":4,"mom":21,"sun_2":0,"jaw_2":2,"eyebrows_1":0,"chin_2":3,"torso_2":5,"helmet_1":-1,"eyebrows_6":0,"chain_1":463,"tshirt_2":0,"jaw_1":-1,"arms_2":0,"bproof_1":0,"glasses_1":74,"pants_2":3,"eye_squint":0,"watches_1":-1,"hair_1":545,"chain_2":0,"face_2":21,"ears_1":23,"helmet_2":-1,"beard_1":0,"bodyb_2":0,"skin":12,"bags_2":0,"moles_1":0,"nose_3":0,"cheeks_3":-2,"makeup_2":"10","beard_4":0,"makeup_4":7,"nose_5":0,"moles_2":0,"complexion_2":10,"cheeks_2":0,"chin_1":1,"shoes_2":0,"chin_3":-10}', '{"makeup_3":2,"makeup_1":1,"beard_3":0,"shoes_1":421,"lipstick_3":35,"sex":1,"nose_4":0,"sun_1":0,"neck_thickness":-10,"watches_2":-1,"glasses_2":0,"eyebrows_3":3,"blemishes_1":0,"bracelets_1":-1,"bags_1":0,"torso_1":366,"face_3":6,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":-1,"hair_color_2":3,"bproof_2":0,"arms":49,"eyebrows_4":3,"bodyb_4":0,"dad":0,"chin_4":-3,"decals_1":311,"decals_2":0,"tshirt_1":14,"blemishes_2":0,"age_1":0,"lip_thickness":0,"complexion_1":11,"bracelets_2":0,"lipstick_2":10,"chest_1":0,"ears_2":0,"blush_1":3,"nose_6":0,"eyebrows_5":0,"beard_2":0,"cheeks_1":0,"lipstick_4":0,"pants_1":253,"blush_2":10,"skin_md_weight":45,"mask_1":0,"hair_2":0,"age_2":0,"chest_3":0,"nose_1":-10,"lipstick_1":0,"face_md_weight":0,"eye_color":2,"eyebrows_2":10,"chest_2":0,"blush_3":1,"mask_2":0,"hair_color_1":4,"mom":21,"sun_2":0,"jaw_2":2,"eyebrows_1":0,"chin_2":3,"torso_2":9,"helmet_1":-1,"eyebrows_6":0,"chain_1":463,"tshirt_2":0,"jaw_1":-1,"arms_2":0,"bproof_1":0,"glasses_1":74,"pants_2":3,"eye_squint":0,"watches_1":-1,"hair_1":545,"chain_2":0,"face_2":21,"ears_1":23,"helmet_2":0,"beard_1":0,"bodyb_2":0,"skin":12,"bags_2":0,"moles_1":0,"nose_3":0,"cheeks_3":-2,"makeup_2":"10","beard_4":0,"makeup_4":7,"nose_5":0,"moles_2":0,"complexion_2":10,"cheeks_2":0,"chin_1":1,"shoes_2":0,"chin_3":-10}', '[{"status":true,"model":"boss"},{"status":true,"model":"divisionManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"clothingManagement"}]', '[{"label":"Urus","status":true},{"label":"cadil","status":true},{"label":"Charger","status":true},{"label":"sunsetpdd","status":true},{"label":"sunsetfbi","status":true},{"label":"fchal","status":true},{"label":"BMW","status":true},{"label":"Ford GT","status":true},{"status":true,"label":"vvpi"},{"status":true,"label":"FCahl2"}]', '[]', '[{"name":"id_card","status":true},{"name":"weapon_combatpistol","status":true},{"name":"medikit","status":true},{"name":"weapon_knife","status":true},{"name":"weapon_pistol","status":true},{"name":"radio","status":true},{"name":"phone","status":true},{"name":"sandwitch","status":true},{"name":"cocacola","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true}]'),
	(205, 'justice', 11, 'assiatt', 'Assistant Attorney', 4200, '{"bags_2":0,"nose_2":0,"moles_2":0,"skin_color":0,"pants_1":49,"neck_thickness":0,"complexion_2":0,"bproof_2":0,"beard_2":10,"skin_opacity":0.3,"arms":4,"age_1":0,"sex":0,"torso_1":27,"mask_2":2,"chest_2":0,"blemishes_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":0,"hair_2":0,"ears_2":-1,"moles_1":0,"hair_color_2":27,"eyebrows_1":30,"nose_5":0,"tshirt_1":31,"jaw_2":0,"chin_2":1,"chin_3":0,"lip_thickness":0,"age_2":0,"bodyb_4":0,"makeup_2":0,"glasses_2":-1,"face_2":21,"face_1":0,"blush_1":0,"sun_2":0,"tshirt_2":0,"shoes_1":10,"dad":0,"bproof_1":0,"makeup_4":0,"mask_1":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":0,"eyebrows_3":0,"beard_3":0,"bags_1":0,"eye_color":3,"makeup_3":0,"jaw_1":0,"face_3":5,"watches_2":-1,"nose_3":5,"mom":0,"beard_4":0,"nose_4":5,"chain_1":115,"lipstick_2":0,"glasses_1":-1,"lipstick_4":0,"bodyb_1":-1,"blush_2":0,"skin_md_weight":45,"complexion_1":0,"cheeks_2":0,"sun_1":0,"chin_1":2,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":-1,"face_md_weight":50,"helmet_2":-1,"bracelets_2":0,"nose_6":0,"lipstick_1":0,"eye_squint":0,"skin_dad":0,"torso_2":1,"chain_2":1,"beard_1":11,"arms_2":0,"hair_color_1":26,"decals_1":0,"hair_1":175,"lipstick_3":0,"chin_4":0,"nose_1":-10,"bodyb_2":0,"pants_2":1,"skin":12,"bracelets_1":-1,"ears_1":-1,"decals_2":0,"chest_1":0,"watches_1":-1}', '{}', '{"makeup_3":2,"complexion_2":10,"beard_3":0,"shoes_1":421,"lipstick_3":35,"sex":1,"nose_4":10,"sun_1":0,"neck_thickness":-10,"blush_2":10,"glasses_2":0,"glasses_1":74,"blemishes_1":0,"arms_2":0,"bags_1":0,"torso_1":366,"face_3":6,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":0,"lipstick_2":0,"bproof_2":0,"arms":54,"eyebrows_4":3,"chain_1":463,"dad":0,"chin_4":-3,"decals_1":0,"decals_2":0,"complexion_1":11,"skin":12,"age_1":0,"jaw_1":-1,"chin_2":3,"bracelets_2":0,"shoes_2":0,"chest_1":0,"eyebrows_3":3,"eyebrows_1":0,"eyebrows_5":0,"eyebrows_6":0,"nose_6":0,"cheeks_1":0,"lipstick_4":35,"hair_2":0,"skin_md_weight":45,"mom":21,"chin_1":1,"torso_2":16,"makeup_1":1,"chest_3":0,"nose_1":-8,"lipstick_1":0,"ears_2":0,"eye_color":3,"eyebrows_2":10,"nose_3":10,"face_md_weight":0,"mask_2":2,"hair_color_1":3,"chest_2":0,"sun_2":0,"jaw_2":2,"age_2":0,"beard_2":0,"pants_2":3,"helmet_1":-1,"blemishes_2":0,"cheeks_3":-2,"tshirt_2":0,"bproof_1":0,"blush_3":0,"bags_2":0,"bodyb_4":0,"hair_color_2":3,"face_2":21,"mask_1":0,"beard_4":0,"chain_2":0,"nose_5":-1,"ears_1":23,"helmet_2":-1,"beard_1":0,"bodyb_2":0,"hair_1":545,"tshirt_1":14,"moles_1":0,"watches_1":0,"pants_1":253,"makeup_2":"10","moles_2":0,"makeup_4":7,"blush_1":0,"lip_thickness":0,"eye_squint":0,"cheeks_2":0,"bracelets_1":-1,"watches_2":0,"chin_3":-10}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"divisionManagement"}]', '[{"label":"cadil","status":true},{"label":"BMW","status":true},{"label":"Urus","status":true},{"label":"sunsetpdd","status":true},{"label":"sunsetfbi","status":true},{"label":"fchal","status":true},{"label":"Charger","status":true},{"label":"Ford GT","status":true},{"status":true,"label":"FCahl2"},{"status":true,"label":"vvpi"}]', '[]', '[{"status":true,"name":"radio"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"id_card"},{"status":true,"name":"medikit"},{"status":true,"name":"phone"},{"status":true,"name":"handcuff"},{"status":true,"name":"cocacola"},{"status":true,"name":"weapon_knife"},{"status":true,"name":"carkey"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"weapon_carbinerifle"}]'),
	(206, 'justice', 12, 'depatt', 'Deputy Attorney', 4500, '{"bags_2":0,"nose_2":0,"moles_2":0,"skin_color":0,"pants_1":20,"neck_thickness":0,"complexion_2":0,"bproof_2":0,"beard_2":10,"skin_opacity":0.3,"arms":12,"age_1":0,"sex":0,"torso_1":20,"mask_2":2,"chest_2":0,"blemishes_2":0,"chest_3":0,"bodyb_3":-1,"eyebrows_4":0,"cheeks_1":0,"blush_3":0,"makeup_1":0,"shoes_2":1,"hair_2":0,"ears_2":0,"moles_1":0,"hair_color_2":27,"eyebrows_1":30,"nose_5":0,"tshirt_1":31,"jaw_2":0,"chin_2":1,"chin_3":0,"lip_thickness":0,"age_2":0,"bodyb_4":0,"makeup_2":0,"glasses_2":9,"face_2":21,"face_1":0,"blush_1":0,"sun_2":0,"tshirt_2":0,"shoes_1":104,"dad":0,"bproof_1":0,"makeup_4":0,"mask_1":0,"eyebrows_2":10,"skin_mom":21,"helmet_1":-1,"eyebrows_5":0,"eyebrows_3":0,"beard_3":0,"bags_1":0,"eye_color":3,"makeup_3":0,"jaw_1":0,"face_3":5,"watches_2":-1,"nose_3":5,"mom":0,"beard_4":0,"nose_4":5,"chain_1":38,"lipstick_2":0,"glasses_1":5,"lipstick_4":0,"bodyb_1":-1,"blush_2":0,"skin_md_weight":45,"complexion_1":0,"cheeks_2":0,"sun_1":0,"chin_1":2,"blemishes_1":0,"cheeks_3":0,"eyebrows_6":-1,"face_md_weight":50,"helmet_2":-1,"bracelets_2":0,"nose_6":0,"lipstick_1":0,"eye_squint":0,"skin_dad":0,"torso_2":2,"chain_2":0,"beard_1":11,"arms_2":0,"hair_color_1":26,"decals_1":0,"hair_1":175,"lipstick_3":0,"chin_4":0,"nose_1":-10,"bodyb_2":0,"pants_2":2,"skin":12,"bracelets_1":-1,"ears_1":-1,"decals_2":0,"chest_1":0,"watches_1":-1}', '{}', '{"makeup_3":2,"complexion_2":10,"beard_3":0,"shoes_1":421,"lipstick_3":35,"sex":1,"nose_4":10,"sun_1":0,"neck_thickness":-10,"blush_2":10,"glasses_2":0,"glasses_1":74,"blemishes_1":0,"arms_2":0,"bags_1":0,"torso_1":364,"face_3":6,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":0,"lipstick_2":0,"bproof_2":0,"arms":58,"eyebrows_4":3,"chain_1":463,"dad":0,"chin_4":-3,"decals_1":0,"decals_2":0,"complexion_1":11,"skin":12,"age_1":0,"jaw_1":-1,"chin_2":3,"bracelets_2":0,"shoes_2":0,"chest_1":0,"eyebrows_3":3,"eyebrows_1":0,"eyebrows_5":0,"eyebrows_6":0,"nose_6":0,"cheeks_1":0,"lipstick_4":35,"hair_2":0,"skin_md_weight":45,"mom":21,"chin_1":1,"torso_2":0,"makeup_1":1,"chest_3":0,"nose_1":-8,"lipstick_1":0,"ears_2":0,"eye_color":3,"eyebrows_2":10,"nose_3":10,"face_md_weight":0,"mask_2":2,"hair_color_1":3,"chest_2":0,"sun_2":0,"jaw_2":2,"age_2":0,"beard_2":0,"pants_2":3,"helmet_1":-1,"blemishes_2":0,"cheeks_3":-2,"tshirt_2":1,"bproof_1":0,"blush_3":0,"bags_2":0,"bodyb_4":0,"hair_color_2":3,"face_2":21,"mask_1":0,"beard_4":0,"chain_2":0,"nose_5":-1,"ears_1":23,"helmet_2":-1,"beard_1":0,"bodyb_2":0,"hair_1":545,"tshirt_1":59,"moles_1":0,"watches_1":0,"pants_1":253,"makeup_2":"10","moles_2":0,"makeup_4":7,"blush_1":0,"lip_thickness":0,"eye_squint":0,"cheeks_2":0,"bracelets_1":-1,"watches_2":0,"chin_3":-10}', '{"makeup_3":2,"complexion_2":10,"beard_3":0,"shoes_1":421,"lipstick_3":35,"sex":1,"nose_4":10,"sun_1":0,"neck_thickness":-10,"blush_2":10,"glasses_2":0,"glasses_1":74,"blemishes_1":0,"arms_2":0,"bags_1":0,"torso_1":366,"face_3":6,"nose_2":0,"bodyb_3":-1,"face_1":0,"bodyb_1":0,"lipstick_2":0,"bproof_2":0,"arms":49,"eyebrows_4":3,"chain_1":463,"dad":0,"chin_4":-3,"decals_1":0,"decals_2":0,"complexion_1":11,"skin":12,"age_1":0,"jaw_1":-1,"chin_2":3,"bracelets_2":0,"shoes_2":0,"chest_1":0,"eyebrows_3":3,"eyebrows_1":0,"eyebrows_5":0,"eyebrows_6":0,"nose_6":0,"cheeks_1":0,"lipstick_4":35,"hair_2":0,"skin_md_weight":45,"mom":21,"chin_1":1,"torso_2":5,"makeup_1":1,"chest_3":0,"nose_1":-8,"lipstick_1":0,"ears_2":0,"eye_color":3,"eyebrows_2":10,"nose_3":10,"face_md_weight":0,"mask_2":2,"hair_color_1":3,"chest_2":0,"sun_2":0,"jaw_2":2,"age_2":0,"beard_2":0,"pants_2":3,"helmet_1":-1,"blemishes_2":0,"cheeks_3":-2,"tshirt_2":0,"bproof_1":0,"blush_3":0,"bags_2":0,"bodyb_4":0,"hair_color_2":3,"face_2":21,"mask_1":0,"beard_4":0,"chain_2":0,"nose_5":-1,"ears_1":23,"helmet_2":-1,"beard_1":0,"bodyb_2":0,"hair_1":545,"tshirt_1":14,"moles_1":0,"watches_1":0,"pants_1":253,"makeup_2":"10","moles_2":0,"makeup_4":7,"blush_1":0,"lip_thickness":0,"eye_squint":0,"cheeks_2":0,"bracelets_1":-1,"watches_2":0,"chin_3":-10}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"divisionManagement","status":true}]', '[{"label":"cadil","status":true},{"label":"Urus","status":true},{"label":"sunsetpdd","status":true},{"label":"sunsetfbi","status":true},{"label":"fchal","status":true},{"label":"Charger","status":true},{"label":"Ford GT","status":true},{"label":"BMW","status":true},{"status":true,"label":"vvpi"},{"status":true,"label":"FCahl2"}]', '[]', '[{"name":"id_card","status":true},{"name":"radio","status":true},{"name":"weapon_combatpistol","status":true},{"name":"cocacola","status":true},{"name":"medikit","status":true},{"name":"phone","status":true},{"name":"handcuff","status":true},{"name":"weapon_carbinerifle","status":true},{"name":"weapon_knife","status":true},{"name":"bandage","status":true},{"name":"carkey","status":true},{"name":"weapon_stungun","status":true}]'),
	(207, 'justice', 13, 'attge', 'Prosecutor ', 4800, '{"chin_2":6,"complexion_2":0,"beard_3":0,"shoes_1":10,"lipstick_3":0,"sex":0,"nose_4":0,"sun_1":0,"neck_thickness":-1,"watches_2":-1,"glasses_2":0,"glasses_1":3,"blemishes_1":0,"bracelets_1":-1,"bags_1":0,"torso_1":348,"face_3":5,"nose_2":2,"bodyb_3":-1,"face_1":0,"bodyb_1":-1,"lipstick_2":0,"bproof_2":0,"arms":8,"bags_2":0,"bodyb_4":0,"dad":0,"chin_4":0,"decals_1":0,"decals_2":0,"nose_5":-3,"blemishes_2":0,"age_1":0,"eyebrows_4":0,"blush_2":0,"bracelets_2":0,"chest_3":0,"chest_1":0,"skin_md_weight":45,"chin_3":4,"mask_1":0,"eyebrows_5":-5,"nose_6":0,"cheeks_1":0,"lipstick_4":0,"arms_2":0,"skin":12,"mom":0,"chin_1":5,"hair_2":0,"blush_1":0,"eye_squint":0,"nose_1":-5,"lipstick_1":0,"face_md_weight":50,"eye_color":3,"eyebrows_2":9,"lip_thickness":0,"cheeks_3":0,"mask_2":0,"pants_2":0,"hair_1":135,"sun_2":0,"jaw_2":0,"eyebrows_1":12,"hair_color_2":1,"eyebrows_6":0,"helmet_1":-1,"moles_2":0,"chest_2":0,"tshirt_2":0,"chain_2":2,"chain_1":388,"age_2":0,"beard_2":10,"makeup_3":0,"tshirt_1":310,"hair_color_1":0,"beard_4":0,"pants_1":28,"watches_1":-1,"complexion_1":0,"helmet_2":0,"beard_1":11,"bproof_1":0,"makeup_2":0,"face_2":21,"moles_1":0,"bodyb_2":0,"ears_1":-1,"jaw_1":0,"nose_3":0,"makeup_4":0,"ears_2":-1,"torso_2":3,"shoes_2":0,"cheeks_2":0,"eyebrows_3":0,"makeup_1":0,"blush_3":0}', '{}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"divisionManagement","status":true}]', '[{"label":"cadil","status":true},{"label":"BMW","status":true},{"label":"Urus","status":true},{"label":"Charger","status":true},{"label":"Ford GT","status":true},{"label":"fchal","status":true},{"label":"sunsetfbi","status":true},{"label":"sunsetpdd","status":true},{"status":true,"label":"FCahl2"},{"status":true,"label":"vvpi"}]', '[]', '[{"name":"id_card","status":true},{"name":"radio","status":true},{"name":"medikit","status":true},{"name":"weapon_combatpistol","status":true},{"status":true,"name":"cocacola"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_knife"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"weapon_stungun"},{"status":true,"name":"handcuff"},{"status":true,"name":"bandage"}]'),
	(208, 'justice', 16, 'boss', 'Atorney General', 5000, '{"chin_2":0,"complexion_2":0,"beard_3":27,"shoes_1":201,"lipstick_3":0,"sex":0,"nose_4":0,"sun_1":0,"nose_3":0,"blush_1":0,"glasses_2":0,"glasses_1":5,"blemishes_1":0,"bracelets_1":-1,"bags_1":0,"torso_1":0,"face_3":5,"nose_2":0,"bodyb_3":-1,"chest_2":0,"bodyb_1":-1,"hair_color_2":0,"bproof_2":0,"arms":30,"eyebrows_4":0,"chain_1":387,"dad":0,"chin_4":0,"decals_1":0,"decals_2":0,"face_md_weight":50,"blemishes_2":0,"age_1":0,"arms_2":0,"chest_3":0,"bracelets_2":0,"blush_2":0,"chest_1":0,"mask_2":11,"watches_2":-1,"pants_1":540,"eyebrows_5":0,"beard_2":10,"cheeks_1":0,"lipstick_4":0,"mom":21,"chain_2":7,"skin_md_weight":50,"chin_1":0,"hair_2":0,"hair_1":19,"eye_squint":0,"nose_1":0,"lipstick_1":0,"ears_2":0,"eye_color":0,"eyebrows_2":0,"watches_1":-1,"cheeks_3":0,"shoes_2":0,"pants_2":3,"mask_1":349,"sun_2":0,"jaw_2":0,"age_2":0,"nose_6":0,"torso_2":2,"helmet_1":-1,"moles_2":0,"jaw_1":0,"tshirt_1":310,"eyebrows_1":0,"tshirt_2":1,"makeup_1":0,"bodyb_4":0,"chin_3":0,"bags_2":0,"bproof_1":0,"beard_4":0,"lip_thickness":0,"face_2":21,"ears_1":0,"helmet_2":-1,"beard_1":11,"bodyb_2":0,"skin":12,"eyebrows_3":0,"moles_1":0,"nose_5":0,"neck_thickness":10,"makeup_2":0,"complexion_1":0,"makeup_4":0,"lipstick_2":0,"face_1":0,"eyebrows_6":0,"cheeks_2":0,"hair_color_1":27,"makeup_3":0,"blush_3":0}', '{}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"divisionManagement","status":true}]', '[{"label":"cadil","status":true},{"label":"BMW","status":true},{"label":"Urus","status":true},{"label":"Ford GT","status":true},{"label":"Charger","status":true},{"label":"sunsetpdd","status":true},{"label":"sunsetfbi","status":true},{"label":"fchal","status":true},{"status":true,"label":"FCahl2"},{"status":true,"label":"vvpi"}]', '[]', '[{"name":"id_card","status":true},{"name":"weapon_combatpistol","status":true},{"name":"radio","status":true},{"name":"medikit","status":true},{"name":"handcuff","status":true},{"status":true,"name":"weapon_pistol"},{"status":true,"name":"cocacola"},{"status":true,"name":"phone"},{"status":true,"name":"weapon_knife"},{"status":true,"name":"carkey"}]'),
	(209, 'offjustice', 1, 'blacklist', 'Black List', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(210, 'offjustice', 2, 'ncomer', 'Newcomer', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(211, 'offjustice', 3, 'intern', 'Intern', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(212, 'offjustice', 4, 'caofficer', 'Case Officer', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(213, 'offjustice', 5, 'juassi', 'Junior Assistant', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(214, 'offjustice', 6, 'super', 'Supervisor', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(215, 'offjustice', 7, 'manager', 'Manager', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(216, 'offjustice', 8, 'staff', 'Staff', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(217, 'offjustice', 9, 'specsta', 'Specialist Staff', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(218, 'offjustice', 10, 'attadv', 'Attorney Advisor', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(219, 'offjustice', 11, 'assiatt', 'Assistant Attorney', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(220, 'offjustice', 12, 'depatt', 'Deputy Attorney', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(221, 'offjustice', 13, 'attge', 'Attorney General', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(222, 'offjustice', 16, 'boss', 'Chief of Justice', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(225, 'mechanic', 1, 'shagerd', 'Trainee', 2000, '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":0,"decals_2":0,"beard_2":0,"pants_1":130,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":0,"bproof_1":0,"moles_2":0,"moles_1":0,"jaw_2":0,"makeup_2":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"torso_1":1231,"nose_5":0,"decals_1":0,"eyebrows_6":0,"chain_2":1,"nose_2":0,"bags_1":0,"chin_4":0,"hair_color_1":28,"hair_color_2":28,"eye_color":0,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"torso_2":18,"shoes_2":0,"complexion_1":0,"eyebrows_2":10,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"face_md_weight":50,"blush_3":0,"lipstick_4":0,"tshirt_2":1,"glasses_1":5,"mom":31,"helmet_1":-1,"bodyb_3":-1,"mask_2":2,"eyebrows_3":0,"age_2":0,"chest_2":0,"eyebrows_4":0,"chain_1":122,"bags_2":0,"makeup_1":0,"shoes_1":72,"bracelets_2":0,"face_2":21,"ears_1":2,"arms":19,"beard_3":0,"tshirt_1":327,"sun_2":0,"hair_2":0,"glasses_2":5,"eyebrows_1":30,"eye_squint":0,"nose_4":0,"nose_1":0,"chest_3":0,"chin_2":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"makeup_4":0,"pants_2":1,"blemishes_1":0,"eyebrows_5":0,"ears_2":0,"hair_1":174,"lipstick_1":0,"cheeks_1":0,"sun_1":0,"cheeks_2":0,"bodyb_1":-1,"skin_md_weight":50,"age_1":0,"jaw_1":0,"beard_1":0,"skin":12}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(226, 'mechanic', 2, 'fixer', 'Fixer', 2000, '{"mask_2":2,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":-1,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":1,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":3,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":0,"arms":19,"hair_1":174,"eyebrows_4":0,"bproof_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":130,"face_3":5,"beard_1":0,"torso_2":19,"nose_6":0,"chain_2":1,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":327,"arms_2":0,"sex":0,"skin":12,"bproof_2":0,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":0,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":72,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":122,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":-1,"makeup_4":0,"torso_1":1231,"pants_2":1}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"Task"}]', '[]', '[]'),
	(227, 'mechanic', 3, 'pangetala', 'Senior Mechanic', 2300, '{"chin_2":0,"eye_squint":0,"nose_3":0,"jaw_2":0,"arms":19,"ears_2":0,"arms_2":0,"pants_2":1,"bags_1":0,"chest_2":0,"lip_thickness":0,"lipstick_3":0,"cheeks_2":0,"skin_md_weight":50,"skin":12,"blush_3":0,"bproof_2":0,"sun_2":0,"beard_2":0,"pants_1":130,"cheeks_1":0,"nose_1":0,"sun_1":0,"neck_thickness":0,"face_2":21,"dad":0,"complexion_1":0,"eyebrows_3":0,"tshirt_2":1,"bodyb_4":0,"chin_4":0,"complexion_2":0,"mom":31,"eye_color":0,"chest_1":0,"age_2":0,"moles_2":0,"hair_color_1":28,"lipstick_1":0,"decals_1":0,"makeup_1":0,"eyebrows_1":30,"eyebrows_4":0,"face_1":0,"face_md_weight":50,"chain_2":1,"shoes_1":72,"blemishes_2":0,"bproof_1":0,"eyebrows_6":0,"glasses_1":5,"eyebrows_2":10,"helmet_1":-1,"bracelets_2":0,"glasses_2":0,"lipstick_4":0,"beard_4":0,"bracelets_1":-1,"mask_2":2,"beard_1":0,"makeup_3":0,"nose_2":0,"blush_1":0,"nose_4":0,"beard_3":0,"blush_2":0,"bodyb_3":-1,"blemishes_1":0,"sex":0,"age_1":0,"nose_5":0,"eyebrows_5":0,"makeup_2":0,"chain_1":122,"face_3":5,"watches_2":-1,"nose_6":0,"makeup_4":0,"chin_3":0,"torso_1":1231,"torso_2":15,"hair_color_2":28,"bags_2":0,"tshirt_1":327,"watches_1":-1,"hair_2":0,"helmet_2":-1,"bodyb_2":0,"hair_1":174,"chest_3":0,"decals_2":0,"cheeks_3":0,"ears_1":2,"lipstick_2":0,"jaw_1":0,"mask_1":0,"moles_1":0,"shoes_2":0,"bodyb_1":-1,"chin_1":0}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(228, 'mechanic', 4, 'yadakesh', 'Patrol', 2500, '{"mask_2":0,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":-1,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":1,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":13,"arms":19,"hair_1":174,"eyebrows_4":0,"bproof_1":175,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":130,"face_3":5,"beard_1":0,"torso_2":1,"nose_6":0,"chain_2":0,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":327,"arms_2":0,"sex":0,"skin":12,"bproof_2":5,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":0,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":72,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":122,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":-1,"makeup_4":0,"torso_1":1238,"pants_2":2}', '{}', '{}', '{}', '[]', '[{"label":"Task","status":true},{"label":"urus","status":true},{"label":"POLDUBS","status":true}]', '[]', '[]'),
	(229, 'mechanic', 5, 'customer', 'Tow truck', 2800, '{"mask_2":2,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":-1,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":0,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":1,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":16,"arms":19,"hair_1":174,"eyebrows_4":0,"bproof_1":175,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":97,"face_3":5,"beard_1":0,"torso_2":0,"nose_6":0,"chain_2":0,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":326,"arms_2":0,"sex":0,"skin":12,"bproof_2":7,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":0,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":70,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":122,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":-1,"makeup_4":0,"torso_1":1231,"pants_2":16}', '{}', '{}', '{}', '[]', '[{"label":"FlatBed","status":true},{"label":"Task","status":true},{"label":"urus","status":true},{"label":"POLDUBS","status":true}]', '[]', '[{"status":true,"name":"water"},{"status":true,"name":"chips"}]'),
	(230, 'mechanic', 6, 'welder', 'Customer', 3000, '{"mask_2":2,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":-1,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":1,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":3,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":9,"arms":19,"hair_1":174,"eyebrows_4":0,"bproof_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":130,"face_3":5,"beard_1":0,"torso_2":6,"nose_6":0,"chain_2":1,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":327,"arms_2":0,"sex":0,"skin":12,"bproof_2":0,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":0,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":72,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":122,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":-1,"makeup_4":0,"torso_1":1238,"pants_2":4}', '{}', '{}', '{}', '[]', '[{"label":"Task","status":true},{"label":"POLDUBS","status":true},{"label":"urus","status":true}]', '[]', '[{"name":"water","status":true},{"status":true,"name":"burger"},{"status":true,"name":"radio"}]'),
	(231, 'mechanic', 7, 'tuner', 'Tuner', 3200, '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":0,"decals_2":0,"beard_2":0,"pants_1":130,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":0,"bproof_1":0,"moles_2":0,"moles_1":0,"jaw_2":0,"makeup_2":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"torso_1":1238,"nose_5":0,"decals_1":0,"eyebrows_6":0,"chain_2":0,"nose_2":0,"bags_1":0,"chin_4":0,"hair_color_1":28,"hair_color_2":28,"eye_color":0,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"torso_2":7,"shoes_2":0,"complexion_1":0,"eyebrows_2":10,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"face_md_weight":50,"blush_3":0,"lipstick_4":0,"tshirt_2":1,"glasses_1":5,"mom":31,"helmet_1":-1,"bodyb_3":-1,"mask_2":2,"eyebrows_3":0,"age_2":0,"chest_2":0,"eyebrows_4":0,"chain_1":0,"bags_2":0,"makeup_1":0,"shoes_1":72,"bracelets_2":0,"face_2":21,"ears_1":2,"arms":19,"beard_3":0,"tshirt_1":327,"sun_2":0,"hair_2":0,"glasses_2":5,"eyebrows_1":30,"eye_squint":0,"nose_4":0,"nose_1":0,"chest_3":0,"chin_2":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"makeup_4":0,"pants_2":1,"blemishes_1":0,"eyebrows_5":0,"ears_2":0,"hair_1":174,"lipstick_1":0,"cheeks_1":0,"sun_1":0,"cheeks_2":0,"bodyb_1":-1,"skin_md_weight":50,"age_1":0,"jaw_1":0,"beard_1":0,"skin":12}', '{}', '{}', '{}', '[]', '[{"label":"Task","status":true},{"label":"POLDUBS","status":true},{"label":"urus","status":true},{"label":"bravado","status":true}]', '[]', '[{"name":"water","status":true},{"status":true,"name":"burger"},{"status":true,"name":"radio"}]'),
	(232, 'mechanic', 8, 'fixer2', 'Master Mechanic', 3500, '{"mask_2":0,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":7,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":1,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":9,"arms":19,"hair_1":174,"eyebrows_4":0,"bproof_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":130,"face_3":5,"beard_1":0,"torso_2":4,"nose_6":0,"chain_2":1,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":327,"arms_2":0,"sex":0,"skin":12,"bproof_2":0,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":0,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":72,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":122,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":0,"makeup_4":0,"torso_1":1231,"pants_2":4}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"Task"},{"status":true,"label":"FlatBed"},{"label":"fchal","status":true},{"label":"POLDUBS","status":true},{"label":"urus","status":true}]', '[{"label":"buzzard","status":true}]', '[{"status":true,"name":"water"},{"status":true,"name":"chips"}]'),
	(233, 'mechanic', 9, 'master', 'Supervisor', 3800, '{"mask_2":0,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":0,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":1,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":0,"arms":22,"hair_1":174,"eyebrows_4":0,"bproof_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":28,"face_3":5,"beard_1":0,"torso_2":3,"nose_6":0,"chain_2":1,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":327,"arms_2":0,"sex":0,"skin":12,"bproof_2":0,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":110,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":10,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":122,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":-1,"makeup_4":0,"torso_1":111,"pants_2":0}', '{}', '{}', '{}', '[]', '[{"status":true,"label":"Task"},{"status":true,"label":"FlatBed"}]', '[{"status":true,"label":"buzzard"}]', '[{"status":true,"name":"chips"},{"status":true,"name":"water"},{"status":true,"name":"burger"},{"status":true,"name":"radio"}]'),
	(234, 'mechanic', 10, 'supervisor', 'Deputy Chief', 4000, '{"mask_2":2,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":-1,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":1,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":1,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":0,"arms":26,"hair_1":174,"eyebrows_4":0,"bproof_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":28,"face_3":5,"beard_1":0,"torso_2":0,"nose_6":0,"chain_2":0,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":327,"arms_2":0,"sex":0,"skin":12,"bproof_2":0,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":110,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":10,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":0,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":-1,"makeup_4":0,"torso_1":1240,"pants_2":8}', '{}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"divisionManagement","status":false}]', '[{"status":true,"label":"Task"},{"status":true,"label":"FlatBed"},{"status":true,"label":"fchal"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"urus"},{"status":true,"label":"bravado"}]', '[{"label":"buzzard","status":true}]', '[{"name":"radio","status":true},{"name":"burger","status":true},{"name":"water","status":true},{"name":"chips","status":true}]'),
	(235, 'mechanic', 11, 'depchief', 'Assistant Chief', 4200, '{"mask_2":2,"bags_1":0,"eyebrows_1":30,"skin_md_weight":50,"ears_1":2,"age_2":0,"blush_1":0,"helmet_2":-1,"chin_3":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":1,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":10,"face_1":0,"dad":0,"eye_color":0,"hair_color_1":28,"glasses_1":5,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":0,"jaw_2":0,"moles_1":0,"shoes_2":0,"arms":26,"hair_1":174,"eyebrows_4":0,"bproof_1":0,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":0,"pants_1":28,"face_3":5,"beard_1":0,"torso_2":25,"nose_6":0,"chain_2":0,"lipstick_4":0,"bodyb_2":0,"chest_1":0,"lip_thickness":0,"sun_1":0,"makeup_1":0,"beard_4":0,"eye_squint":0,"makeup_3":0,"cheeks_3":0,"beard_2":0,"nose_5":0,"mom":31,"tshirt_1":327,"arms_2":0,"sex":0,"skin":12,"bproof_2":0,"age_1":0,"bags_2":0,"nose_4":0,"decals_1":0,"bracelets_2":0,"chin_2":0,"cheeks_2":0,"face_md_weight":50,"hair_color_2":28,"sun_2":0,"makeup_2":0,"bracelets_1":-1,"blemishes_2":0,"complexion_2":0,"beard_3":0,"shoes_1":10,"neck_thickness":0,"nose_3":0,"jaw_1":0,"hair_2":0,"nose_1":0,"mask_1":0,"blush_2":0,"complexion_1":0,"blush_3":0,"eyebrows_6":0,"chest_2":0,"bodyb_3":-1,"decals_2":0,"chain_1":0,"moles_2":0,"lipstick_2":0,"lipstick_3":0,"chest_3":0,"helmet_1":-1,"makeup_4":0,"torso_1":1232,"pants_2":6}', '{}', '{}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"clothingManagement"},{"status":true,"model":"divisionManagement"},{"status":true,"model":"heliManagement"},{"status":true,"model":"vehiclesManagement"},{"status":true,"model":"inventoryManagement"}]', '[{"status":true,"label":"Task"},{"status":true,"label":"FlatBed"},{"status":true,"label":"fchal"},{"status":true,"label":"bravado"},{"status":true,"label":"POLDUBS"},{"status":true,"label":"urus"},{"status":true,"label":"bmw m5"}]', '[{"label":"buzzard","status":true}]', '[{"name":"chips","status":true},{"name":"burger","status":true},{"name":"water","status":true},{"name":"radio","status":true},{"name":"repairkit","status":true}]'),
	(236, 'mechanic', 12, 'asschief', '------', 4500, '{"bproof_2":0,"chest_1":0,"cheeks_3":0,"arms_2":0,"neck_thickness":0,"decals_2":0,"beard_2":0,"pants_1":28,"chin_1":0,"face_1":0,"blush_1":0,"nose_3":0,"chin_3":0,"blush_2":0,"dad":0,"bproof_1":0,"moles_2":0,"moles_1":0,"jaw_2":0,"makeup_2":0,"helmet_2":-1,"nose_6":0,"sex":0,"watches_2":-1,"lip_thickness":0,"bracelets_1":-1,"face_3":5,"watches_1":-1,"torso_1":1232,"nose_5":0,"decals_1":0,"eyebrows_6":0,"chain_2":0,"nose_2":0,"bags_1":0,"chin_4":0,"hair_color_1":28,"hair_color_2":28,"eye_color":0,"beard_4":0,"blemishes_2":0,"lipstick_2":0,"torso_2":25,"shoes_2":0,"complexion_1":0,"eyebrows_2":10,"bodyb_2":0,"bodyb_4":0,"mask_1":0,"face_md_weight":50,"blush_3":0,"lipstick_4":0,"tshirt_2":1,"glasses_1":5,"mom":31,"helmet_1":-1,"bodyb_3":-1,"mask_2":2,"eyebrows_3":0,"age_2":0,"chest_2":0,"eyebrows_4":0,"chain_1":0,"bags_2":0,"makeup_1":0,"shoes_1":10,"bracelets_2":0,"face_2":21,"ears_1":2,"arms":26,"beard_3":0,"tshirt_1":327,"sun_2":0,"hair_2":0,"glasses_2":0,"eyebrows_1":30,"eye_squint":0,"nose_4":0,"nose_1":0,"chest_3":0,"chin_2":0,"makeup_3":0,"complexion_2":0,"lipstick_3":0,"makeup_4":0,"pants_2":6,"blemishes_1":0,"eyebrows_5":0,"ears_2":0,"hair_1":174,"lipstick_1":0,"cheeks_1":0,"sun_1":0,"cheeks_2":0,"bodyb_1":-1,"skin_md_weight":50,"age_1":0,"jaw_1":0,"beard_1":0,"skin":12}', '{}', '{}', '{}', '[{"status":false,"model":"boss"},{"status":false,"model":"clothingManagement"},{"status":false,"model":"divisionManagement"},{"status":false,"model":"heliManagement"},{"status":false,"model":"vehiclesManagement"},{"status":false,"model":"inventoryManagement"}]', '[]', '[]', '[]'),
	(237, 'mechanic', 13, 'chief', '------', 4800, '{"face_3":5,"makeup_2":0,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"cheeks_2":0,"mask_1":0,"blemishes_1":0,"nose_6":0,"lipstick_1":0,"bproof_2":0,"torso_1":381,"eyebrows_3":0,"lip_thickness":0,"chain_1":10,"makeup_3":0,"makeup_1":0,"shoes_1":10,"eyebrows_6":0,"hair_2":0,"chest_2":0,"eye_color":0,"neck_thickness":0,"jaw_2":0,"blush_3":0,"beard_1":0,"bracelets_1":-1,"hair_color_1":28,"shoes_2":0,"chain_2":2,"cheeks_3":0,"hair_1":174,"arms_2":0,"tshirt_1":10,"skin_md_weight":50,"face_2":21,"chin_3":0,"lipstick_2":0,"watches_2":-1,"beard_3":0,"ears_2":0,"arms":26,"nose_4":0,"eyebrows_4":0,"nose_3":0,"age_2":0,"face_1":0,"chin_2":0,"sex":0,"skin":12,"helmet_1":-1,"beard_2":0,"lipstick_4":0,"cheeks_1":0,"hair_color_2":28,"complexion_2":0,"mom":31,"helmet_2":-1,"bracelets_2":0,"sun_1":0,"bodyb_2":0,"moles_2":0,"ears_1":2,"nose_1":0,"nose_5":0,"glasses_1":5,"eyebrows_2":10,"face_md_weight":50,"bags_2":0,"decals_2":0,"blush_2":0,"bproof_1":0,"sun_2":0,"chin_1":0,"eye_squint":0,"watches_1":-1,"eyebrows_1":30,"bodyb_3":-1,"dad":0,"glasses_2":0,"mask_2":0,"pants_2":0,"bags_1":0,"nose_2":0,"decals_1":0,"eyebrows_5":0,"chin_4":0,"pants_1":24,"torso_2":0,"tshirt_2":2,"age_1":0,"bodyb_4":0,"blemishes_2":0,"makeup_4":0,"moles_1":0,"chest_1":0,"blush_1":0,"beard_4":0,"jaw_1":0,"lipstick_3":0}', '{}', '{}', '{}', '[{"status":false,"model":"boss"},{"status":false,"model":"clothingManagement"},{"status":false,"model":"divisionManagement"},{"status":false,"model":"inventoryManagement"},{"status":false,"model":"heliManagement"},{"status":false,"model":"vehiclesManagement"}]', '[]', '[]', '[]'),
	(238, 'mechanic', 16, 'boss', 'Chief Of Mc', 5000, '{"face_3":5,"makeup_2":0,"complexion_1":0,"bodyb_1":-1,"chest_3":0,"cheeks_2":0,"mask_1":0,"blemishes_1":0,"nose_6":0,"lipstick_1":0,"bproof_2":0,"torso_1":1240,"eyebrows_3":0,"lip_thickness":0,"chain_1":340,"makeup_3":0,"makeup_1":0,"shoes_1":10,"eyebrows_6":0,"hair_2":0,"chest_2":0,"eye_color":0,"neck_thickness":0,"jaw_2":0,"blush_3":0,"beard_1":0,"bracelets_1":-1,"hair_color_1":28,"shoes_2":0,"chain_2":0,"cheeks_3":0,"hair_1":174,"arms_2":0,"tshirt_1":15,"skin_md_weight":50,"face_2":21,"chin_3":0,"lipstick_2":0,"watches_2":-1,"beard_3":0,"ears_2":0,"arms":26,"nose_4":0,"eyebrows_4":0,"nose_3":0,"age_2":0,"face_1":0,"chin_2":0,"sex":0,"skin":12,"helmet_1":-1,"beard_2":0,"lipstick_4":0,"cheeks_1":0,"hair_color_2":28,"complexion_2":0,"mom":31,"helmet_2":-1,"bracelets_2":0,"sun_1":0,"bodyb_2":0,"moles_2":0,"ears_1":57,"nose_1":0,"nose_5":0,"glasses_1":68,"eyebrows_2":10,"face_md_weight":50,"bags_2":0,"decals_2":0,"blush_2":0,"bproof_1":0,"sun_2":0,"chin_1":0,"eye_squint":0,"watches_1":-1,"eyebrows_1":30,"bodyb_3":-1,"dad":0,"glasses_2":0,"mask_2":0,"pants_2":2,"bags_1":0,"nose_2":0,"decals_1":0,"eyebrows_5":0,"chin_4":0,"pants_1":538,"torso_2":1,"tshirt_2":0,"age_1":0,"bodyb_4":0,"blemishes_2":0,"makeup_4":0,"moles_1":0,"chest_1":0,"blush_1":0,"beard_4":0,"jaw_1":0,"lipstick_3":0}', '{}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"divisionManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"heliManagement","status":true},{"model":"vehiclesManagement","status":true}]', '[{"status":true,"label":"FlatBed"},{"status":true,"label":"Task"},{"status":true,"label":"fchal"},{"status":true,"label":"bravado"},{"status":true,"label":"bmw m5"},{"status":true,"label":"urus"},{"status":true,"label":"POLDUBS"}]', '[{"status":true,"label":"buzzard"}]', '[{"status":true,"name":"radio"},{"status":true,"name":"chips"},{"status":true,"name":"water"},{"status":true,"name":"burger"},{"status":true,"name":"repairkit"}]'),
	(239, 'offmechanic', 1, 'shagerd', 'Shagerd', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(240, 'offmechanic', 2, 'fixer', 'Fixer', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(241, 'offmechanic', 3, 'pangetala', 'Panje Tala', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(242, 'offmechanic', 4, 'yadakesh', 'Yadakesh', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(243, 'offmechanic', 5, 'customer', 'Customer', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(244, 'offmechanic', 6, 'welder', 'Welder', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(245, 'offmechanic', 7, 'tuner', 'Tuner', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(246, 'offmechanic', 8, 'fixer2', 'Fixer Pilot', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(247, 'offmechanic', 9, 'master', 'Master Pilot', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(248, 'offmechanic', 10, 'supervisor', 'Supervisor', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(249, 'offmechanic', 11, 'depchief', 'Deputy Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(250, 'offmechanic', 12, 'asschief', 'Assistance Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(251, 'offmechanic', 13, 'chief', 'Chief', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(252, 'offmechanic', 16, 'boss', 'Chief of Mechanic', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(253, 'realstate', 1, 'realstate', 'Boss', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(254, 'workshop', 1, 'trainer', 'Trainer', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(255, 'workshop', 2, 'visitor', 'Visitor', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(256, 'workshop', 3, 'Manager', 'Manager', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]'),
	(257, 'workshop', 4, 'boss', 'Boss', 0, '{"watches_1":-1,"bproof_1":0,"lipstick_1":0,"nose_5":0,"skin_md_weight":50,"beard_3":0,"ears_2":-1,"beard_4":0,"blush_2":0,"mask_2":1,"hair_2":0,"face_2":21,"beard_2":6,"lipstick_4":0,"blush_3":0,"shoes_2":0,"complexion_1":0,"age_1":0,"bodyb_1":-1,"cheeks_1":0,"lipstick_3":0,"chin_4":0,"moles_2":0,"cheeks_2":0,"bproof_2":0,"arms_2":0,"neck_thickness":6,"chest_2":0,"glasses_1":-1,"blemishes_1":0,"face_1":0,"bodyb_2":0,"chin_1":0,"pants_1":480,"decals_2":0,"hair_1":155,"sex":0,"bags_2":0,"face_3":5,"complexion_2":0,"bags_1":152,"nose_3":0,"torso_1":362,"jaw_2":0,"chain_2":0,"eyebrows_3":0,"hair_color_1":0,"eye_color":27,"eyebrows_6":0,"nose_2":0,"chin_3":0,"chain_1":380,"arms":242,"helmet_2":0,"makeup_4":0,"hair_color_2":27,"bodyb_3":-1,"eyebrows_1":12,"eyebrows_5":0,"pants_2":0,"nose_1":0,"blush_1":0,"makeup_2":0,"skin_dad":0,"bracelets_1":5,"age_2":0,"tshirt_2":0,"dad":42,"nose_6":0,"cheeks_3":0,"eyebrows_2":10,"glasses_2":-1,"lipstick_2":0,"beard_1":10,"decals_1":0,"bodyb_4":0,"chest_1":0,"chest_3":0,"makeup_1":0,"tshirt_1":310,"mask_1":136,"bracelets_2":0,"mom":30,"torso_2":0,"nose_4":0,"jaw_1":0,"blemishes_2":0,"makeup_3":0,"skin_color":0,"eye_squint":0,"shoes_1":38,"skin_opacity":0.3,"sun_2":0,"lip_thickness":0,"chin_2":0,"helmet_1":153,"eyebrows_4":0,"ears_1":-1,"sun_1":0,"skin":12,"watches_2":-1,"skin_mom":21,"face_md_weight":51,"moles_1":0}', '{}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true}]', '[]', '[]', '[{"name":"handcuff","status":true},{"name":"phone","status":true},{"name":"weapon_stungun","status":true},{"name":"weapon_carbinerifle","status":true},{"name":"bread","status":true},{"name":"caffeine","status":true},{"name":"water","status":true},{"name":"weapon_snspistol","status":true},{"name":"weapon_pistol","status":true},{"name":"weapon_pistol_mk2","status":true},{"name":"weapon_assaultrifle","status":true},{"name":"weapon_advancedrifle","status":true},{"name":"weapon_smg","status":true},{"name":"smg_ammo","status":true},{"name":"drum_attachment","status":true},{"name":"cash","status":true}]'),
	(258, 'catcafe', 1, 'waiter', 'farmer', 2000, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[{"name":"pmatcha","status":true},{"name":"bubbletea","status":true},{"name":"pancake","status":true},{"name":"pastille","status":true},{"name":"cookie","status":true},{"name":"matcha","status":true},{"name":"icecream_strawberry","status":true},{"name":"chips","status":true},{"name":"grape","status":true},{"name":"beer","status":true},{"name":"cream","status":true},{"name":"cutted_strawberry","status":true},{"name":"water","status":true},{"name":"flour","status":true},{"name":"whiskey","status":true},{"name":"chomochi","status":true},{"name":"latte","status":true},{"name":"strawberrymochi","status":true},{"name":"mixberry","status":true},{"name":"sandwitch","status":true},{"name":"strawberry","status":true},{"name":"bubble","status":true},{"name":"milk","status":true}]'),
	(259, 'catcafe', 2, 'bartender', 'Ashpaz', 2500, '{}', '{}', '{"eye_squint":-9,"skin":12,"chin_3":-8,"chin_2":-10,"moles_2":10,"tshirt_2":0,"blush_1":0,"bodyb_2":0,"lipstick_4":2,"blemishes_2":0,"hair_1":394,"bodyb_1":-1,"face_md_weight":0,"decals_2":2,"blush_2":6,"ears_2":0,"beard_4":0,"complexion_1":10,"makeup_1":3,"nose_5":-2,"bags_2":0,"lip_thickness":-10,"age_2":0,"beard_2":0,"chest_1":0,"eyebrows_2":10,"ears_1":28,"blemishes_1":0,"jaw_2":-10,"face_2":21,"hair_color_2":23,"tshirt_1":14,"glasses_2":0,"nose_1":-8,"neck_thickness":-10,"cheeks_3":-10,"cheeks_2":6,"nose_3":10,"moles_1":5,"sun_2":0,"bodyb_3":-1,"eyebrows_4":0,"bags_1":0,"blush_3":12,"arms_2":2,"chain_1":204,"shoes_2":0,"eye_color":2,"eyebrows_3":17,"mom":21,"eyebrows_5":-2,"nose_2":-1,"skin_md_weight":45,"helmet_1":-1,"chest_2":0,"chain_2":0,"hair_2":0,"torso_2":0,"glasses_1":83,"helmet_2":-1,"beard_3":0,"nose_4":9,"mask_2":2,"pants_2":0,"eyebrows_1":1,"mask_1":0,"chin_1":1,"sex":1,"cheeks_1":-10,"dad":12,"complexion_2":2,"sun_1":0,"makeup_2":7,"hair_color_1":22,"makeup_3":0,"jaw_1":-1,"bodyb_4":0,"torso_1":613,"lipstick_3":24,"lipstick_1":3,"pants_1":248,"bproof_2":2,"decals_1":258,"chest_3":0,"eyebrows_6":2,"makeup_4":1,"bproof_1":78,"beard_1":0,"age_1":0,"watches_2":0,"bracelets_1":-1,"bracelets_2":0,"lipstick_2":5,"nose_6":0,"face_3":6,"shoes_1":300,"watches_1":0,"chin_4":-9,"arms":254,"face_1":0}', '{}', '[]', '[]', '[]', '[{"name":"whiskey","status":true},{"name":"chips","status":true},{"name":"flour","status":true},{"name":"milk","status":true},{"name":"chocolate","status":true},{"name":"water","status":true},{"name":"beer","status":true},{"name":"pastille","status":true},{"name":"cream","status":true},{"name":"pmatcha","status":true},{"name":"grape","status":true},{"name":"cutted_strawberry","status":true},{"name":"pancake","status":true},{"name":"icecream_strawberry","status":true},{"name":"cookie","status":true},{"name":"chomochi","status":true},{"name":"latte","status":true},{"name":"matcha","status":true},{"name":"bubbletea","status":true},{"name":"strawberrymochi","status":true},{"name":"mixberry","status":true},{"name":"sandwitch","status":true},{"name":"strawberry","status":true},{"name":"bubble","status":true},{"name":"sojo","status":true}]'),
	(260, 'catcafe', 3, 'ashpaz', 'Moaven', 3000, '{}', '{}', '{"eye_squint":-9,"skin":12,"chin_3":-8,"chin_2":-10,"moles_2":10,"tshirt_2":0,"blush_1":0,"bodyb_2":0,"lipstick_4":2,"blemishes_2":0,"hair_1":394,"bodyb_1":-1,"face_md_weight":0,"decals_2":1,"blush_2":6,"ears_2":0,"beard_4":0,"complexion_1":10,"makeup_1":3,"nose_5":-2,"bags_2":0,"lip_thickness":-10,"age_2":0,"beard_2":0,"chest_1":0,"eyebrows_2":10,"ears_1":-1,"blemishes_1":0,"jaw_2":-10,"face_2":21,"hair_color_2":23,"tshirt_1":14,"glasses_2":0,"nose_1":-8,"neck_thickness":-10,"cheeks_3":-10,"cheeks_2":6,"nose_3":10,"moles_1":5,"sun_2":0,"bodyb_3":-1,"eyebrows_4":0,"bags_1":230,"blush_3":12,"arms_2":2,"chain_1":281,"shoes_2":0,"eye_color":2,"eyebrows_3":17,"mom":21,"eyebrows_5":-2,"nose_2":-1,"skin_md_weight":45,"helmet_1":-1,"chest_2":0,"chain_2":0,"hair_2":0,"torso_2":1,"glasses_1":82,"helmet_2":-1,"beard_3":0,"nose_4":9,"mask_2":2,"pants_2":0,"eyebrows_1":1,"mask_1":0,"chin_1":1,"sex":1,"cheeks_1":-10,"dad":12,"complexion_2":2,"sun_1":0,"makeup_2":7,"hair_color_1":22,"makeup_3":0,"jaw_1":-1,"bodyb_4":0,"torso_1":1085,"lipstick_3":24,"lipstick_1":3,"pants_1":240,"bproof_2":0,"decals_1":255,"chest_3":0,"eyebrows_6":2,"makeup_4":1,"bproof_1":192,"beard_1":0,"age_1":0,"watches_2":0,"bracelets_1":-1,"bracelets_2":0,"lipstick_2":5,"nose_6":0,"face_3":6,"shoes_1":300,"watches_1":0,"chin_4":-9,"arms":254,"face_1":0}', '{}', '[]', '[]', '[]', '[{"name":"chips","status":true},{"name":"whiskey","status":true},{"name":"beer","status":true},{"name":"pastille","status":true},{"name":"pmatcha","status":true},{"name":"grape","status":true},{"name":"pancake","status":true},{"name":"matcha","status":true},{"name":"cookie","status":true},{"name":"icecream_strawberry","status":true},{"name":"milk","status":true},{"name":"water","status":true},{"name":"cream","status":true},{"name":"latte","status":true},{"name":"sojo","status":true},{"name":"chocolate","status":true},{"name":"flour","status":true},{"name":"chomochi","status":true},{"name":"strawberrymochi","status":true},{"name":"mixberry","status":true},{"name":"cutted_strawberry","status":true},{"name":"bubbletea","status":true},{"name":"sandwitch","status":true},{"name":"strawberry","status":true},{"name":"bubble","status":true},{"name":"champagne","status":true},{"name":"weapon_assaultrifle","status":true},{"name":"carkey","status":true}]'),
	(261, 'catcafe', 4, 'boss', 'Boss', 5000, '{"makeup_2":0,"chin_2":10,"moles_2":0,"blush_3":58,"sex":0,"skin_md_weight":65,"beard_3":0,"pants_2":1,"shoes_1":34,"torso_2":0,"lipstick_4":62,"lipstick_2":0,"chin_4":10,"lip_thickness":-10,"blemishes_2":0,"eyebrows_4":16,"chin_3":10,"eyebrows_5":-10,"complexion_1":0,"helmet_2":-1,"age_2":1,"nose_1":10,"beard_2":10,"chest_3":63,"makeup_3":0,"chain_2":0,"hair_1":80,"nose_2":10,"dad":11,"bodyb_2":9,"glasses_1":0,"eye_color":2,"pants_1":61,"chest_1":9,"tshirt_2":0,"cheeks_3":-1,"hair_2":0,"blush_1":0,"mask_2":2,"nose_3":10,"decals_2":0,"face_md_weight":46,"bodyb_3":1,"eye_squint":-10,"bodyb_4":7,"face_2":21,"bags_2":0,"makeup_4":0,"chin_1":10,"glasses_2":0,"lipstick_3":42,"beard_1":8,"jaw_2":10,"chain_1":0,"tshirt_1":15,"eyebrows_2":5,"cheeks_2":10,"watches_1":0,"sun_2":0,"bodyb_1":-1,"sun_1":0,"skin_opacity":0,"shoes_2":0,"blush_2":0,"bracelets_1":-1,"eyebrows_1":10,"bproof_1":0,"watches_2":0,"torso_1":732,"arms":15,"skin":12,"bracelets_2":0,"makeup_1":0,"hair_color_1":0,"nose_5":-7,"nose_6":0,"complexion_2":0,"face_1":0,"blemishes_1":0,"mom":30,"chest_2":7,"skin_mom":21,"age_1":4,"mask_1":0,"hair_color_2":27,"neck_thickness":-8,"arms_2":0,"helmet_1":-1,"face_3":5,"cheeks_1":10,"skin_color":15,"bproof_2":0,"ears_1":0,"ears_2":0,"skin_dad":14,"lipstick_1":0,"bags_1":0,"jaw_1":10,"nose_4":-10,"moles_1":0,"beard_4":3,"decals_1":0,"eyebrows_6":7,"eyebrows_3":0}', '{}', '{"bodyb_1":-1,"bracelets_2":0,"blemishes_2":0,"lip_thickness":-10,"bproof_1":154,"mask_2":2,"mask_1":0,"lipstick_4":2,"tshirt_1":14,"chest_3":0,"mom":21,"bags_1":229,"pants_1":248,"sex":1,"eye_squint":-9,"blush_1":0,"neck_thickness":-10,"lipstick_1":3,"age_2":0,"helmet_1":-1,"complexion_2":2,"chest_2":0,"jaw_1":-1,"bags_2":0,"nose_6":0,"nose_5":-2,"torso_2":0,"nose_4":9,"chain_2":0,"face_1":0,"sun_1":0,"beard_3":0,"arms_2":3,"cheeks_3":-10,"arms":254,"age_1":0,"glasses_1":82,"complexion_1":10,"hair_1":161,"blemishes_1":0,"beard_1":0,"face_2":21,"makeup_3":0,"glasses_2":0,"decals_1":258,"cheeks_2":6,"makeup_4":1,"eyebrows_2":10,"beard_2":0,"helmet_2":-1,"eyebrows_5":-2,"chain_1":383,"sun_2":0,"nose_3":10,"chin_1":1,"watches_1":0,"chin_4":-9,"moles_1":5,"chest_1":0,"hair_2":0,"skin":12,"shoes_2":0,"bodyb_4":0,"cheeks_1":-10,"dad":12,"hair_color_2":22,"lipstick_2":5,"skin_md_weight":45,"bproof_2":0,"nose_1":-8,"makeup_2":7,"ears_1":-1,"blush_2":6,"blush_3":12,"torso_1":1080,"nose_2":-1,"eye_color":2,"makeup_1":3,"chin_2":-10,"bracelets_1":-1,"ears_2":0,"hair_color_1":23,"face_md_weight":0,"face_3":6,"bodyb_3":-1,"pants_2":0,"moles_2":10,"chin_3":-8,"eyebrows_1":1,"jaw_2":-10,"decals_2":2,"shoes_1":384,"eyebrows_3":9,"eyebrows_4":0,"bodyb_2":0,"lipstick_3":24,"watches_2":0,"beard_4":0,"eyebrows_6":2,"tshirt_2":0}', '{}', '[{"status":true,"model":"boss"},{"status":true,"model":"inventoryManagement"},{"status":true,"model":"clothingManagement"}]', '[]', '[]', '[{"name":"chips","status":true},{"name":"whiskey","status":true},{"name":"beer","status":true},{"name":"sojo","status":true},{"name":"pastille","status":true},{"name":"grape","status":true},{"name":"pancake","status":true},{"name":"cutted_strawberry","status":true},{"name":"cookie","status":true},{"name":"flour","status":true},{"name":"matcha","status":true},{"name":"icecream_strawberry","status":true},{"name":"milk","status":true},{"name":"water","status":true},{"name":"pmatcha","status":true},{"name":"cream","status":true},{"name":"latte","status":true},{"name":"chomochi","status":true},{"name":"strawberrymochi","status":true},{"name":"mixberry","status":true},{"name":"bubbletea","status":true},{"name":"sandwitch","status":true},{"name":"chocolate","status":true},{"name":"strawberry","status":true},{"name":"bubble","status":true},{"name":"champagne","status":true},{"name":"carkey","status":true},{"name":"weapon_assaultrifle","status":true}]'),
	(262, 'army', 1, 'soldier1', 'Private (E-1)', 2500, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":0,"decals_1":308,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":9,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":0,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":0,"torso_1":514,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":4,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":0,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":0,"pants_1":87,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":239,"arms":20,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":1,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":0,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[]', '[]', '[]', '[{"name":"radio","status":true},{"name":"handcuffkey","status":true},{"status":true,"name":"handcuff"}]'),
	(263, 'army', 2, 'soldier2', 'Private (E-2)', 2500, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":1,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":0,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":0,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":514,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":4,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":4,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":4,"pants_1":87,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":104,"arms":137,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":1,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":184,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":false}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true}]', '[]', '[{"name":"pistol_ammo","status":true},{"name":"weapon_combatpistol","status":true},{"name":"handcuff","status":true},{"name":"handcuffkey","status":true},{"status":true,"name":"radio"}]'),
	(264, 'army', 3, 'soldier3', 'Private (E-3)', 2500, '{"lipstick_1":0,"watches_1":-1,"shoes_1":24,"chin_3":0,"bproof_2":1,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":0,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":0,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":514,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":4,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":4,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":4,"pants_1":87,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":104,"arms":137,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":1,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":185,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{"blemishes_1":0,"shoes_2":0,"jaw_1":-4,"bproof_1":148,"sex":0,"hair_color_2":28,"decals_1":0,"mask_2":0,"neck_thickness":10,"chest_3":0,"nose_4":10,"eyebrows_5":3,"ears_1":-1,"sun_1":0,"hair_color_1":0,"nose_2":0,"makeup_3":0,"face_3":5,"makeup_4":0,"chin_2":10,"dad":0,"chain_2":0,"bodyb_4":0,"pants_2":4,"cheeks_1":5,"nose_5":-1,"sun_2":0,"eye_color":3,"makeup_1":0,"bproof_2":1,"age_2":0,"moles_1":0,"eyebrows_4":0,"moles_2":0,"face_md_weight":55,"decals_2":0,"eye_squint":0,"chest_1":0,"torso_1":220,"bracelets_1":-1,"ears_2":-1,"mom":21,"arms_2":0,"nose_3":6,"chin_1":1,"lip_thickness":0,"lipstick_3":0,"bodyb_2":0,"blush_3":0,"skin":12,"hair_1":475,"age_1":0,"blush_1":0,"bodyb_1":-1,"lipstick_4":0,"eyebrows_3":0,"complexion_2":10,"bags_2":0,"cheeks_3":-10,"blemishes_2":0,"helmet_1":-1,"chain_1":0,"cheeks_2":4,"helmet_2":-1,"nose_1":-10,"tshirt_1":318,"hair_2":0,"beard_2":10,"makeup_2":0,"jaw_2":2,"face_2":21,"chest_2":0,"chin_4":-10,"mask_1":0,"beard_1":7,"watches_2":-1,"beard_3":0,"eyebrows_1":1,"lipstick_1":0,"arms":20,"chin_3":-4,"nose_6":0,"skin_md_weight":50,"glasses_2":0,"blush_2":0,"glasses_1":9,"bags_1":0,"tshirt_2":0,"eyebrows_6":0,"pants_1":87,"bracelets_2":0,"beard_4":0,"face_1":0,"complexion_1":0,"eyebrows_2":8,"shoes_1":35,"lipstick_2":0,"bodyb_3":-1,"torso_2":4,"watches_1":-1}', '{}', '{}', '[{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true}]', '[]', '[{"name":"radio","status":true},{"name":"pistol_ammo","status":true},{"name":"weapon_combatpistol","status":true},{"name":"handcuff","status":true},{"name":"handcuffkey","status":true}]'),
	(265, 'army', 4, 'soldier4', 'Special (E-4)', 2800, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":1,"decals_1":298,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":9,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":0,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":514,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":3,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":4,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":9,"pants_1":87,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":104,"arms":138,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":0,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":185,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"boss","status":false},{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true},{"label":"insurgent","status":true}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"name":"radio","status":true},{"name":"pistol_ammo","status":true},{"name":"handcuff","status":true},{"name":"handcuffkey","status":true}]'),
	(266, 'army', 5, 'sergeant', 'Corporal (E-4)', 3000, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":3,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":1,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":0,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":1,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":0,"torso_1":336,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":4,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":316,"arms_2":9,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":25,"pants_1":130,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":104,"arms":139,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":5,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":149,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true},{"label":"insurgent","status":true}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"name":"radio","status":true},{"name":"weapon_carbinerifle","status":true},{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"rifle_ammo","status":true},{"name":"pistol_ammo","status":true}]'),
	(267, 'army', 6, 'ssergeant', 'Sergeant (E-5)', 3200, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":1,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":0,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":1,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":336,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":3,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":15,"arms_2":1,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":9,"pants_1":130,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":104,"arms":172,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":4,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":185,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true},{"label":"insurgent","status":true}]', '[]', '[{"name":"weapon_combatpistol","status":true},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_carbinerifle"},{"status":true,"name":"radio"}]'),
	(268, 'army', 7, 'hsergeant', 'HSergeant (E-6)', 3400, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":1,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":0,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":1,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":336,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":2,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":0,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":16,"pants_1":130,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":169,"arms":22,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":7,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":184,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"vehiclesManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"clothingManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Urus","status":true},{"label":"Bezn 6x6","status":true},{"label":"insurgent","status":true}]', '[]', '[{"status":true,"name":"radio"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"weapon_carbinerifle"}]'),
	(269, 'army', 8, 'msergeant', 'Lieutenat (E-7)', 3600, '{"lipstick_1":0,"watches_1":-1,"shoes_1":62,"chin_3":0,"bproof_2":1,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":9,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":1,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":139,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":1,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":9,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":0,"pants_1":130,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":304,"arms":152,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":5,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":185,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"divisionManagement","status":true},{"model":"heliManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"clothingManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true},{"label":"insurgent","status":true}]', '[]', '[{"name":"weapon_combatpistol","status":true},{"name":"weapon_carbinerifle","status":true},{"status":true,"name":"radio"},{"status":true,"name":"handcuffkey"},{"status":true,"name":"handcuff"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"pistol_ammo"}]'),
	(270, 'army', 9, 'colonel', 'Lieutenat (E-8)', 3800, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":1,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":9,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":1,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":514,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":3,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":0,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":16,"pants_1":87,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":104,"arms":28,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":0,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":185,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"heliManagement","status":true},{"model":"divisionManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"clothingManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true},{"label":"insurgent","status":true}]', '[]', '[{"name":"weapon_combatpistol","status":true},{"name":"weapon_carbinerifle","status":true},{"status":true,"name":"radio"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"}]'),
	(271, 'army', 10, 'captain', 'Captain (E-8)', 4000, '{"lipstick_1":0,"watches_1":-1,"shoes_1":35,"chin_3":0,"bproof_2":1,"decals_1":0,"lipstick_3":0,"face_md_weight":48,"chest_1":0,"eyebrows_4":0,"tshirt_2":0,"bodyb_2":0,"skin_md_weight":50,"blush_1":0,"neck_thickness":0,"glasses_1":0,"age_1":0,"makeup_3":0,"lipstick_2":0,"bags_2":0,"shoes_2":0,"beard_1":13,"beard_4":0,"cheeks_1":0,"chain_2":0,"sex":0,"dad":19,"nose_2":10,"chain_1":0,"eyebrows_6":0,"eye_squint":0,"ears_2":-1,"torso_1":514,"bodyb_1":-1,"moles_2":0,"helmet_2":0,"nose_6":-10,"chest_3":0,"blush_3":0,"bracelets_1":-1,"eye_color":9,"bags_1":0,"blush_2":0,"nose_1":-7,"complexion_2":0,"cheeks_2":0,"nose_4":1,"eyebrows_3":0,"blemishes_1":0,"pants_2":9,"chest_2":0,"jaw_2":-1,"chin_2":1,"decals_2":0,"face_1":0,"nose_5":0,"glasses_2":0,"tshirt_1":318,"arms_2":0,"face_3":5,"bodyb_4":0,"beard_2":8,"chin_1":7,"moles_1":0,"watches_2":-1,"lipstick_4":0,"mask_2":2,"pants_1":87,"eyebrows_5":0,"age_2":0,"face_2":21,"mask_1":0,"arms":28,"hair_color_1":0,"skin":12,"sun_1":0,"bodyb_3":-1,"blemishes_2":0,"ears_1":-1,"hair_color_2":0,"bracelets_2":0,"torso_2":3,"sun_2":0,"makeup_1":0,"lip_thickness":1,"complexion_1":0,"eyebrows_2":5,"beard_3":0,"nose_3":-2,"hair_2":0,"chin_4":0,"bproof_1":185,"cheeks_3":0,"jaw_1":1,"makeup_2":0,"mom":28,"helmet_1":-1,"makeup_4":0,"hair_1":68,"eyebrows_1":2}', '{}', '{}', '{}', '[{"model":"divisionManagement","status":true},{"model":"heliManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"clothingManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true},{"label":"insurgent","status":true}]', '[]', '[{"name":"weapon_combatpistol","status":true},{"name":"weapon_carbinerifle","status":true},{"status":true,"name":"radio"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"handcuff"},{"status":true,"name":"handcuffkey"}]'),
	(272, 'army', 11, 'specialist', 'SWAT_LR { E_9}', 4200, '{"watches_2":-1,"bodyb_3":-1,"tshirt_2":0,"beard_2":0,"sun_1":0,"makeup_1":0,"jaw_2":0,"complexion_2":0,"chin_1":0,"cheeks_1":0,"tshirt_1":314,"skin_md_weight":50,"neck_thickness":-10,"bproof_2":1,"helmet_1":119,"nose_1":0,"moles_2":0,"nose_4":0,"blemishes_1":0,"complexion_1":0,"beard_4":0,"moles_1":0,"torso_2":2,"makeup_2":0,"chest_1":0,"eyebrows_1":2,"jaw_1":0,"face_3":5,"chain_2":0,"bags_2":0,"blush_2":0,"mom":21,"bracelets_2":0,"bodyb_1":-1,"glasses_2":2,"bodyb_2":0,"sun_2":0,"bproof_1":185,"chin_3":0,"makeup_4":0,"skin":12,"eyebrows_5":0,"eyebrows_4":0,"face_2":21,"chain_1":112,"bodyb_4":0,"bags_1":0,"chest_3":0,"lipstick_1":0,"cheeks_2":0,"ears_2":-1,"chest_2":0,"beard_3":0,"lipstick_2":0,"makeup_3":0,"glasses_1":55,"hair_color_1":29,"nose_3":0,"decals_1":0,"mask_2":0,"age_2":0,"hair_2":0,"eyebrows_2":0,"face_md_weight":50,"mask_1":169,"arms":28,"eyebrows_6":0,"nose_5":0,"cheeks_3":0,"pants_1":87,"shoes_2":0,"eye_squint":0,"dad":0,"age_1":0,"blush_3":0,"lipstick_4":0,"nose_2":0,"face_1":0,"nose_6":0,"chin_2":0,"blush_1":0,"hair_color_2":0,"pants_2":5,"lipstick_3":0,"hair_1":81,"decals_2":0,"lip_thickness":0,"helmet_2":13,"chin_4":0,"arms_2":0,"blemishes_2":0,"sex":0,"torso_1":514,"beard_1":0,"eye_color":0,"ears_1":-1,"shoes_1":35,"eyebrows_3":0,"watches_1":-1,"bracelets_1":-1}', '{"eyebrows_4":0,"ears_2":-1,"jaw_2":-1,"glasses_2":2,"complexion_2":0,"tshirt_1":314,"nose_4":1,"chain_2":0,"lipstick_3":0,"decals_2":0,"chest_3":0,"blemishes_2":0,"bodyb_1":-1,"lip_thickness":1,"chin_3":0,"age_2":0,"face_3":5,"eyebrows_2":5,"bodyb_4":0,"eyebrows_1":2,"blush_1":0,"moles_1":0,"ears_1":-1,"mask_1":104,"chain_1":112,"mom":28,"pants_2":5,"beard_4":0,"chest_1":0,"bags_1":0,"eye_color":9,"nose_5":0,"makeup_2":0,"beard_1":13,"cheeks_3":0,"mask_2":25,"nose_1":-7,"helmet_2":13,"age_1":0,"lipstick_2":0,"shoes_2":0,"complexion_1":0,"nose_3":-2,"glasses_1":55,"chin_4":0,"dad":19,"tshirt_2":0,"bracelets_2":0,"moles_2":0,"hair_color_1":0,"watches_2":-1,"bags_2":0,"bracelets_1":-1,"chin_2":1,"hair_1":68,"face_md_weight":48,"arms":28,"cheeks_2":0,"beard_3":0,"eyebrows_5":0,"helmet_1":119,"shoes_1":35,"eyebrows_6":0,"face_1":0,"sun_2":0,"lipstick_4":0,"hair_2":0,"bproof_1":185,"eyebrows_3":0,"neck_thickness":0,"skin_md_weight":50,"chest_2":0,"watches_1":-1,"lipstick_1":0,"blemishes_1":0,"chin_1":7,"face_2":21,"makeup_4":0,"nose_2":10,"bodyb_2":0,"pants_1":87,"blush_3":0,"bodyb_3":-1,"torso_2":2,"sun_1":0,"bproof_2":1,"makeup_1":0,"hair_color_2":0,"beard_2":8,"decals_1":0,"blush_2":0,"eye_squint":0,"makeup_3":0,"cheeks_1":0,"torso_1":514,"arms_2":0,"sex":0,"nose_6":-10,"jaw_1":1,"skin":12}', '{}', '{}', '[{"model":"boss","status":false},{"model":"clothingManagement","status":true},{"model":"divisionManagement","status":true},{"model":"heliManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"inventoryManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Urus","status":true},{"label":"Bezn 6x6","status":true},{"label":"insurgent","status":true}]', '[]', '[{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"weapon_carbinerifle"},{"name":"radio","status":true},{"name":"pistol_ammo","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuffkey","status":true},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"fries"},{"status":true,"name":"cash"},{"status":true,"name":"carkey"},{"status":true,"name":"fruitjuicemango"},{"status":true,"name":"repairkit"},{"status":true,"name":"handcuff"}]'),
	(273, 'army', 12, 'major', 'Major', 4500, '{"arms":21,"hair_2":0,"bags_1":175,"jaw_1":-10,"shoes_1":53,"bproof_2":1,"lip_thickness":3,"glasses_2":0,"chin_1":-6,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":9,"blush_3":0,"makeup_4":0,"bproof_1":185,"skin":12,"torso_1":751,"eyebrows_2":0,"lipstick_1":0,"pants_1":130,"face_md_weight":80,"sex":0,"eyebrows_6":0,"beard_2":0,"sun_1":0,"face_1":0,"makeup_1":94,"beard_3":0,"mom":36,"chin_2":-10,"ears_2":-1,"pants_2":1,"bodyb_3":-1,"blush_2":0,"blush_1":0,"nose_2":-7,"bodyb_1":-1,"mask_2":13,"nose_4":0,"face_3":5,"complexion_1":0,"decals_2":0,"chest_2":0,"ears_1":-1,"complexion_2":0,"arms_2":0,"watches_1":-1,"age_2":0,"eyebrows_5":0,"nose_6":0,"makeup_3":56,"tshirt_1":15,"shoes_2":0,"nose_5":0,"face_2":21,"hair_color_2":28,"chain_1":112,"neck_thickness":0,"bracelets_1":-1,"eye_squint":0,"age_1":0,"dad":43,"bracelets_2":0,"blemishes_1":0,"cheeks_2":-10,"eye_color":31,"skin_md_weight":50,"moles_2":0,"sun_2":0,"makeup_2":10,"lipstick_2":0,"cheeks_1":-5,"nose_3":0,"chain_2":2,"lipstick_4":0,"eyebrows_1":0,"hair_color_1":28,"watches_2":-1,"bags_2":0,"cheeks_3":3,"mask_1":169,"nose_1":-2,"bodyb_2":0,"torso_2":0,"bodyb_4":0,"helmet_2":0,"jaw_2":-10,"blemishes_2":3,"helmet_1":-1,"beard_1":0,"chest_3":0,"decals_1":0,"beard_4":0,"chest_1":0,"chin_4":-10,"lipstick_3":0,"moles_1":0,"hair_1":81,"chin_3":-3}', '{"arms":20,"hair_2":0,"bags_1":185,"jaw_1":-10,"shoes_1":53,"bproof_2":1,"lip_thickness":3,"glasses_2":0,"chin_1":-6,"tshirt_2":0,"eyebrows_3":0,"eyebrows_4":0,"glasses_1":9,"blush_3":0,"makeup_4":0,"bproof_1":185,"skin":12,"torso_1":111,"eyebrows_2":0,"lipstick_1":0,"pants_1":130,"face_md_weight":80,"sex":0,"eyebrows_6":0,"beard_2":0,"sun_1":0,"face_1":0,"makeup_1":94,"beard_3":0,"mom":36,"chin_2":-10,"ears_2":-1,"pants_2":1,"bodyb_3":-1,"blush_2":0,"blush_1":0,"nose_2":-7,"bodyb_1":-1,"mask_2":13,"nose_4":0,"face_3":5,"complexion_1":0,"decals_2":0,"chest_2":0,"ears_1":-1,"complexion_2":0,"arms_2":0,"watches_1":-1,"age_2":0,"eyebrows_5":0,"nose_6":0,"makeup_3":56,"tshirt_1":15,"shoes_2":0,"nose_5":0,"face_2":21,"hair_color_2":28,"chain_1":112,"neck_thickness":0,"bracelets_1":-1,"eye_squint":0,"age_1":0,"dad":43,"bracelets_2":0,"blemishes_1":0,"cheeks_2":-10,"eye_color":31,"skin_md_weight":50,"moles_2":0,"sun_2":0,"makeup_2":10,"lipstick_2":0,"cheeks_1":-5,"nose_3":0,"chain_2":2,"lipstick_4":0,"eyebrows_1":0,"hair_color_1":28,"watches_2":-1,"bags_2":0,"cheeks_3":3,"mask_1":169,"nose_1":-2,"bodyb_2":0,"torso_2":3,"bodyb_4":0,"helmet_2":0,"jaw_2":-10,"blemishes_2":3,"helmet_1":119,"beard_1":0,"chest_3":0,"decals_1":0,"beard_4":0,"chest_1":0,"chin_4":-10,"lipstick_3":0,"moles_1":0,"hair_1":81,"chin_3":-3}', '{}', '{}', '[{"model":"vehiclesManagement","status":true},{"model":"boss","status":true},{"model":"heliManagement","status":true},{"model":"divisionManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"clothingManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Urus","status":true},{"label":"Bezn 6x6","status":true},{"label":"insurgent","status":true}]', '[]', '[{"name":"weapon_combatpistol","status":true},{"name":"weapon_carbinerifle","status":true},{"name":"radio","status":true},{"name":"handcuffkey","status":true},{"name":"pistol_ammo","status":true},{"name":"rifle_ammo","status":true},{"name":"handcuff","status":true},{"name":"fruitjuicemango","status":true},{"name":"fries","status":true},{"name":"weapon_snspistol","status":true},{"name":"weapon_specialcarbine","status":true},{"name":"repairkit","status":true},{"name":"carkey","status":true},{"name":"cash","status":true}]'),
	(274, 'army', 13, 'general', 'AST_CHIEF', 4800, '{"bodyb_1":-1,"tshirt_2":0,"makeup_3":0,"lip_thickness":0,"bproof_1":171,"mask_2":0,"mask_1":288,"lipstick_4":0,"dad":0,"chest_3":0,"mom":45,"bags_1":31,"pants_1":535,"cheeks_1":0,"eye_squint":0,"eyebrows_5":-8,"neck_thickness":-7,"lipstick_1":0,"bodyb_2":0,"helmet_1":119,"complexion_2":0,"chest_2":0,"jaw_1":-4,"bags_2":0,"nose_6":2,"eyebrows_2":0,"pants_2":2,"nose_4":4,"chain_2":0,"face_1":0,"sun_1":0,"beard_3":0,"beard_2":10,"cheeks_3":0,"arms":179,"age_1":0,"glasses_1":0,"jaw_2":-5,"hair_1":88,"blemishes_1":0,"beard_1":11,"face_2":21,"bodyb_4":0,"glasses_2":0,"skin_md_weight":50,"ears_2":0,"bracelets_2":0,"nose_1":-10,"sun_2":0,"chin_1":0,"chain_1":0,"eyebrows_3":0,"age_2":0,"nose_3":0,"arms_2":0,"watches_1":-1,"torso_1":1250,"chin_3":0,"moles_1":0,"hair_2":0,"skin":12,"shoes_2":4,"cheeks_2":0,"decals_1":0,"blemishes_2":0,"hair_color_2":26,"torso_2":7,"makeup_4":0,"bproof_2":2,"chin_2":0,"moles_2":0,"ears_1":0,"blush_2":0,"blush_3":0,"eyebrows_1":0,"nose_2":-5,"eye_color":3,"makeup_1":0,"chin_4":0,"bracelets_1":-1,"complexion_1":0,"hair_color_1":1,"face_md_weight":50,"face_3":5,"bodyb_3":-1,"beard_4":0,"helmet_2":0,"eyebrows_4":0,"makeup_2":0,"lipstick_2":0,"decals_2":0,"shoes_1":62,"sex":0,"nose_5":0,"blush_1":0,"lipstick_3":0,"watches_2":-1,"chest_1":0,"eyebrows_6":10,"tshirt_1":323}', '{"bodyb_1":-1,"eyebrows_4":0,"makeup_3":0,"lip_thickness":0,"bproof_1":184,"mask_2":0,"mask_1":0,"lipstick_4":0,"tshirt_1":319,"chest_3":0,"mom":21,"bags_1":0,"nose_1":-10,"moles_2":0,"eye_squint":0,"blush_1":0,"neck_thickness":10,"lipstick_1":0,"bodyb_2":0,"helmet_1":106,"complexion_2":10,"ears_2":0,"helmet_2":20,"bags_2":0,"nose_6":0,"nose_5":-1,"pants_2":2,"nose_4":10,"chain_2":0,"face_1":0,"sun_1":0,"beard_3":0,"beard_2":10,"cheeks_3":-10,"arms":38,"makeup_4":0,"glasses_1":9,"complexion_1":0,"hair_1":353,"blemishes_1":0,"beard_1":7,"face_2":21,"chest_2":0,"glasses_2":0,"skin_md_weight":50,"makeup_2":0,"age_1":0,"bodyb_4":0,"dad":0,"decals_1":0,"pants_1":535,"chain_1":386,"jaw_2":2,"nose_3":6,"watches_1":-1,"beard_4":0,"chest_1":0,"eyebrows_2":8,"moles_1":0,"hair_2":0,"skin":12,"shoes_2":4,"bodyb_3":-1,"jaw_1":-4,"age_2":0,"hair_color_2":0,"cheeks_1":5,"eyebrows_1":1,"lipstick_2":0,"chin_2":10,"chin_1":1,"ears_1":2,"blush_2":0,"blush_3":0,"torso_1":336,"nose_2":0,"eye_color":3,"makeup_1":0,"chin_4":-10,"bracelets_1":-1,"tshirt_2":0,"hair_color_1":0,"face_md_weight":55,"face_3":5,"chin_3":-4,"bracelets_2":0,"sex":0,"eyebrows_3":0,"arms_2":0,"eyebrows_5":3,"decals_2":0,"shoes_1":62,"sun_2":0,"blemishes_2":0,"bproof_2":1,"lipstick_3":0,"watches_2":-1,"torso_2":3,"eyebrows_6":0,"cheeks_2":4}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true},{"model":"divisionManagement","status":true}]', '[{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"Urus","status":true},{"label":"insurgent","status":true}]', '[]', '[{"name":"handcuffkey","status":true},{"name":"handcuff","status":true},{"name":"repairkit","status":true},{"name":"weapon_snspistol","status":true},{"name":"carkey","status":true},{"name":"weapon_pistol","status":true},{"name":"fries","status":true},{"name":"fruitjuicemango","status":true},{"name":"cash","status":true}]'),
	(275, 'army', 16, 'boss', 'GENERAL', 5000, '{"mask_2":24,"bags_1":172,"eyebrows_1":2,"skin_md_weight":50,"bodyb_3":-1,"age_2":0,"blush_1":0,"hair_2":0,"chest_2":0,"bodyb_4":0,"watches_2":-1,"eyebrows_3":0,"tshirt_2":0,"chin_4":0,"eyebrows_5":0,"ears_2":0,"watches_1":-1,"eyebrows_2":5,"face_1":0,"nose_5":0,"eye_color":9,"face_3":5,"glasses_1":8,"face_2":21,"cheeks_1":0,"glasses_2":0,"chin_1":7,"jaw_2":-1,"moles_1":0,"shoes_2":0,"arms":33,"hair_1":68,"eyebrows_4":0,"bproof_1":184,"lipstick_1":0,"blemishes_1":0,"bodyb_1":-1,"nose_2":10,"pants_1":130,"jaw_1":1,"chain_1":364,"torso_2":3,"bproof_2":1,"chain_2":1,"mask_1":178,"cheeks_3":0,"makeup_4":0,"hair_color_1":0,"dad":19,"makeup_1":0,"lipstick_2":0,"eye_squint":0,"makeup_2":0,"nose_4":1,"beard_2":8,"lip_thickness":1,"mom":28,"makeup_3":0,"arms_2":0,"sex":0,"beard_3":0,"nose_6":-10,"face_md_weight":48,"bags_2":0,"decals_1":0,"skin":12,"ears_1":-1,"chin_2":1,"neck_thickness":0,"sun_1":0,"chest_1":0,"sun_2":0,"tshirt_1":320,"chin_3":0,"blemishes_2":0,"complexion_2":0,"bodyb_2":0,"shoes_1":25,"moles_2":0,"helmet_2":0,"bracelets_1":-1,"bracelets_2":0,"nose_1":-7,"lipstick_4":0,"blush_2":0,"hair_color_2":0,"blush_3":0,"lipstick_3":0,"eyebrows_6":0,"cheeks_2":0,"decals_2":0,"nose_3":-2,"complexion_1":0,"age_1":0,"beard_4":0,"chest_3":0,"helmet_1":118,"torso_1":139,"beard_1":13,"pants_2":1}', '{}', '{}', '{}', '[{"model":"boss","status":true},{"model":"clothingManagement","status":true},{"model":"inventoryManagement","status":true},{"model":"divisionManagement","status":true},{"model":"vehiclesManagement","status":true},{"model":"heliManagement","status":true}]', '[{"label":"Urus","status":true},{"label":"FChal","status":true},{"label":"Bezn 6x6","status":true},{"label":"insurgent","status":true}]', '[]', '[{"name":"handcuffkey","status":true},{"status":true,"name":"weapon_snspistol"},{"status":true,"name":"carkey"},{"status":true,"name":"fruitjuicemango"},{"status":true,"name":"fries"},{"status":true,"name":"cash"},{"status":true,"name":"repairkit"},{"status":true,"name":"weapon_combatpistol"},{"status":true,"name":"handcuff"},{"status":true,"name":"radio"},{"status":true,"name":"pistol_ammo"},{"status":true,"name":"rifle_ammo"},{"status":true,"name":"weapon_carbinerifle"}]'),
	(276, 'offtaxi', 6, 'fsupv', 'Fleet Supervisor', 0, '{}', '{}', '{}', '{}', '[]', '[]', '[]', '[]');

-- Dumping structure for table esse.lbtablet_ambulance_accounts
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_accounts` (
  `id` varchar(100) NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `callsign` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_bulletin
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_bulletin` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `content` mediumtext NOT NULL,
  `pinned` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `1` FOREIGN KEY (`created_by`) REFERENCES `lbtablet_ambulance_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_bulletin: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_conditions
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_conditions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `severity` varchar(25) NOT NULL,
  `category_id` int(10) unsigned NOT NULL,
  `title` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `severity` (`severity`,`category_id`,`title`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `1` FOREIGN KEY (`category_id`) REFERENCES `lbtablet_ambulance_conditions_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_conditions: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_conditions_categories
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_conditions_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_conditions_categories: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_logs
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_logs` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_by` varchar(100) DEFAULT NULL,
  `related_id` varchar(500) DEFAULT NULL,
  `log_action` varchar(25) NOT NULL,
  `log_type` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `content` mediumtext NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_logs: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_profiles
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_profiles` (
  `id` varchar(100) NOT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `notes` text NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_profiles: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_profile_conditions
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_profile_conditions` (
  `profile_id` varchar(100) NOT NULL,
  `condition_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`profile_id`,`condition_id`),
  KEY `condition_id` (`condition_id`),
  CONSTRAINT `1` FOREIGN KEY (`profile_id`) REFERENCES `lbtablet_ambulance_profiles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`condition_id`) REFERENCES `lbtablet_ambulance_conditions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_profile_conditions: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_profile_tags
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_profile_tags` (
  `id` varchar(100) NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `1` FOREIGN KEY (`tag_id`) REFERENCES `lbtablet_ambulance_tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_profile_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_reports
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_reports` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_by` varchar(100) NOT NULL,
  `patient` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `report_type` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `1` FOREIGN KEY (`created_by`) REFERENCES `lbtablet_ambulance_accounts` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_reports: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_reports_attachments
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_reports_attachments` (
  `report_id` int(10) unsigned NOT NULL,
  `attachment` varchar(500) NOT NULL,
  PRIMARY KEY (`report_id`,`attachment`),
  CONSTRAINT `1` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_ambulance_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_reports_attachments: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_reports_conditions
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_reports_conditions` (
  `report_id` int(10) unsigned NOT NULL,
  `condition_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`report_id`,`condition_id`),
  KEY `condition_id` (`condition_id`),
  CONSTRAINT `1` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_ambulance_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`condition_id`) REFERENCES `lbtablet_ambulance_conditions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_reports_conditions: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_reports_doctors
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_reports_doctors` (
  `report_id` int(10) unsigned NOT NULL,
  `doctor` varchar(100) NOT NULL,
  PRIMARY KEY (`report_id`,`doctor`),
  KEY `doctor` (`doctor`),
  CONSTRAINT `1` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_ambulance_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`doctor`) REFERENCES `lbtablet_ambulance_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_reports_doctors: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_reports_tags
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_reports_tags` (
  `report_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`report_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `1` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_ambulance_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`tag_id`) REFERENCES `lbtablet_ambulance_tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_reports_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_ambulance_tags
CREATE TABLE IF NOT EXISTS `lbtablet_ambulance_tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `color` varchar(10) NOT NULL,
  `tag_type` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_ambulance_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_apps_loggedin
CREATE TABLE IF NOT EXISTS `lbtablet_apps_loggedin` (
  `tablet_id` varchar(100) NOT NULL,
  `app` varchar(25) NOT NULL,
  `account` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`tablet_id`,`app`,`account`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_apps_loggedin: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_chat_rooms
CREATE TABLE IF NOT EXISTS `lbtablet_chat_rooms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `terminal_type` varchar(50) NOT NULL,
  `label` varchar(50) NOT NULL,
  `icon` varchar(500) DEFAULT NULL,
  `private` tinyint(1) NOT NULL DEFAULT 0,
  `creator` varchar(100) NOT NULL,
  `last_message` text DEFAULT NULL,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_chat_rooms: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_chat_rooms_members
CREATE TABLE IF NOT EXISTS `lbtablet_chat_rooms_members` (
  `room_id` int(10) unsigned NOT NULL,
  `account` varchar(100) NOT NULL,
  `notifications` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`room_id`,`account`),
  CONSTRAINT `1` FOREIGN KEY (`room_id`) REFERENCES `lbtablet_chat_rooms` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_chat_rooms_members: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_chat_rooms_messages
CREATE TABLE IF NOT EXISTS `lbtablet_chat_rooms_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `room_id` int(10) unsigned NOT NULL,
  `author` varchar(100) NOT NULL,
  `message` text DEFAULT NULL,
  `attachments` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `1` FOREIGN KEY (`room_id`) REFERENCES `lbtablet_chat_rooms` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_chat_rooms_messages: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_clock_alarms
CREATE TABLE IF NOT EXISTS `lbtablet_clock_alarms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tablet_id` varchar(100) NOT NULL,
  `hours` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `minutes` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `label` varchar(50) DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `tablet_id` (`tablet_id`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_clock_alarms: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_notes
CREATE TABLE IF NOT EXISTS `lbtablet_notes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tablet_id` varchar(100) NOT NULL,
  `title` varchar(50) NOT NULL,
  `content` mediumtext NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `tablet_id` (`tablet_id`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_notes: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_notifications
CREATE TABLE IF NOT EXISTS `lbtablet_notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tablet_id` varchar(100) NOT NULL,
  `app` varchar(50) NOT NULL,
  `title` varchar(50) NOT NULL,
  `content` varchar(500) NOT NULL,
  `thumbnail` varchar(500) DEFAULT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `show_avatar` tinyint(1) NOT NULL DEFAULT 0,
  `custom_data` text DEFAULT NULL,
  `received_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `tablet_id` (`tablet_id`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_notifications: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_photos
CREATE TABLE IF NOT EXISTS `lbtablet_photos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tablet_id` varchar(100) NOT NULL,
  `link` varchar(500) DEFAULT NULL,
  `is_video` tinyint(1) DEFAULT 0,
  `size` float NOT NULL DEFAULT 0,
  `metadata` varchar(20) DEFAULT NULL,
  `is_favourite` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `tablet_id` (`tablet_id`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_photos: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_photo_albums
CREATE TABLE IF NOT EXISTS `lbtablet_photo_albums` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tablet_id` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tablet_id` (`tablet_id`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_photo_albums: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_photo_album_photos
CREATE TABLE IF NOT EXISTS `lbtablet_photo_album_photos` (
  `album_id` int(10) unsigned NOT NULL,
  `photo_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`album_id`,`photo_id`),
  KEY `photo_id` (`photo_id`),
  CONSTRAINT `1` FOREIGN KEY (`album_id`) REFERENCES `lbtablet_photo_albums` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`photo_id`) REFERENCES `lbtablet_photos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_photo_album_photos: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_accounts
CREATE TABLE IF NOT EXISTS `lbtablet_police_accounts` (
  `id` varchar(100) NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `callsign` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_bulletin
CREATE TABLE IF NOT EXISTS `lbtablet_police_bulletin` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `content` mediumtext NOT NULL,
  `pinned` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `1` FOREIGN KEY (`created_by`) REFERENCES `lbtablet_police_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_bulletin: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_cases
CREATE TABLE IF NOT EXISTS `lbtablet_police_cases` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `closed` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `1` FOREIGN KEY (`created_by`) REFERENCES `lbtablet_police_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_cases: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_cases_charges
CREATE TABLE IF NOT EXISTS `lbtablet_police_cases_charges` (
  `case_id` int(10) unsigned NOT NULL,
  `criminal` varchar(100) NOT NULL,
  `offence_id` int(10) unsigned NOT NULL,
  `charges` tinyint(3) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`case_id`,`criminal`,`offence_id`),
  KEY `offence_id` (`offence_id`),
  CONSTRAINT `1` FOREIGN KEY (`case_id`, `criminal`) REFERENCES `lbtablet_police_cases_criminals` (`case_id`, `id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`offence_id`) REFERENCES `lbtablet_police_offences` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_cases_charges: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_cases_criminals
CREATE TABLE IF NOT EXISTS `lbtablet_police_cases_criminals` (
  `case_id` int(10) unsigned NOT NULL,
  `id` varchar(100) NOT NULL,
  `fine` int(10) unsigned NOT NULL DEFAULT 0,
  `jail_time` int(10) unsigned NOT NULL DEFAULT 0,
  `fined` tinyint(1) NOT NULL DEFAULT 0,
  `jailed` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`case_id`,`id`),
  CONSTRAINT `1` FOREIGN KEY (`case_id`) REFERENCES `lbtablet_police_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_cases_criminals: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_cases_evidence
CREATE TABLE IF NOT EXISTS `lbtablet_police_cases_evidence` (
  `case_id` int(10) unsigned NOT NULL,
  `attachment` varchar(500) NOT NULL,
  PRIMARY KEY (`case_id`,`attachment`),
  CONSTRAINT `1` FOREIGN KEY (`case_id`) REFERENCES `lbtablet_police_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_cases_evidence: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_cases_involved
CREATE TABLE IF NOT EXISTS `lbtablet_police_cases_involved` (
  `case_id` int(10) unsigned NOT NULL,
  `involved` varchar(100) NOT NULL,
  `involvement` varchar(50) NOT NULL,
  PRIMARY KEY (`case_id`,`involved`),
  CONSTRAINT `1` FOREIGN KEY (`case_id`) REFERENCES `lbtablet_police_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_cases_involved: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_cases_linked_reports
CREATE TABLE IF NOT EXISTS `lbtablet_police_cases_linked_reports` (
  `case_id` int(10) unsigned NOT NULL,
  `report_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`case_id`,`report_id`),
  KEY `report_id` (`report_id`),
  CONSTRAINT `1` FOREIGN KEY (`case_id`) REFERENCES `lbtablet_police_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_police_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_cases_linked_reports: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_cases_tags
CREATE TABLE IF NOT EXISTS `lbtablet_police_cases_tags` (
  `case_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`case_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `1` FOREIGN KEY (`case_id`) REFERENCES `lbtablet_police_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`tag_id`) REFERENCES `lbtablet_police_tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_cases_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_jail
CREATE TABLE IF NOT EXISTS `lbtablet_police_jail` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `prisoner` varchar(100) NOT NULL,
  `jailed_by` varchar(100) DEFAULT NULL,
  `reason` varchar(100) NOT NULL,
  `original_time` int(10) unsigned NOT NULL,
  `jail_time` int(10) unsigned NOT NULL,
  `jailed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `related_case` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `related_case` (`related_case`),
  CONSTRAINT `1` FOREIGN KEY (`related_case`) REFERENCES `lbtablet_police_cases` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_jail: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_logs
CREATE TABLE IF NOT EXISTS `lbtablet_police_logs` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_by` varchar(100) DEFAULT NULL,
  `related_id` varchar(500) DEFAULT NULL,
  `log_action` varchar(50) NOT NULL,
  `log_type` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `content` mediumtext NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_logs: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_offences
CREATE TABLE IF NOT EXISTS `lbtablet_police_offences` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(10) unsigned NOT NULL,
  `class` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `fine` int(10) unsigned NOT NULL DEFAULT 0,
  `jail_time` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `category_id` (`category_id`,`class`,`title`),
  CONSTRAINT `1` FOREIGN KEY (`category_id`) REFERENCES `lbtablet_police_offences_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_offences: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_offences_categories
CREATE TABLE IF NOT EXISTS `lbtablet_police_offences_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_offences_categories: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_phone_unlocks
CREATE TABLE IF NOT EXISTS `lbtablet_police_phone_unlocks` (
  `phone_number` varchar(15) NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `unlocked` tinyint(1) NOT NULL DEFAULT 0,
  `finished_at` datetime NOT NULL,
  PRIMARY KEY (`phone_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_phone_unlocks: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_profiles
CREATE TABLE IF NOT EXISTS `lbtablet_police_profiles` (
  `id` varchar(100) NOT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `notes` text NOT NULL DEFAULT '',
  `profile_type` varchar(50) NOT NULL DEFAULT 'player',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_profiles: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_profile_tags
CREATE TABLE IF NOT EXISTS `lbtablet_police_profile_tags` (
  `id` varchar(100) NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `1` FOREIGN KEY (`tag_id`) REFERENCES `lbtablet_police_tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_profile_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_reports
CREATE TABLE IF NOT EXISTS `lbtablet_police_reports` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `report_type` varchar(100) NOT NULL,
  `created_by` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `1` FOREIGN KEY (`created_by`) REFERENCES `lbtablet_police_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_reports: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_reports_attachments
CREATE TABLE IF NOT EXISTS `lbtablet_police_reports_attachments` (
  `report_id` int(10) unsigned NOT NULL,
  `attachment` varchar(500) NOT NULL,
  PRIMARY KEY (`report_id`,`attachment`),
  CONSTRAINT `1` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_police_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_reports_attachments: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_reports_involved
CREATE TABLE IF NOT EXISTS `lbtablet_police_reports_involved` (
  `report_id` int(10) unsigned NOT NULL,
  `involved` varchar(100) NOT NULL,
  `involvement` varchar(50) NOT NULL,
  PRIMARY KEY (`report_id`,`involved`),
  CONSTRAINT `1` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_police_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_reports_involved: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_reports_tags
CREATE TABLE IF NOT EXISTS `lbtablet_police_reports_tags` (
  `report_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`report_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `1` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_police_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`tag_id`) REFERENCES `lbtablet_police_tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_reports_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_tags
CREATE TABLE IF NOT EXISTS `lbtablet_police_tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL,
  `color` varchar(10) NOT NULL,
  `type` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_warrants
CREATE TABLE IF NOT EXISTS `lbtablet_police_warrants` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_by` varchar(100) NOT NULL,
  `warrant_type` varchar(100) NOT NULL,
  `warrant_status` varchar(50) NOT NULL DEFAULT 'active',
  `priority` varchar(50) NOT NULL DEFAULT 'low',
  `title` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `linked_profile_id` varchar(100) DEFAULT NULL,
  `linked_profile_type` varchar(50) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `1` FOREIGN KEY (`created_by`) REFERENCES `lbtablet_police_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_warrants: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_warrants_attachments
CREATE TABLE IF NOT EXISTS `lbtablet_police_warrants_attachments` (
  `warrant_id` int(10) unsigned NOT NULL,
  `attachment` varchar(500) NOT NULL,
  PRIMARY KEY (`warrant_id`,`attachment`),
  CONSTRAINT `1` FOREIGN KEY (`warrant_id`) REFERENCES `lbtablet_police_warrants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_warrants_attachments: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_warrants_linked_reports
CREATE TABLE IF NOT EXISTS `lbtablet_police_warrants_linked_reports` (
  `warrant_id` int(10) unsigned NOT NULL,
  `report_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`warrant_id`,`report_id`),
  KEY `report_id` (`report_id`),
  CONSTRAINT `1` FOREIGN KEY (`warrant_id`) REFERENCES `lbtablet_police_warrants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`report_id`) REFERENCES `lbtablet_police_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_warrants_linked_reports: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_warrants_tags
CREATE TABLE IF NOT EXISTS `lbtablet_police_warrants_tags` (
  `warrant_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`warrant_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `1` FOREIGN KEY (`warrant_id`) REFERENCES `lbtablet_police_warrants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`tag_id`) REFERENCES `lbtablet_police_tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_warrants_tags: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_weapons
CREATE TABLE IF NOT EXISTS `lbtablet_police_weapons` (
  `serial_number` varchar(100) NOT NULL,
  `owner` varchar(100) DEFAULT NULL,
  `weapon_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`serial_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_weapons: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_wiretaps
CREATE TABLE IF NOT EXISTS `lbtablet_police_wiretaps` (
  `phone_number` varchar(15) NOT NULL,
  `creator_tablet_id` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`phone_number`),
  KEY `creator_tablet_id` (`creator_tablet_id`),
  CONSTRAINT `1` FOREIGN KEY (`creator_tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_wiretaps: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_police_wiretaps_subscribers
CREATE TABLE IF NOT EXISTS `lbtablet_police_wiretaps_subscribers` (
  `tablet_id` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  PRIMARY KEY (`tablet_id`,`phone_number`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`phone_number`) REFERENCES `lbtablet_police_wiretaps` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_police_wiretaps_subscribers: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_tablets
CREATE TABLE IF NOT EXISTS `lbtablet_tablets` (
  `id` varchar(100) NOT NULL,
  `tablet_name` varchar(50) NOT NULL,
  `settings` longtext DEFAULT NULL,
  `battery` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `is_setup` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_tablets: ~0 rows (approximately)

-- Dumping structure for table esse.lbtablet_voice_memo_recordings
CREATE TABLE IF NOT EXISTS `lbtablet_voice_memo_recordings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tablet_id` varchar(100) NOT NULL,
  `file_name` varchar(50) NOT NULL,
  `file_url` varchar(500) NOT NULL,
  `file_length` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `tablet_id` (`tablet_id`),
  CONSTRAINT `1` FOREIGN KEY (`tablet_id`) REFERENCES `lbtablet_tablets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.lbtablet_voice_memo_recordings: ~0 rows (approximately)

-- Dumping structure for table esse.lg_market
CREATE TABLE IF NOT EXISTS `lg_market` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `label` varchar(100) DEFAULT NULL,
  `amount` int(11) DEFAULT 1,
  `weight` varchar(10) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `solds` int(11) DEFAULT 0,
  `owner` varchar(100) DEFAULT NULL,
  `identifier` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.lg_market: ~0 rows (approximately)

-- Dumping structure for table esse.licenses
CREATE TABLE IF NOT EXISTS `licenses` (
  `type` varchar(60) NOT NULL,
  `label` varchar(60) NOT NULL,
  PRIMARY KEY (`type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.licenses: ~8 rows (approximately)
INSERT INTO `licenses` (`type`, `label`) VALUES
	('drive_1', 'GovahiName Mashin'),
	('drive_2', 'GovahiName Motor'),
	('drive_3', 'GovahiName Kamiyon'),
	('hunt_l1', 'Mojaveze Shekar'),
	('mojavezgun_1', 'Mojaveze Hamle Aslahe'),
	('theory_1', 'Ayin Name Ranandegi Mashin'),
	('theory_2', 'Ayin Name Ranandegi Motor'),
	('theory_3', 'Ayin Name Ranandegi Kamiyon');

-- Dumping structure for table esse.origen_doorlock
CREATE TABLE IF NOT EXISTS `origen_doorlock` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `data` longtext NOT NULL DEFAULT '[]',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=186 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- Dumping data for table esse.origen_doorlock: ~76 rows (approximately)
INSERT INTO `origen_doorlock` (`id`, `name`, `data`, `created_at`, `updated_at`) VALUES
	(2, 'Justice St1 Boss', '{"name":"Justice St1 Boss","heading":300,"groups":{"justice":10},"locked":1,"model":736699661,"lockpick":0,"passcode":"","maxDistance":1.3,"type":"normal","coords":{"x":-556.4904174804688,"y":-190.82736206054688,"z":56.43791961669922},"doorRate":"10.0","state":1,"autolock":0}', '2026-03-16 13:35:07', '2026-03-16 13:35:07'),
	(58, 'Gang OTF', '{"model":308207762,"type":"normal","name":"Gang OTF","autolock":0,"heading":150,"locked":1,"state":1,"maxDistance":1.5,"groups":{"otf":0},"doorRate":"10.0","lockpick":0,"passcode":"","coords":{"x":7.51835823059082,"y":539.52685546875,"z":176.17764282226563}}', '2026-03-18 16:25:10', '2026-03-18 16:25:10'),
	(59, 'CatCafe Door Asli', '{"type":"double","name":"CatCafe Door Asli","autolock":0,"locked":1,"state":1,"maxDistance":1.5,"groups":{"catcafe":0},"doors":[{"model":526179188,"heading":0,"coords":{"x":-581.6677856445313,"y":-1069.627197265625,"z":22.48974800109863}},{"model":-69331849,"heading":0,"coords":{"x":-580.361083984375,"y":-1069.627197265625,"z":22.48974800109863}}],"doorRate":"10.0","passcode":"","lockpick":0}', '2026-03-18 19:32:07', '2026-03-18 19:32:07'),
	(62, 'O\'Block Gang 1', '{"coords":{"x":500.17462158203127,"y":-1320.54345703125,"z":28.25339126586914},"lockpick":0,"type":"normal","doorRate":"10.0","model":-1927271438,"state":1,"heading":123,"groups":{"oblock":0},"maxDistance":11,"locked":1,"passcode":"","name":"O\'Block Gang 1","autolock":0}', '2026-03-18 21:27:23', '2026-03-18 21:27:23'),
	(63, 'O\'Block Gang 2', '{"lockpick":0,"type":"double","doors":[{"heading":342,"coords":{"x":483.2555236816406,"y":-1408.022216796875,"z":28.47087860107422},"model":-1234764774},{"heading":170,"coords":{"x":494.4595642089844,"y":-1410.86474609375,"z":28.42267608642578},"model":-1234764774}],"state":1,"groups":{"oblock":0},"doorRate":"10.0","maxDistance":7,"locked":1,"passcode":"","name":"O\'Block Gang 2","autolock":0}', '2026-03-18 21:29:20', '2026-03-18 21:29:20'),
	(68, 'CaTCafe locker', '{"locked":1,"lockpick":0,"passcode":"","type":"normal","coords":{"x":-587.3400268554688,"y":-1051.8994140625,"z":22.41300582885742},"doorRate":"10.0","model":-1283712428,"groups":{"catcafe":0},"maxDistance":1.5,"autolock":0,"name":"CaTCafe locker","state":1,"heading":90}', '2026-03-19 21:43:22', '2026-03-19 21:43:22'),
	(69, 'CaTCafe Garage', '{"locked":1,"lockpick":0,"passcode":"","type":"normal","coords":{"x":-600.9105834960938,"y":-1059.2176513671876,"z":21.72143173217773},"doorRate":"10.0","model":522844070,"groups":{"catcafe":0},"maxDistance":2.5,"autolock":0,"name":"CaTCafe Garage","state":1,"heading":270}', '2026-03-19 21:44:18', '2026-03-19 21:44:18'),
	(70, 'CaTCafe Garage 2', '{"locked":1,"lockpick":0,"passcode":"","type":"normal","coords":{"x":-600.8886108398438,"y":-1055.1314697265626,"z":22.71302795410156},"doorRate":"10.0","model":1099436502,"groups":{"catcafe":0},"maxDistance":1.2,"autolock":0,"name":"CaTCafe Garage 2","state":1,"heading":270}', '2026-03-19 21:44:40', '2026-03-19 21:44:40'),
	(71, 'CaTCafe Boss1', '{"locked":1,"lockpick":0,"passcode":"","type":"normal","coords":{"x":-575.0128173828125,"y":-1063.7833251953126,"z":26.76796531677246},"doorRate":"10.0","model":2089009131,"groups":{"catcafe":0},"maxDistance":1.5,"autolock":0,"name":"CaTCafe Boss1","state":1,"heading":90}', '2026-03-19 21:45:32', '2026-03-19 21:45:32'),
	(72, 'CaTCafe Boss1', '{"locked":1,"lockpick":0,"passcode":"","type":"normal","coords":{"x":-575.0108642578125,"y":-1062.3807373046876,"z":26.76796531677246},"doorRate":"10.0","model":2089009131,"groups":{"catcafe":0},"maxDistance":1.5,"autolock":0,"name":"CaTCafe Boss1","state":1,"heading":270}', '2026-03-19 21:45:37', '2026-03-19 21:45:37'),
	(73, 'CaTCafe Boss1', '{"locked":1,"lockpick":0,"passcode":"","type":"normal","coords":{"x":-571.7926635742188,"y":-1057.388427734375,"z":26.76796531677246},"doorRate":"10.0","model":2089009131,"groups":{"catcafe":0},"maxDistance":1.5,"autolock":0,"name":"CaTCafe Boss1","state":1,"heading":0}', '2026-03-19 21:45:42', '2026-03-19 21:45:42'),
	(75, 'lionsun Gang ', '{"groups":{"lionsun":0},"state":1,"locked":1,"coords":{"x":-844.051025390625,"y":155.9619140625,"z":66.03221130371094},"autolock":0,"passcode":"","maxDistance":7,"name":"lionsun Gang ","lockpick":0,"model":-2125423493,"doorRate":"10.0","heading":90,"type":"normal"}', '2026-03-20 00:40:12', '2026-03-20 00:40:12'),
	(76, 'lionsun Gang  1', '{"groups":{"lionsun":0},"state":1,"locked":1,"passcode":"","maxDistance":7,"name":"lionsun Gang  1","lockpick":0,"autolock":0,"doorRate":"10.0","type":"double","doors":[{"heading":291,"model":-1686014385,"coords":{"x":-816.1068115234375,"y":177.5108642578125,"z":72.82737731933594}},{"heading":291,"model":159994461,"coords":{"x":-816.7160034179688,"y":179.09796142578126,"z":72.82737731933594}}]}', '2026-03-20 00:41:16', '2026-03-20 00:41:16'),
	(78, 'lionsun Gang  2', '{"groups":{"lionsun":0},"state":1,"locked":1,"passcode":"","maxDistance":2,"name":"lionsun Gang  2","lockpick":0,"autolock":0,"doorRate":"10.0","type":"double","doors":[{"heading":21,"model":-1454760130,"coords":{"x":-796.565673828125,"y":177.22137451171876,"z":73.04045104980469}},{"heading":21,"model":1245831483,"coords":{"x":-794.505126953125,"y":178.0123748779297,"z":73.04045104980469}}]}', '2026-03-20 00:42:03', '2026-03-20 00:42:03'),
	(79, 'lionsun Gang  3', '{"groups":{"lionsun":0},"state":1,"locked":1,"passcode":"","maxDistance":2,"name":"lionsun Gang  3","lockpick":0,"autolock":0,"doorRate":"10.0","type":"double","doors":[{"heading":111,"model":-1454760130,"coords":{"x":-793.3943481445313,"y":180.50746154785157,"z":73.04045104980469}},{"heading":111,"model":1245831483,"coords":{"x":-794.185302734375,"y":182.56800842285157,"z":73.04045104980469}}]}', '2026-03-20 00:42:19', '2026-03-20 00:42:19'),
	(80, 'lionsun Gang  4', '{"groups":{"lionsun":0},"state":1,"locked":1,"coords":{"x":-806.28173828125,"y":186.0246124267578,"z":72.6240463256836},"autolock":0,"passcode":"","maxDistance":2,"name":"lionsun Gang  4","lockpick":0,"model":-1563640173,"doorRate":"10.0","heading":201,"type":"normal"}', '2026-03-20 00:42:49', '2026-03-20 00:42:49'),
	(81, 'lionsun Gang  5', '{"groups":{"lionsun":0},"state":1,"locked":1,"coords":{"x":-848.934326171875,"y":179.307861328125,"z":70.02470397949219},"autolock":0,"passcode":"","maxDistance":2,"name":"lionsun Gang  5","lockpick":0,"model":-1568354151,"doorRate":"10.0","heading":265,"type":"normal"}', '2026-03-20 00:43:19', '2026-03-20 00:43:19'),
	(115, 'mechanic', '{"lockpick":0,"groups":{"mechanic":0},"locked":1,"doors":[{"heading":230,"model":-1628380111,"coords":{"x":79.11006927490235,"y":-1733.189697265625,"z":34.00908279418945}},{"heading":50,"model":-1628380111,"coords":{"x":80.7812728881836,"y":-1731.19775390625,"z":34.00908279418945}}],"maxDistance":1.5,"name":"mechanic","autolock":0,"passcode":"","type":"double","doorRate":"10.0","state":1}', '2026-03-24 17:52:55', '2026-03-24 17:52:55'),
	(116, 'mechanic', '{"lockpick":0,"groups":{"mechanic":0},"locked":1,"doors":[{"heading":140,"model":-1628380111,"coords":{"x":72.87049865722656,"y":-1789.8319091796876,"z":29.77043342590332}},{"heading":320,"model":-1628380111,"coords":{"x":74.86224365234375,"y":-1791.5030517578126,"z":29.77043342590332}}],"maxDistance":1.5,"name":"mechanic","autolock":0,"passcode":"","type":"double","doorRate":"10.0","state":1}', '2026-03-24 17:54:10', '2026-03-24 17:54:10'),
	(117, 'mechanic', '{"heading":230,"model":1932856522,"locked":1,"maxDistance":1.2,"name":"mechanic","autolock":0,"passcode":"","coords":{"x":88.61204528808594,"y":-1745.2947998046876,"z":30.23607063293457},"type":"normal","doorRate":"10.0","groups":{"mechanic":0},"lockpick":0,"state":1}', '2026-03-24 17:55:11', '2026-03-24 17:55:11'),
	(118, 'mechanic', '{"heading":320,"model":-2023754432,"locked":1,"maxDistance":1.2,"name":"mechanic","autolock":0,"passcode":"","coords":{"x":80.31719207763672,"y":-1743.67236328125,"z":29.75958442687988},"type":"normal","doorRate":"10.0","groups":{"mechanic":0},"lockpick":0,"state":1}', '2026-03-24 17:55:33', '2026-03-24 17:55:33'),
	(119, 'Novafamily', '{"state":1,"lockpick":0,"doors":[{"coords":{"x":-1528.8773193359376,"y":-40.91020584106445,"z":57.47461318969726},"model":-1918480350,"heading":14},{"coords":{"x":-1534.178955078125,"y":-42.26300430297851,"z":57.47746658325195},"model":-349730013,"heading":14}],"groups":{"novafamily":0},"type":"double","name":"Novafamily","maxDistance":3,"locked":1,"doorRate":"10.0","passcode":"","autolock":0}', '2026-03-25 20:04:04', '2026-03-25 20:04:04'),
	(120, 'Mafia Door 1', '{"groups":{"mafia":0},"model":-2125423493,"coords":{"x":-1474.12890625,"y":68.38936614990235,"z":52.5270881652832},"passcode":"","locked":0,"doorRate":"10.0","name":"Mafia Door 1","lockpick":0,"maxDistance":6,"heading":5,"state":0,"autolock":0,"type":"normal"}', '2026-03-25 23:40:27', '2026-03-25 23:40:27'),
	(121, 'Mafia Door 2', '{"groups":{"mafia":0},"model":-1859471240,"coords":{"x":-1462.425048828125,"y":65.71588134765625,"z":53.38676071166992},"passcode":"","locked":1,"doorRate":"10.0","name":"Mafia Door 2","lockpick":0,"maxDistance":6,"heading":9,"state":1,"autolock":0,"type":"normal"}', '2026-03-25 23:41:17', '2026-03-25 23:41:17'),
	(122, 'Mafia Door 3', '{"groups":{"mafia":0},"model":-1859471240,"coords":{"x":-1441.7266845703126,"y":171.9103546142578,"z":56.06493759155273},"passcode":"","locked":1,"doorRate":"10.0","name":"Mafia Door 3","lockpick":0,"maxDistance":1.5,"heading":61,"state":1,"autolock":0,"type":"normal"}', '2026-03-25 23:42:08', '2026-03-25 23:42:08'),
	(123, 'Mafia Door 4', '{"groups":{"mafia":0},"model":-1859471240,"coords":{"x":-1434.00634765625,"y":235.0129852294922,"z":60.37110137939453},"passcode":"","locked":1,"doorRate":"10.0","name":"Mafia Door 4","lockpick":0,"maxDistance":1.5,"heading":129,"state":1,"autolock":0,"type":"normal"}', '2026-03-25 23:42:43', '2026-03-25 23:42:43'),
	(124, 'Mafia Door 5', '{"groups":{"mafia":0},"model":-1859471240,"coords":{"x":-1578.3712158203126,"y":153.20703125,"z":58.96854782104492},"passcode":"","locked":1,"doorRate":"10.0","name":"Mafia Door 5","lockpick":0,"maxDistance":1.5,"heading":204,"state":1,"autolock":0,"type":"normal"}', '2026-03-25 23:43:26', '2026-03-25 23:43:26'),
	(125, 'Mafia Door 6', '{"groups":{"mafia":0},"model":-2125423493,"coords":{"x":-1616.23193359375,"y":79.7791976928711,"z":60.77870178222656},"passcode":"","locked":0,"doorRate":"10.0","name":"Mafia Door 6","lockpick":0,"maxDistance":6,"heading":329,"state":0,"autolock":0,"type":"normal"}', '2026-03-25 23:44:09', '2026-03-25 23:44:09'),
	(134, 'government Door 1', '{"lockpick":0,"locked":1,"type":"double","state":1,"maxDistance":5,"passcode":"","doorRate":"10.0","autolock":0,"groups":{"government":0},"name":"government Door 1","doors":[{"coords":{"x":-408.9861755371094,"y":1168.83203125,"z":326.7022705078125},"heading":346,"model":-585720859},{"coords":{"x":-416.5018005371094,"y":1171.1224365234376,"z":326.7022705078125},"heading":160,"model":-585720859}]}', '2026-03-26 22:40:41', '2026-03-26 22:40:41'),
	(136, 'government Door 2', '{"lockpick":0,"locked":1,"type":"double","state":1,"maxDistance":1.5,"passcode":"","doorRate":"10.0","autolock":0,"groups":{"government":0},"name":"government Door 2","doors":[{"coords":{"x":-481.8292541503906,"y":1125.607177734375,"z":320.3977966308594},"heading":164,"model":496827504},{"coords":{"x":-484.3147888183594,"y":1126.3480224609376,"z":320.3984680175781},"heading":344,"model":-1719012280}]}', '2026-03-26 22:41:58', '2026-03-26 22:41:58'),
	(137, 'government Door 3', '{"lockpick":0,"model":2003255600,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":343,"name":"government Door 3","coords":{"x":-489.33697509765627,"y":1113.2701416015626,"z":334.06610107421877}}', '2026-03-26 22:43:20', '2026-03-26 22:43:20'),
	(138, 'government Door 4', '{"lockpick":0,"model":2003255600,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":71,"name":"government Door 4","coords":{"x":-488.17254638671877,"y":1109.7218017578126,"z":334.04681396484377}}', '2026-03-26 22:44:17', '2026-03-26 22:44:17'),
	(139, 'government Door 5', '{"lockpick":0,"model":2003255600,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":251,"name":"government Door 5","coords":{"x":-492.49188232421877,"y":1107.2745361328126,"z":334.0447692871094}}', '2026-03-26 22:44:36', '2026-03-26 22:44:36'),
	(140, 'government Door 6', '{"lockpick":0,"model":2003255600,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":71,"name":"government Door 6","coords":{"x":-489.43035888671877,"y":1105.7286376953126,"z":334.04681396484377}}', '2026-03-26 22:44:50', '2026-03-26 22:44:50'),
	(141, 'government Door 8', '{"lockpick":0,"model":368292017,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":252,"name":"government Door 8","coords":{"x":-480.7762451171875,"y":1111.6650390625,"z":335.0820617675781}}', '2026-03-26 22:45:46', '2026-03-26 22:45:46'),
	(142, 'government Door 9', '{"lockpick":0,"model":1964863235,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":343,"name":"government Door 9","coords":{"x":-491.5248107910156,"y":1095.6292724609376,"z":335.3182678222656}}', '2026-03-26 22:46:12', '2026-03-26 22:46:12'),
	(143, 'government Door 10', '{"lockpick":0,"model":368292017,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":70,"name":"government Door 10","coords":{"x":-484.9419860839844,"y":1099.3321533203126,"z":334.94195556640627}}', '2026-03-26 22:46:24', '2026-03-26 22:46:24'),
	(144, 'government Door 11', '{"lockpick":0,"locked":1,"type":"double","state":1,"maxDistance":1.5,"passcode":"","doorRate":"10.0","autolock":0,"groups":{"government":0},"name":"government Door 11","doors":[{"coords":{"x":-463.334228515625,"y":1100.2587890625,"z":335.697509765625},"heading":254,"model":912677436},{"coords":{"x":-463.9211730957031,"y":1098.3009033203126,"z":335.697509765625},"heading":74,"model":912677436}]}', '2026-03-26 22:46:50', '2026-03-26 22:46:50'),
	(146, 'government Door 12', '{"lockpick":0,"locked":1,"type":"double","state":1,"maxDistance":1.5,"passcode":"","doorRate":"10.0","autolock":0,"groups":{"government":0},"name":"government Door 12","doors":[{"coords":{"x":-468.9486083984375,"y":1082.3104248046876,"z":335.7154235839844},"heading":253,"model":912677436},{"coords":{"x":-469.5462951660156,"y":1080.3568115234376,"z":335.7154235839844},"heading":73,"model":912677436}]}', '2026-03-26 22:50:32', '2026-03-26 22:50:32'),
	(147, 'government Door 13', '{"lockpick":0,"locked":1,"type":"double","state":1,"maxDistance":1.5,"passcode":"","doorRate":"10.0","autolock":0,"groups":{"government":0},"name":"government Door 13","doors":[{"coords":{"x":-409.1495666503906,"y":1084.31396484375,"z":335.5414733886719},"heading":254,"model":912677436},{"coords":{"x":-409.7499694824219,"y":1082.3616943359376,"z":335.54266357421877},"heading":74,"model":912677436}]}', '2026-03-26 22:51:20', '2026-03-26 22:51:20'),
	(148, 'government Door 14', '{"lockpick":0,"model":-543490328,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":344,"name":"government Door 14","coords":{"x":-400.6101989746094,"y":1086.1536865234376,"z":335.0601806640625}}', '2026-03-26 22:51:31', '2026-03-26 22:51:31'),
	(149, 'government Door 15', '{"lockpick":0,"model":-543490328,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":345,"name":"government Door 15","coords":{"x":-403.2129821777344,"y":1076.9193115234376,"z":335.053955078125}}', '2026-03-26 22:51:39', '2026-03-26 22:51:39'),
	(150, 'government Door 16', '{"lockpick":0,"model":-543490328,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":346,"name":"government Door 16","coords":{"x":-391.6849365234375,"y":1083.6376953125,"z":335.06048583984377}}', '2026-03-26 22:51:49', '2026-03-26 22:51:49'),
	(152, 'government Door 17', '{"lockpick":0,"locked":1,"type":"double","state":1,"maxDistance":1.5,"passcode":"gov","doorRate":"10.0","autolock":0,"name":"government Door 17","doors":[{"coords":{"x":-392.44696044921877,"y":1077.011962890625,"z":335.56304931640627},"heading":74,"model":-1061779912},{"coords":{"x":-391.8808898925781,"y":1079.0836181640626,"z":335.56304931640627},"heading":254,"model":-1061779912}]}', '2026-03-26 22:53:13', '2026-03-26 22:53:13'),
	(153, 'government Door 18', '{"lockpick":0,"model":-1784516574,"locked":1,"type":"normal","state":1,"maxDistance":1.5,"passcode":"7585","doorRate":"10.0","autolock":0,"heading":346,"name":"government Door 18","coords":{"x":-385.88677978515627,"y":1080.87841796875,"z":333.9831237792969}}', '2026-03-26 22:55:47', '2026-03-26 22:55:47'),
	(154, 'government Door 19', '{"lockpick":0,"locked":1,"type":"double","state":1,"maxDistance":1.5,"passcode":"7585","doorRate":"10.0","autolock":0,"groups":{"government":0},"name":"government Door 19","doors":[{"coords":{"x":-414.99151611328127,"y":1093.3885498046876,"z":329.87860107421877},"heading":73,"model":-211227748},{"coords":{"x":-414.4344787597656,"y":1095.2769775390626,"z":329.87860107421877},"heading":253,"model":-211227748}]}', '2026-03-26 23:00:09', '2026-03-26 23:00:09'),
	(155, 'government Door 20', '{"lockpick":0,"model":129111086,"locked":1,"type":"normal","state":1,"groups":{"government":0},"passcode":"7585","doorRate":"10.0","autolock":0,"maxDistance":1.5,"heading":343,"name":"government Door 20","coords":{"x":-440.8081359863281,"y":1078.8431396484376,"z":329.9057312011719}}', '2026-03-26 23:01:43', '2026-03-26 23:01:43'),
	(156, 'CCL LOCKDOOR 1', '{"doorRate":"10.0","lockpick":0,"coords":{"x":127.95006561279297,"y":-1298.506591796875,"z":29.41962242126465},"groups":{"ccl":0},"heading":30,"state":0,"model":-1116041313,"maxDistance":1.5,"passcode":"","locked":0,"name":"CCL LOCKDOOR 1","type":"normal","autolock":0}', '2026-03-30 00:58:53', '2026-03-30 00:58:53'),
	(157, 'CCL LOCKDOOR 2', '{"doorRate":"10.0","lockpick":0,"coords":{"x":116.2277603149414,"y":-1294.592529296875,"z":29.43598937988281},"groups":{"ccl":0},"heading":300,"state":0,"model":390840000,"maxDistance":1.5,"passcode":"","locked":0,"name":"CCL LOCKDOOR 2","type":"normal","autolock":0}', '2026-03-30 00:59:22', '2026-03-30 00:59:22'),
	(158, 'CCL LOCKDOOR 3', '{"doorRate":"10.0","lockpick":0,"coords":{"x":113.41009521484375,"y":-1296.260009765625,"z":29.43598937988281},"groups":{"ccl":0},"heading":300,"state":0,"model":390840000,"maxDistance":1.5,"passcode":"","locked":0,"name":"CCL LOCKDOOR 3","type":"normal","autolock":0}', '2026-03-30 00:59:36', '2026-03-30 00:59:36'),
	(159, 'CCL LOCKDOOR 4', '{"doorRate":"10.0","lockpick":0,"coords":{"x":99.08306884765625,"y":-1293.6890869140626,"z":29.44040489196777},"groups":{"ccl":0},"heading":30,"state":0,"model":390840000,"maxDistance":1.5,"passcode":"","locked":0,"name":"CCL LOCKDOOR 4","type":"normal","autolock":0}', '2026-03-30 01:00:04', '2026-03-30 01:00:04'),
	(160, 'CCL LOCKDOOR 5', '{"doorRate":"10.0","lockpick":0,"coords":{"x":96.09197235107422,"y":-1284.853759765625,"z":29.43878364562988},"groups":{"ccl":0},"heading":210,"state":1,"model":1695461688,"maxDistance":1.5,"passcode":"","locked":1,"name":"CCL LOCKDOOR 5","type":"normal","autolock":0}', '2026-03-30 01:00:25', '2026-03-30 01:00:25'),
	(161, 'Police jail', '{"state":1,"heading":90,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":419.250244140625,"y":-998.4273681640625,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:23:20', '2026-03-30 04:23:20'),
	(162, 'Police jail', '{"state":1,"heading":90,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":419.250244140625,"y":-1002.3645629882813,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:23:47', '2026-03-30 04:23:47'),
	(163, 'Police jail', '{"state":1,"heading":90,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":419.250244140625,"y":-1006.3005981445313,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:23:57', '2026-03-30 04:23:57'),
	(164, 'Police jail', '{"state":1,"heading":90,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":419.250244140625,"y":-1010.2393798828125,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:24:45', '2026-03-30 04:24:45'),
	(165, 'Police jail', '{"state":1,"heading":360,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":424.802001953125,"y":-1014.20458984375,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:24:54', '2026-03-30 04:24:54'),
	(166, 'Police jail', '{"state":1,"heading":360,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":431.88677978515627,"y":-1014.2141723632813,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:25:04', '2026-03-30 04:25:04'),
	(167, 'Police jail', '{"state":1,"heading":270,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":434.46307373046877,"y":-1013.236328125,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:25:11', '2026-03-30 04:25:11'),
	(168, 'Police jail', '{"state":1,"heading":270,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":434.46307373046877,"y":-1009.3033447265625,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:25:19', '2026-03-30 04:25:19'),
	(169, 'Police jail', '{"state":1,"heading":270,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":434.46307373046877,"y":-1005.3602905273438,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:25:28', '2026-03-30 04:25:28'),
	(170, 'Police jail', '{"state":1,"heading":270,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":434.46307373046877,"y":-1001.4127807617188,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:25:40', '2026-03-30 04:25:40'),
	(171, 'Police jail', '{"state":1,"heading":270,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":434.58203125,"y":-996.9588623046875,"z":23.02012252807617},"type":"normal","model":-124677845}', '2026-03-30 04:25:48', '2026-03-30 04:25:48'),
	(172, 'Police jail', '{"state":1,"heading":90,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":420.0200500488281,"y":-992.85693359375,"z":23.01223182678222},"type":"normal","model":-631146285}', '2026-03-30 04:25:58', '2026-03-30 04:25:58'),
	(173, 'Police jail', '{"state":1,"heading":89,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"Police jail","autolock":0,"groups":{"police":0},"locked":1,"coords":{"x":419.9991760253906,"y":-990.2850341796875,"z":23.01372337341308},"type":"normal","model":-631146285}', '2026-03-30 04:26:14', '2026-03-30 04:26:14'),
	(174, 'ambulance salon', '{"state":1,"maxDistance":1.4,"lockpick":0,"passcode":"","name":"ambulance salon","autolock":0,"groups":{"ambulance":0},"locked":1,"doorRate":"10.0","type":"double","doors":[{"coords":{"x":-670.0550537109375,"y":329.5765075683594,"z":83.11161804199219},"heading":355,"model":1767687007},{"coords":{"x":-672.3507690429688,"y":329.7773742675781,"z":83.11161804199219},"heading":175,"model":1767687007}]}', '2026-03-30 04:32:48', '2026-03-30 04:32:48'),
	(175, 'ambulance salon', '{"state":1,"maxDistance":1.4,"lockpick":0,"passcode":"","name":"ambulance salon","autolock":0,"groups":{"ambulance":0},"locked":1,"doorRate":"10.0","type":"double","doors":[{"coords":{"x":-704.8607788085938,"y":316.9186096191406,"z":85.36797332763672},"heading":355,"model":1767687007},{"coords":{"x":-707.1543579101563,"y":317.1192932128906,"z":85.36797332763672},"heading":175,"model":1767687007}]}', '2026-03-30 04:33:43', '2026-03-30 04:33:43'),
	(176, 'ambulance salon', '{"state":1,"maxDistance":1.4,"lockpick":0,"passcode":"","name":"ambulance salon","autolock":0,"groups":{"ambulance":0},"locked":1,"doorRate":"10.0","type":"double","doors":[{"coords":{"x":-711.1941528320313,"y":320.160888671875,"z":85.36897277832031},"heading":355,"model":1767687007},{"coords":{"x":-713.4896240234375,"y":320.3617248535156,"z":85.36897277832031},"heading":175,"model":1767687007}]}', '2026-03-30 04:33:54', '2026-03-30 04:33:54'),
	(177, 'ambulance salon', '{"state":1,"heading":40,"maxDistance":1.2,"lockpick":0,"doorRate":"10.0","passcode":"","name":"ambulance salon","autolock":0,"groups":{"ambulance":0},"locked":1,"coords":{"x":-714.7286376953125,"y":319.65838623046877,"z":85.3702392578125},"type":"normal","model":-979656581}', '2026-03-30 04:34:18', '2026-03-30 04:34:18'),
	(178, 'ambulance bala', '{"locked":1,"state":1,"autolock":0,"doorRate":"10.0","maxDistance":1.2,"coords":{"x":-687.53076171875,"y":331.1067810058594,"z":92.7741928100586},"model":-979656581,"lockpick":0,"groups":{"ambulance":0},"name":"ambulance bala","passcode":"","heading":175,"type":"normal"}', '2026-03-30 10:19:23', '2026-03-30 10:19:23'),
	(179, 'Taxi', '{"doorRate":"10.0","autolock":0,"maxDistance":1.7,"doors":[{"coords":{"x":-815.6972045898438,"y":-1348.179443359375,"z":5.30793142318725},"heading":231,"model":-1821777087},{"coords":{"x":-814.0609130859375,"y":-1346.1588134765626,"z":5.30793142318725},"heading":51,"model":-1821777087}],"name":"Taxi","groups":{"taxi":0},"type":"double","lockpick":0,"locked":1,"passcode":"","state":1}', '2026-04-01 10:59:56', '2026-04-01 10:59:56'),
	(180, 'Suprano DoorLock 1 ', '{"doors":[{"coords":{"x":-107.19341278076172,"y":851.283203125,"z":235.82801818847657},"model":-1249591818,"heading":156},{"coords":{"x":-102.19396209716797,"y":849.0048828125,"z":235.82801818847657},"model":546378757,"heading":156}],"lockpick":0,"name":"Suprano DoorLock 1 ","type":"double","passcode":"","groups":{"suprano":0},"state":0,"doorRate":"10.0","autolock":0,"maxDistance":6,"locked":0}', '2026-04-01 15:34:47', '2026-04-01 15:34:47'),
	(181, 'Supranos doorlock 1', '{"passcode":"","lockpick":0,"name":"Supranos doorlock 1","type":"double","autolock":0,"groups":{"supranos ":0},"locked":0,"doorRate":"10.0","state":0,"maxDistance":5,"doors":[{"coords":{"x":-137.79905700683595,"y":973.7088623046875,"z":236.11431884765626},"model":546378757,"heading":336},{"coords":{"x":-132.78854370117188,"y":971.500244140625,"z":236.11431884765626},"model":-1249591818,"heading":336}]}', '2026-04-01 15:55:39', '2026-04-01 15:55:39'),
	(183, 'bimarestan_oclub', '{"name":"bimarestan_oclub","locked":1,"autolock":0,"doorRate":"10.0","doors":[{"model":1942545850,"heading":355,"coords":{"x":-690.325927734375,"y":315.656005859375,"z":82.0799560546875}},{"model":1942545850,"heading":175,"coords":{"x":-688.0799560546875,"y":315.4595031738281,"z":82.0799560546875}}],"lockpick":0,"passcode":"","type":"double","groups":{"ambulance":0,"oclub":0},"state":1,"maxDistance":1.2}', '2026-04-02 09:39:06', '2026-04-02 09:39:06'),
	(184, 'bimarestan_oclub', '{"name":"bimarestan_oclub","locked":1,"autolock":0,"doorRate":"10.0","doors":[{"model":-2117893713,"heading":85,"coords":{"x":-685.4826049804688,"y":316.67388916015627,"z":82.08256530761719}},{"model":-2117893713,"heading":265,"coords":{"x":-685.25244140625,"y":319.30499267578127,"z":82.08256530761719}}],"lockpick":0,"passcode":"","type":"double","groups":{"ambulance":0,"oclub":0},"state":1,"maxDistance":1.2}', '2026-04-02 09:39:43', '2026-04-02 09:39:43'),
	(185, 'taxi st1 boss', '{"lockpick":0,"doorRate":"10.0","type":"normal","passcode":"","name":"taxi st1 boss","locked":1,"maxDistance":1.5,"state":1,"heading":233,"groups":{"taxi":0},"coords":{"x":-805.9490356445313,"y":-1354.542724609375,"z":8.70839977264404},"model":-1994741676,"autolock":0}', '2026-04-02 21:10:42', '2026-04-02 21:10:42');

-- Dumping structure for table esse.owned_shops
CREATE TABLE IF NOT EXISTS `owned_shops` (
  `number` int(11) NOT NULL,
  `owner` varchar(250) DEFAULT '{"name":"Government","identifier":"government"}',
  `name` varchar(30) DEFAULT 'Shop',
  `money` int(11) DEFAULT 0,
  `inventory` varchar(250) DEFAULT '{}'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.owned_shops: ~20 rows (approximately)
INSERT INTO `owned_shops` (`number`, `owner`, `name`, `money`, `inventory`) VALUES
	(1, 'government', 'Government', 0, '{"bread":0,"water":981,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":989,"cigarette":0,"chips":993,"cocacola":986,"lighter":0,"flour":0,"sprite":998,"cream":0}'),
	(2, 'government', 'Government', 0, '{"bread":0,"water":986,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":995,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(3, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(4, 'government', 'Government', 0, '{"bread":0,"water":950,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(5, 'government', 'Government', 0, '{"bread":0,"water":999,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(6, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(7, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(8, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(9, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(10, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(11, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(12, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(14, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(15, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(16, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(17, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(18, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(20, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(13, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}'),
	(19, 'government', 'Government', 0, '{"bread":0,"water":1000,"sandwitch":0,"fishingrod":0,"egg":0,"chocolate":0,"cheese":0,"fanta":1000,"cigarette":0,"chips":1000,"cocacola":0,"lighter":0,"flour":0,"sprite":1000,"cream":0}');

-- Dumping structure for table esse.owned_vehicles
CREATE TABLE IF NOT EXISTS `owned_vehicles` (
  `owner` varchar(30) NOT NULL,
  `plate` varchar(12) NOT NULL,
  `vehicle` longtext NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'car',
  `stored` tinyint(1) NOT NULL DEFAULT 0,
  `job` varchar(20) DEFAULT NULL,
  `damage` longtext DEFAULT NULL,
  `body_damage` varchar(50) NOT NULL DEFAULT '1000',
  `parking` varchar(50) DEFAULT 'Garage 1',
  `engine_damage` varchar(50) DEFAULT '1000',
  `Profile_Pic` text DEFAULT './img/unknowncar.png',
  `WantedLevel` text DEFAULT 'standard',
  `tag` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `vehicleData` text DEFAULT NULL,
  `chopped` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`plate`) USING BTREE,
  KEY `identifier` (`owner`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.owned_vehicles: ~0 rows (approximately)

-- Dumping structure for table esse.phone_backups
CREATE TABLE IF NOT EXISTS `phone_backups` (
  `id` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  PRIMARY KEY (`id`,`phone_number`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_backups_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_backups: ~0 rows (approximately)

-- Dumping structure for table esse.phone_clock_alarms
CREATE TABLE IF NOT EXISTS `phone_clock_alarms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `hours` int(2) NOT NULL DEFAULT 0,
  `minutes` int(2) NOT NULL DEFAULT 0,
  `label` varchar(50) DEFAULT NULL,
  `enabled` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`,`phone_number`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_clock_alarms_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_clock_alarms: ~0 rows (approximately)

-- Dumping structure for table esse.phone_crypto
CREATE TABLE IF NOT EXISTS `phone_crypto` (
  `id` varchar(100) NOT NULL,
  `coin` varchar(15) NOT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `invested` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`,`coin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_crypto: ~0 rows (approximately)

-- Dumping structure for table esse.phone_crypto_coins
CREATE TABLE IF NOT EXISTS `phone_crypto_coins` (
  `coin` varchar(15) NOT NULL,
  `coin_value` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`coin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_crypto_coins: ~0 rows (approximately)

-- Dumping structure for table esse.phone_darkchat_accounts
CREATE TABLE IF NOT EXISTS `phone_darkchat_accounts` (
  `phone_number` varchar(15) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(100) NOT NULL,
  PRIMARY KEY (`username`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_darkchat_accounts_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_darkchat_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_darkchat_channels
CREATE TABLE IF NOT EXISTS `phone_darkchat_channels` (
  `name` varchar(50) NOT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_darkchat_channels: ~0 rows (approximately)

-- Dumping structure for table esse.phone_darkchat_members
CREATE TABLE IF NOT EXISTS `phone_darkchat_members` (
  `channel_name` varchar(50) NOT NULL,
  `username` varchar(20) NOT NULL,
  PRIMARY KEY (`channel_name`,`username`),
  KEY `username` (`username`),
  CONSTRAINT `phone_darkchat_members_ibfk_1` FOREIGN KEY (`channel_name`) REFERENCES `phone_darkchat_channels` (`name`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_darkchat_members_ibfk_2` FOREIGN KEY (`username`) REFERENCES `phone_darkchat_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_darkchat_members: ~0 rows (approximately)

-- Dumping structure for table esse.phone_darkchat_messages
CREATE TABLE IF NOT EXISTS `phone_darkchat_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `channel` varchar(50) NOT NULL,
  `sender` varchar(20) NOT NULL,
  `content` varchar(1000) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `channel` (`channel`),
  KEY `sender` (`sender`),
  CONSTRAINT `phone_darkchat_messages_ibfk_1` FOREIGN KEY (`channel`) REFERENCES `phone_darkchat_channels` (`name`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_darkchat_messages_ibfk_2` FOREIGN KEY (`sender`) REFERENCES `phone_darkchat_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_darkchat_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_accounts
CREATE TABLE IF NOT EXISTS `phone_instagram_accounts` (
  `display_name` varchar(30) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(100) NOT NULL,
  `profile_image` varchar(500) DEFAULT NULL,
  `bio` varchar(100) DEFAULT NULL,
  `post_count` int(11) NOT NULL DEFAULT 0,
  `story_count` int(11) NOT NULL DEFAULT 0,
  `follower_count` int(11) NOT NULL DEFAULT 0,
  `following_count` int(11) NOT NULL DEFAULT 0,
  `phone_number` varchar(15) NOT NULL,
  `private` tinyint(1) DEFAULT 0,
  `verified` tinyint(1) DEFAULT 0,
  `date_joined` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`username`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_instagram_accounts_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_comments
CREATE TABLE IF NOT EXISTS `phone_instagram_comments` (
  `id` varchar(10) NOT NULL,
  `post_id` varchar(50) NOT NULL,
  `username` varchar(20) NOT NULL,
  `comment` varchar(500) NOT NULL DEFAULT '',
  `like_count` int(11) NOT NULL DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `username` (`username`),
  CONSTRAINT `phone_instagram_comments_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `phone_instagram_posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `phone_instagram_comments_ibfk_2` FOREIGN KEY (`username`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_comments: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_follows
CREATE TABLE IF NOT EXISTS `phone_instagram_follows` (
  `followed` varchar(20) NOT NULL,
  `follower` varchar(20) NOT NULL,
  PRIMARY KEY (`followed`,`follower`),
  KEY `follower` (`follower`),
  CONSTRAINT `phone_instagram_follows_ibfk_1` FOREIGN KEY (`followed`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_instagram_follows_ibfk_2` FOREIGN KEY (`follower`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_follows: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_follow_requests
CREATE TABLE IF NOT EXISTS `phone_instagram_follow_requests` (
  `requester` varchar(20) NOT NULL,
  `requestee` varchar(20) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`requester`,`requestee`),
  KEY `requestee` (`requestee`),
  CONSTRAINT `phone_instagram_follow_requests_ibfk_1` FOREIGN KEY (`requester`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_instagram_follow_requests_ibfk_2` FOREIGN KEY (`requestee`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_follow_requests: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_likes
CREATE TABLE IF NOT EXISTS `phone_instagram_likes` (
  `id` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `is_comment` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`,`username`),
  KEY `username` (`username`),
  CONSTRAINT `phone_instagram_likes_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_likes: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_messages
CREATE TABLE IF NOT EXISTS `phone_instagram_messages` (
  `id` varchar(10) NOT NULL,
  `sender` varchar(20) NOT NULL,
  `recipient` varchar(20) NOT NULL,
  `content` varchar(1000) DEFAULT NULL,
  `attachments` text DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `sender` (`sender`),
  KEY `recipient` (`recipient`),
  CONSTRAINT `phone_instagram_messages_ibfk_1` FOREIGN KEY (`sender`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_instagram_messages_ibfk_2` FOREIGN KEY (`recipient`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_notifications
CREATE TABLE IF NOT EXISTS `phone_instagram_notifications` (
  `id` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `from` varchar(20) NOT NULL,
  `type` varchar(20) NOT NULL,
  `post_id` varchar(50) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  KEY `from` (`from`),
  CONSTRAINT `phone_instagram_notifications_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_instagram_notifications_ibfk_2` FOREIGN KEY (`from`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_notifications: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_posts
CREATE TABLE IF NOT EXISTS `phone_instagram_posts` (
  `id` varchar(10) NOT NULL,
  `media` text DEFAULT NULL,
  `caption` varchar(500) NOT NULL DEFAULT '',
  `location` varchar(50) DEFAULT NULL,
  `like_count` int(11) NOT NULL DEFAULT 0,
  `comment_count` int(11) NOT NULL DEFAULT 0,
  `username` varchar(20) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  CONSTRAINT `phone_instagram_posts_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_posts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_stories
CREATE TABLE IF NOT EXISTS `phone_instagram_stories` (
  `id` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `image` varchar(500) NOT NULL,
  `metadata` longtext DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  CONSTRAINT `phone_instagram_stories_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_stories: ~0 rows (approximately)

-- Dumping structure for table esse.phone_instagram_stories_views
CREATE TABLE IF NOT EXISTS `phone_instagram_stories_views` (
  `story_id` varchar(50) NOT NULL,
  `viewer` varchar(20) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`story_id`,`viewer`),
  KEY `viewer` (`viewer`),
  CONSTRAINT `phone_instagram_stories_views_ibfk_1` FOREIGN KEY (`story_id`) REFERENCES `phone_instagram_stories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `phone_instagram_stories_views_ibfk_2` FOREIGN KEY (`viewer`) REFERENCES `phone_instagram_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_instagram_stories_views: ~0 rows (approximately)

-- Dumping structure for table esse.phone_last_phone
CREATE TABLE IF NOT EXISTS `phone_last_phone` (
  `id` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_last_phone_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_last_phone: ~0 rows (approximately)

-- Dumping structure for table esse.phone_logged_in_accounts
CREATE TABLE IF NOT EXISTS `phone_logged_in_accounts` (
  `phone_number` varchar(15) NOT NULL,
  `app` varchar(50) NOT NULL,
  `username` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`phone_number`,`app`,`username`),
  CONSTRAINT `phone_logged_in_accounts_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_logged_in_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_mail_accounts
CREATE TABLE IF NOT EXISTS `phone_mail_accounts` (
  `address` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  PRIMARY KEY (`address`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_mail_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_mail_deleted
CREATE TABLE IF NOT EXISTS `phone_mail_deleted` (
  `message_id` int(10) unsigned NOT NULL,
  `address` varchar(100) NOT NULL,
  PRIMARY KEY (`message_id`,`address`),
  KEY `address` (`address`),
  CONSTRAINT `phone_mail_deleted_ibfk_1` FOREIGN KEY (`message_id`) REFERENCES `phone_mail_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `phone_mail_deleted_ibfk_2` FOREIGN KEY (`address`) REFERENCES `phone_mail_accounts` (`address`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_mail_deleted: ~0 rows (approximately)

-- Dumping structure for table esse.phone_mail_messages
CREATE TABLE IF NOT EXISTS `phone_mail_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `recipient` varchar(100) NOT NULL,
  `sender` varchar(100) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `content` text NOT NULL,
  `attachments` longtext DEFAULT NULL,
  `actions` longtext DEFAULT NULL,
  `read` tinyint(1) NOT NULL DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_recipient` (`recipient`),
  KEY `idx_sender` (`sender`)
) ENGINE=InnoDB AUTO_INCREMENT=1714 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_mail_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_maps_locations
CREATE TABLE IF NOT EXISTS `phone_maps_locations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `name` varchar(50) NOT NULL,
  `x_pos` float NOT NULL,
  `y_pos` float NOT NULL,
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_maps_locations_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_maps_locations: ~0 rows (approximately)

-- Dumping structure for table esse.phone_marketplace_posts
CREATE TABLE IF NOT EXISTS `phone_marketplace_posts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `attachments` text DEFAULT NULL,
  `price` int(11) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_marketplace_posts_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_marketplace_posts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_message_channels
CREATE TABLE IF NOT EXISTS `phone_message_channels` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `is_group` tinyint(1) NOT NULL DEFAULT 0,
  `name` varchar(50) DEFAULT NULL,
  `last_message` varchar(50) NOT NULL DEFAULT '',
  `last_message_timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3072 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_message_channels: ~0 rows (approximately)

-- Dumping structure for table esse.phone_message_members
CREATE TABLE IF NOT EXISTS `phone_message_members` (
  `channel_id` int(11) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `is_owner` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `unread` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`channel_id`,`phone_number`),
  KEY `idx_members_phone_number` (`phone_number`),
  CONSTRAINT `phone_message_members_ibfk_1` FOREIGN KEY (`channel_id`) REFERENCES `phone_message_channels` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_message_members: ~0 rows (approximately)

-- Dumping structure for table esse.phone_message_messages
CREATE TABLE IF NOT EXISTS `phone_message_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `channel_id` int(11) NOT NULL,
  `sender` varchar(15) NOT NULL,
  `content` varchar(1000) DEFAULT NULL,
  `attachments` text DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `channel_id` (`channel_id`),
  CONSTRAINT `phone_message_messages_ibfk_1` FOREIGN KEY (`channel_id`) REFERENCES `phone_message_channels` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12260 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_message_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_music_playlists
CREATE TABLE IF NOT EXISTS `phone_music_playlists` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `name` varchar(50) NOT NULL,
  `cover` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_music_playlists_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_music_playlists: ~0 rows (approximately)

-- Dumping structure for table esse.phone_music_saved_playlists
CREATE TABLE IF NOT EXISTS `phone_music_saved_playlists` (
  `playlist_id` int(10) unsigned NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  PRIMARY KEY (`playlist_id`,`phone_number`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_music_saved_playlists_ibfk_1` FOREIGN KEY (`playlist_id`) REFERENCES `phone_music_playlists` (`id`) ON DELETE CASCADE,
  CONSTRAINT `phone_music_saved_playlists_ibfk_2` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_music_saved_playlists: ~0 rows (approximately)

-- Dumping structure for table esse.phone_music_songs
CREATE TABLE IF NOT EXISTS `phone_music_songs` (
  `song_id` varchar(100) NOT NULL,
  `playlist_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`song_id`,`playlist_id`),
  KEY `playlist_id` (`playlist_id`),
  CONSTRAINT `phone_music_songs_ibfk_1` FOREIGN KEY (`playlist_id`) REFERENCES `phone_music_playlists` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_music_songs: ~0 rows (approximately)

-- Dumping structure for table esse.phone_notes
CREATE TABLE IF NOT EXISTS `phone_notes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `title` varchar(50) NOT NULL,
  `content` longtext DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_notes_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_notes: ~0 rows (approximately)

-- Dumping structure for table esse.phone_notifications
CREATE TABLE IF NOT EXISTS `phone_notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `app` varchar(50) NOT NULL,
  `title` varchar(50) DEFAULT NULL,
  `content` varchar(500) DEFAULT NULL,
  `thumbnail` varchar(500) DEFAULT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `show_avatar` tinyint(1) DEFAULT 0,
  `custom_data` text DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_notifications_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20419 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_notifications: ~0 rows (approximately)

-- Dumping structure for table esse.phone_phones
CREATE TABLE IF NOT EXISTS `phone_phones` (
  `id` varchar(100) NOT NULL,
  `owner_id` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `pin` varchar(4) DEFAULT NULL,
  `face_id` varchar(100) DEFAULT NULL,
  `settings` longtext DEFAULT NULL,
  `is_setup` tinyint(1) DEFAULT 0,
  `assigned` tinyint(1) DEFAULT 0,
  `battery` int(11) NOT NULL DEFAULT 100,
  `last_seen` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `phone_number` (`phone_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_phones: ~0 rows (approximately)

-- Dumping structure for table esse.phone_phone_blocked_numbers
CREATE TABLE IF NOT EXISTS `phone_phone_blocked_numbers` (
  `phone_number` varchar(15) NOT NULL,
  `blocked_number` varchar(15) NOT NULL,
  PRIMARY KEY (`phone_number`,`blocked_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_phone_blocked_numbers: ~0 rows (approximately)

-- Dumping structure for table esse.phone_phone_calls
CREATE TABLE IF NOT EXISTS `phone_phone_calls` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `caller` varchar(15) NOT NULL,
  `callee` varchar(15) NOT NULL,
  `duration` int(11) NOT NULL DEFAULT 0,
  `answered` tinyint(1) DEFAULT 0,
  `hide_caller_id` tinyint(1) DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_calls_missed` (`callee`,`answered`),
  KEY `idx_calls_callee_id` (`callee`),
  KEY `idx_calls_caller_id` (`caller`)
) ENGINE=InnoDB AUTO_INCREMENT=14677 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_phone_calls: ~0 rows (approximately)

-- Dumping structure for table esse.phone_phone_contacts
CREATE TABLE IF NOT EXISTS `phone_phone_contacts` (
  `contact_phone_number` varchar(15) NOT NULL,
  `firstname` varchar(50) NOT NULL DEFAULT '',
  `lastname` varchar(50) NOT NULL DEFAULT '',
  `profile_image` varchar(500) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `favourite` tinyint(1) DEFAULT 0,
  `phone_number` varchar(15) NOT NULL,
  PRIMARY KEY (`contact_phone_number`,`phone_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_phone_contacts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_phone_voicemail
CREATE TABLE IF NOT EXISTS `phone_phone_voicemail` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `caller` varchar(15) NOT NULL,
  `callee` varchar(15) NOT NULL,
  `url` varchar(500) NOT NULL,
  `duration` int(11) NOT NULL,
  `hide_caller_id` tinyint(1) DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_phone_voicemail: ~0 rows (approximately)

-- Dumping structure for table esse.phone_photos
CREATE TABLE IF NOT EXISTS `phone_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `link` varchar(500) NOT NULL,
  `is_video` tinyint(1) DEFAULT 0,
  `size` float NOT NULL DEFAULT 0,
  `metadata` varchar(20) DEFAULT NULL,
  `is_favourite` tinyint(1) DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_photos_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_photos: ~0 rows (approximately)

-- Dumping structure for table esse.phone_photo_albums
CREATE TABLE IF NOT EXISTS `phone_photo_albums` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `title` varchar(100) NOT NULL,
  `shared` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_photo_albums_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_photo_albums: ~0 rows (approximately)

-- Dumping structure for table esse.phone_photo_album_members
CREATE TABLE IF NOT EXISTS `phone_photo_album_members` (
  `album_id` int(11) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  PRIMARY KEY (`album_id`,`phone_number`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_photo_album_members_ibfk_1` FOREIGN KEY (`album_id`) REFERENCES `phone_photo_albums` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_photo_album_members_ibfk_2` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_photo_album_members: ~0 rows (approximately)

-- Dumping structure for table esse.phone_photo_album_photos
CREATE TABLE IF NOT EXISTS `phone_photo_album_photos` (
  `album_id` int(11) NOT NULL,
  `photo_id` int(11) NOT NULL,
  PRIMARY KEY (`album_id`,`photo_id`),
  KEY `photo_id` (`photo_id`),
  CONSTRAINT `phone_photo_album_photos_ibfk_1` FOREIGN KEY (`album_id`) REFERENCES `phone_photo_albums` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_photo_album_photos_ibfk_2` FOREIGN KEY (`photo_id`) REFERENCES `phone_photos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_photo_album_photos: ~0 rows (approximately)

-- Dumping structure for table esse.phone_services_channels
CREATE TABLE IF NOT EXISTS `phone_services_channels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `company` varchar(50) NOT NULL,
  `last_message` varchar(100) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=342 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_services_channels: ~0 rows (approximately)

-- Dumping structure for table esse.phone_services_messages
CREATE TABLE IF NOT EXISTS `phone_services_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int(10) unsigned NOT NULL,
  `sender` varchar(15) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `x_pos` int(11) DEFAULT NULL,
  `y_pos` int(11) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `channel_id` (`channel_id`),
  CONSTRAINT `phone_services_messages_ibfk_1` FOREIGN KEY (`channel_id`) REFERENCES `phone_services_channels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=596 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_services_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_accounts
CREATE TABLE IF NOT EXISTS `phone_tiktok_accounts` (
  `name` varchar(30) NOT NULL,
  `bio` varchar(100) DEFAULT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(100) NOT NULL,
  `verified` tinyint(1) DEFAULT 0,
  `follower_count` int(11) NOT NULL DEFAULT 0,
  `following_count` int(11) NOT NULL DEFAULT 0,
  `like_count` int(11) NOT NULL DEFAULT 0,
  `video_count` int(11) NOT NULL DEFAULT 0,
  `twitter` varchar(20) DEFAULT NULL,
  `instagram` varchar(20) DEFAULT NULL,
  `show_likes` tinyint(1) DEFAULT 1,
  `phone_number` varchar(15) NOT NULL,
  `date_joined` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`username`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_tiktok_accounts_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_channels
CREATE TABLE IF NOT EXISTS `phone_tiktok_channels` (
  `id` varchar(10) NOT NULL,
  `last_message` varchar(50) NOT NULL,
  `member_1` varchar(20) NOT NULL,
  `member_2` varchar(20) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `member_1` (`member_1`,`member_2`),
  KEY `member_2` (`member_2`),
  CONSTRAINT `phone_tiktok_channels_ibfk_1` FOREIGN KEY (`member_1`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_channels_ibfk_2` FOREIGN KEY (`member_2`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_channels: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_comments
CREATE TABLE IF NOT EXISTS `phone_tiktok_comments` (
  `id` varchar(10) NOT NULL,
  `reply_to` varchar(10) DEFAULT NULL,
  `video_id` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `comment` varchar(550) NOT NULL,
  `likes` int(11) NOT NULL DEFAULT 0,
  `replies` int(11) NOT NULL DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `video_id` (`video_id`),
  KEY `username` (`username`),
  KEY `reply_to` (`reply_to`),
  CONSTRAINT `phone_tiktok_comments_ibfk_1` FOREIGN KEY (`video_id`) REFERENCES `phone_tiktok_videos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_comments_ibfk_2` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_comments_ibfk_3` FOREIGN KEY (`reply_to`) REFERENCES `phone_tiktok_comments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_comments: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_comments_likes
CREATE TABLE IF NOT EXISTS `phone_tiktok_comments_likes` (
  `username` varchar(20) NOT NULL,
  `comment_id` varchar(10) NOT NULL,
  PRIMARY KEY (`username`,`comment_id`),
  KEY `comment_id` (`comment_id`),
  CONSTRAINT `phone_tiktok_comments_likes_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_comments_likes_ibfk_2` FOREIGN KEY (`comment_id`) REFERENCES `phone_tiktok_comments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_comments_likes: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_follows
CREATE TABLE IF NOT EXISTS `phone_tiktok_follows` (
  `followed` varchar(20) NOT NULL,
  `follower` varchar(20) NOT NULL,
  PRIMARY KEY (`followed`,`follower`),
  KEY `follower` (`follower`),
  CONSTRAINT `phone_tiktok_follows_ibfk_1` FOREIGN KEY (`followed`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_follows_ibfk_2` FOREIGN KEY (`follower`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_follows: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_likes
CREATE TABLE IF NOT EXISTS `phone_tiktok_likes` (
  `username` varchar(20) NOT NULL,
  `video_id` varchar(10) NOT NULL,
  PRIMARY KEY (`username`,`video_id`),
  KEY `video_id` (`video_id`),
  CONSTRAINT `phone_tiktok_likes_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_likes_ibfk_2` FOREIGN KEY (`video_id`) REFERENCES `phone_tiktok_videos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_likes: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_messages
CREATE TABLE IF NOT EXISTS `phone_tiktok_messages` (
  `id` varchar(10) NOT NULL,
  `channel_id` varchar(10) NOT NULL,
  `sender` varchar(20) NOT NULL,
  `content` varchar(500) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `channel_id` (`channel_id`),
  KEY `sender` (`sender`),
  CONSTRAINT `phone_tiktok_messages_ibfk_1` FOREIGN KEY (`channel_id`) REFERENCES `phone_tiktok_channels` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_messages_ibfk_2` FOREIGN KEY (`sender`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_notifications
CREATE TABLE IF NOT EXISTS `phone_tiktok_notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(20) NOT NULL,
  `from` varchar(20) NOT NULL,
  `type` varchar(20) NOT NULL,
  `video_id` varchar(10) DEFAULT NULL,
  `comment_id` varchar(10) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  KEY `from` (`from`),
  KEY `video_id` (`video_id`),
  KEY `comment_id` (`comment_id`),
  CONSTRAINT `phone_tiktok_notifications_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_notifications_ibfk_2` FOREIGN KEY (`from`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_notifications_ibfk_3` FOREIGN KEY (`video_id`) REFERENCES `phone_tiktok_videos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_notifications_ibfk_4` FOREIGN KEY (`comment_id`) REFERENCES `phone_tiktok_comments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_notifications: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_pinned_videos
CREATE TABLE IF NOT EXISTS `phone_tiktok_pinned_videos` (
  `username` varchar(20) NOT NULL,
  `video_id` varchar(10) NOT NULL,
  PRIMARY KEY (`username`,`video_id`),
  KEY `video_id` (`video_id`),
  CONSTRAINT `phone_tiktok_pinned_videos_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_pinned_videos_ibfk_2` FOREIGN KEY (`video_id`) REFERENCES `phone_tiktok_videos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_pinned_videos: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_saves
CREATE TABLE IF NOT EXISTS `phone_tiktok_saves` (
  `username` varchar(20) NOT NULL,
  `video_id` varchar(10) NOT NULL,
  PRIMARY KEY (`username`,`video_id`),
  KEY `video_id` (`video_id`),
  CONSTRAINT `phone_tiktok_saves_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_saves_ibfk_2` FOREIGN KEY (`video_id`) REFERENCES `phone_tiktok_videos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_saves: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_unread_messages
CREATE TABLE IF NOT EXISTS `phone_tiktok_unread_messages` (
  `username` varchar(20) NOT NULL,
  `channel_id` varchar(10) NOT NULL,
  `amount` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`username`,`channel_id`),
  KEY `channel_id` (`channel_id`),
  CONSTRAINT `phone_tiktok_unread_messages_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_unread_messages_ibfk_2` FOREIGN KEY (`channel_id`) REFERENCES `phone_tiktok_channels` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_unread_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_videos
CREATE TABLE IF NOT EXISTS `phone_tiktok_videos` (
  `id` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `src` varchar(500) NOT NULL,
  `caption` varchar(100) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL,
  `music` text DEFAULT NULL,
  `likes` int(11) NOT NULL DEFAULT 0,
  `comments` int(11) NOT NULL DEFAULT 0,
  `views` int(11) NOT NULL DEFAULT 0,
  `saves` int(11) NOT NULL DEFAULT 0,
  `pinned_comment` varchar(10) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  CONSTRAINT `phone_tiktok_videos_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_videos: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tiktok_views
CREATE TABLE IF NOT EXISTS `phone_tiktok_views` (
  `username` varchar(20) NOT NULL,
  `video_id` varchar(10) NOT NULL,
  PRIMARY KEY (`username`,`video_id`),
  KEY `video_id` (`video_id`),
  CONSTRAINT `phone_tiktok_views_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_tiktok_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tiktok_views_ibfk_2` FOREIGN KEY (`video_id`) REFERENCES `phone_tiktok_videos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tiktok_views: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tinder_accounts
CREATE TABLE IF NOT EXISTS `phone_tinder_accounts` (
  `name` varchar(50) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `photos` text DEFAULT NULL,
  `bio` varchar(500) DEFAULT NULL,
  `dob` date NOT NULL,
  `is_male` tinyint(1) NOT NULL,
  `interested_men` tinyint(1) NOT NULL,
  `interested_women` tinyint(1) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `last_seen` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`phone_number`),
  CONSTRAINT `phone_tinder_accounts_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tinder_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tinder_matches
CREATE TABLE IF NOT EXISTS `phone_tinder_matches` (
  `phone_number_1` varchar(15) NOT NULL,
  `phone_number_2` varchar(15) NOT NULL,
  `latest_sender` varchar(15) DEFAULT NULL,
  `latest_message` varchar(1000) DEFAULT NULL,
  `latest_message_timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `phone_number_1_has_unread` tinyint(1) NOT NULL DEFAULT 0,
  `phone_number_2_has_unread` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`phone_number_1`,`phone_number_2`),
  KEY `phone_number_2` (`phone_number_2`),
  CONSTRAINT `phone_tinder_matches_ibfk_1` FOREIGN KEY (`phone_number_1`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tinder_matches_ibfk_2` FOREIGN KEY (`phone_number_2`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tinder_matches: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tinder_messages
CREATE TABLE IF NOT EXISTS `phone_tinder_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender` varchar(15) NOT NULL,
  `recipient` varchar(15) NOT NULL,
  `content` varchar(1000) DEFAULT NULL,
  `attachments` text DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `sender` (`sender`),
  KEY `recipient` (`recipient`),
  CONSTRAINT `phone_tinder_messages_ibfk_1` FOREIGN KEY (`sender`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tinder_messages_ibfk_2` FOREIGN KEY (`recipient`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tinder_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_tinder_swipes
CREATE TABLE IF NOT EXISTS `phone_tinder_swipes` (
  `swiper` varchar(15) NOT NULL,
  `swipee` varchar(15) NOT NULL,
  `liked` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`swiper`,`swipee`),
  KEY `swipee` (`swipee`),
  CONSTRAINT `phone_tinder_swipes_ibfk_1` FOREIGN KEY (`swiper`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_tinder_swipes_ibfk_2` FOREIGN KEY (`swipee`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_tinder_swipes: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_accounts
CREATE TABLE IF NOT EXISTS `phone_twitter_accounts` (
  `display_name` varchar(30) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `bio` varchar(100) DEFAULT NULL,
  `profile_image` varchar(500) DEFAULT NULL,
  `profile_header` varchar(500) DEFAULT NULL,
  `pinned_tweet` varchar(50) DEFAULT NULL,
  `verified` tinyint(1) DEFAULT 0,
  `follower_count` int(11) NOT NULL DEFAULT 0,
  `following_count` int(11) NOT NULL DEFAULT 0,
  `private` tinyint(1) DEFAULT 0,
  `date_joined` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`username`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_twitter_accounts_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_accounts: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_follows
CREATE TABLE IF NOT EXISTS `phone_twitter_follows` (
  `followed` varchar(20) NOT NULL,
  `follower` varchar(20) NOT NULL,
  `notifications` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`followed`,`follower`),
  KEY `follower` (`follower`),
  CONSTRAINT `phone_twitter_follows_ibfk_1` FOREIGN KEY (`followed`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_twitter_follows_ibfk_2` FOREIGN KEY (`follower`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_follows: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_follow_requests
CREATE TABLE IF NOT EXISTS `phone_twitter_follow_requests` (
  `requester` varchar(20) NOT NULL,
  `requestee` varchar(20) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`requester`,`requestee`),
  KEY `requestee` (`requestee`),
  CONSTRAINT `phone_twitter_follow_requests_ibfk_1` FOREIGN KEY (`requester`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_twitter_follow_requests_ibfk_2` FOREIGN KEY (`requestee`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_follow_requests: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_hashtags
CREATE TABLE IF NOT EXISTS `phone_twitter_hashtags` (
  `hashtag` varchar(50) NOT NULL,
  `amount` int(11) NOT NULL DEFAULT 0,
  `last_used` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`hashtag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_hashtags: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_likes
CREATE TABLE IF NOT EXISTS `phone_twitter_likes` (
  `tweet_id` varchar(50) NOT NULL,
  `username` varchar(20) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`tweet_id`,`username`),
  KEY `username` (`username`),
  CONSTRAINT `phone_twitter_likes_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_likes: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_messages
CREATE TABLE IF NOT EXISTS `phone_twitter_messages` (
  `id` varchar(10) NOT NULL,
  `sender` varchar(20) NOT NULL,
  `recipient` varchar(20) NOT NULL,
  `content` varchar(1000) DEFAULT NULL,
  `attachments` text DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `sender` (`sender`),
  KEY `recipient` (`recipient`),
  CONSTRAINT `phone_twitter_messages_ibfk_1` FOREIGN KEY (`sender`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_twitter_messages_ibfk_2` FOREIGN KEY (`recipient`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_messages: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_notifications
CREATE TABLE IF NOT EXISTS `phone_twitter_notifications` (
  `id` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `from` varchar(20) NOT NULL,
  `type` varchar(20) NOT NULL,
  `tweet_id` varchar(50) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  KEY `from` (`from`),
  CONSTRAINT `phone_twitter_notifications_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `phone_twitter_notifications_ibfk_2` FOREIGN KEY (`from`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_notifications: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_promoted
CREATE TABLE IF NOT EXISTS `phone_twitter_promoted` (
  `tweet_id` varchar(50) NOT NULL,
  `promotions` int(11) NOT NULL DEFAULT 0,
  `views` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`tweet_id`),
  CONSTRAINT `phone_twitter_promoted_ibfk_1` FOREIGN KEY (`tweet_id`) REFERENCES `phone_twitter_tweets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_promoted: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_retweets
CREATE TABLE IF NOT EXISTS `phone_twitter_retweets` (
  `tweet_id` varchar(50) NOT NULL,
  `username` varchar(20) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`tweet_id`,`username`),
  KEY `username` (`username`),
  CONSTRAINT `phone_twitter_retweets_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_retweets: ~0 rows (approximately)

-- Dumping structure for table esse.phone_twitter_tweets
CREATE TABLE IF NOT EXISTS `phone_twitter_tweets` (
  `id` varchar(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `content` varchar(280) DEFAULT NULL,
  `attachments` text DEFAULT NULL,
  `reply_to` varchar(50) DEFAULT NULL,
  `like_count` int(11) DEFAULT 0,
  `reply_count` int(11) DEFAULT 0,
  `retweet_count` int(11) DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  CONSTRAINT `phone_twitter_tweets_ibfk_1` FOREIGN KEY (`username`) REFERENCES `phone_twitter_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_twitter_tweets: ~0 rows (approximately)

-- Dumping structure for table esse.phone_voice_memos_recordings
CREATE TABLE IF NOT EXISTS `phone_voice_memos_recordings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `file_name` varchar(50) NOT NULL,
  `file_url` varchar(500) NOT NULL,
  `file_length` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_voice_memos_recordings_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_voice_memos_recordings: ~0 rows (approximately)

-- Dumping structure for table esse.phone_wallet_transactions
CREATE TABLE IF NOT EXISTS `phone_wallet_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `amount` int(11) NOT NULL,
  `company` varchar(50) NOT NULL,
  `logo` varchar(200) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `phone_number` (`phone_number`),
  CONSTRAINT `phone_wallet_transactions_ibfk_1` FOREIGN KEY (`phone_number`) REFERENCES `phone_phones` (`phone_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3319 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_wallet_transactions: ~0 rows (approximately)

-- Dumping structure for table esse.phone_yellow_pages_posts
CREATE TABLE IF NOT EXISTS `phone_yellow_pages_posts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(15) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `attachment` varchar(500) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.phone_yellow_pages_posts: ~0 rows (approximately)

-- Dumping structure for table esse.playerpeds
CREATE TABLE IF NOT EXISTS `playerpeds` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identifier` varchar(80) NOT NULL,
  `ped` varchar(50) NOT NULL,
  `default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.playerpeds: ~0 rows (approximately)

-- Dumping structure for table esse.playlists
CREATE TABLE IF NOT EXISTS `playlists` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `label` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table esse.playlists: ~0 rows (approximately)

-- Dumping structure for table esse.playlist_songs
CREATE TABLE IF NOT EXISTS `playlist_songs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `playlist` int(11) DEFAULT NULL,
  `link` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table esse.playlist_songs: ~0 rows (approximately)

-- Dumping structure for table esse.s_billing_invoices
CREATE TABLE IF NOT EXISTS `s_billing_invoices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uuid` varchar(64) NOT NULL,
  `timestamp` timestamp NULL DEFAULT current_timestamp(),
  `last_modified` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(12) NOT NULL,
  `sender` varchar(64) DEFAULT NULL,
  `sender_id` varchar(64) NOT NULL,
  `sender_name` varchar(64) NOT NULL,
  `sender_company_name` varchar(64) DEFAULT NULL,
  `recipient_id` varchar(64) NOT NULL,
  `recipient_name` varchar(64) NOT NULL,
  `items` varchar(4096) NOT NULL,
  `tax_percentage` int(11) NOT NULL DEFAULT 0,
  `total` float NOT NULL,
  `notes` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sender` (`sender`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table esse.s_billing_invoices: ~0 rows (approximately)

-- Dumping structure for table esse.trunk_inventory
CREATE TABLE IF NOT EXISTS `trunk_inventory` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(8) NOT NULL,
  `data` text NOT NULL,
  `owned` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `plate` (`plate`) USING BTREE,
  KEY `owned` (`owned`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.trunk_inventory: ~0 rows (approximately)

-- Dumping structure for table esse.users
CREATE TABLE IF NOT EXISTS `users` (
  `identifier` varchar(50) NOT NULL,
  `license` varchar(50) DEFAULT NULL,
  `discord` varchar(50) DEFAULT NULL,
  `permium` int(1) DEFAULT 0,
  `firstname` varchar(16) DEFAULT NULL,
  `lastname` varchar(16) DEFAULT NULL,
  `playerName` varchar(255) DEFAULT '',
  `money` int(11) DEFAULT 0,
  `bank` int(11) DEFAULT 0,
  `permission_level` int(11) DEFAULT NULL,
  `group` varchar(50) DEFAULT NULL,
  `timeplay` int(11) DEFAULT 0,
  `position` varchar(255) DEFAULT NULL,
  `inventory` longtext DEFAULT NULL,
  `loadout` longtext DEFAULT '[]',
  `gender` varchar(1) DEFAULT '0',
  `skin` longtext DEFAULT NULL,
  `gang` varchar(255) DEFAULT 'nogang',
  `gang_grade` int(2) DEFAULT 0,
  `job` varchar(255) DEFAULT 'nojob',
  `job_grade` int(11) DEFAULT 0,
  `status` longtext DEFAULT NULL,
  `divisions` longtext DEFAULT '[]',
  `stress` int(3) DEFAULT 0,
  `comserv` text DEFAULT NULL,
  `jail` text DEFAULT NULL,
  `fightban` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `level` int(5) NOT NULL DEFAULT 0,
  `is_dead` tinyint(1) DEFAULT 0,
  `jailreason` longtext DEFAULT NULL,
  `dateofbirth` varchar(15) DEFAULT NULL,
  `tattoos` longtext DEFAULT NULL,
  `iban` varchar(255) DEFAULT NULL,
  `Profile_Pic` varchar(255) DEFAULT './img/unknown.png',
  `WantedLevel` varchar(255) DEFAULT 'standard',
  `last_property` varchar(255) DEFAULT NULL,
  `mdtInfo` longtext DEFAULT NULL,
  `tag` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `wanted` text DEFAULT NULL,
  `desktopCases` longtext DEFAULT NULL,
  `photo` longtext DEFAULT NULL,
  PRIMARY KEY (`identifier`),
  KEY `playerName` (`playerName`(191)),
  KEY `is_dead` (`is_dead`),
  KEY `skin` (`skin`(191)),
  KEY `loadout` (`loadout`(191)),
  KEY `inventory` (`inventory`(191)),
  KEY `tattoos` (`tattoos`(191)) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.users: ~0 rows (approximately)

-- Dumping structure for table esse.users_auth
CREATE TABLE IF NOT EXISTS `users_auth` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `license` varchar(64) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `license` (`license`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table esse.users_auth: ~0 rows (approximately)

-- Dumping structure for table esse.user_licenses
CREATE TABLE IF NOT EXISTS `user_licenses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(60) NOT NULL,
  `owner` varchar(60) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_persian_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table esse.user_licenses: ~0 rows (approximately)

-- Dumping structure for table esse.vehicles
CREATE TABLE IF NOT EXISTS `vehicles` (
  `name` varchar(60) NOT NULL,
  `model` varchar(60) NOT NULL,
  `price` int(11) NOT NULL,
  `category` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_persian_ci;

-- Dumping data for table esse.vehicles: ~216 rows (approximately)
INSERT INTO `vehicles` (`name`, `model`, `price`, `category`) VALUES
	('Adder', 'adder', 120000, 'Super'),
	('Alpha', 'alpha', 20000, 'Sports'),
	('Asbo', 'asbo', 8000, 'Compacts'),
	('Asea', 'asea', 3000, 'Sedans'),
	('Asterope', 'asterope', 4000, 'Sedans'),
	('Avarus', 'avarus', 4700, 'Motor'),
	('Baller', 'baller', 40000, 'Suvs'),
	('Baller Super', 'baller4', 50000, 'Suvs'),
	('Banshee', 'banshee', 35000, 'Sports'),
	('Banshee 900R', 'banshee2', 60000, 'Super'),
	('Bati', 'bati', 50000, 'Motor'),
	('BF400', 'bf400', 8000, 'Motor'),
	('Bf Injection', 'bfinjection', 15000, 'Off Road'),
	('Bifta', 'bifta', 18000, 'Off Road'),
	('BJXL', 'bjxl', 50000, 'Suvs'),
	('Blade', 'blade', 1000, 'Muscle'),
	('Blista', 'blista', 2000, 'Compacts'),
	('Blista S', 'blista2', 6000, 'Sports'),
	('Blista GT', 'blista3', 25000, 'Sports'),
	('Bobcatxl', 'bobcatxl', 50000, 'Vans'),
	('Brawler', 'brawler', 30000, 'Off Road'),
	('Brioso', 'brioso', 62000, 'Compacts'),
	('Btype', 'btype', 90000, 'Sports Classics'),
	('Btype SC', 'btype2', 95000, 'Sports Classics'),
	('Btype S', 'btype3', 99000, 'Sports Classics'),
	('Buccaneer', 'buccaneer', 10000, 'Muscle'),
	('Buffalo', 'buffalo', 68000, 'Sports'),
	('Buffalo GT', 'buffalo3', 70000, 'Sports'),
	('Bullet', 'bullet', 95000, 'Super'),
	('Camper', 'camper', 60000, 'Vans'),
	('Carboni', 'carbonizzare', 55500, 'Sports'),
	('Carbon RS', 'carbonrs', 31200, 'Motor'),
	('Casco', 'casco', 42000, 'Sports Classics'),
	('Cavalcade', 'cavalcade', 92000, 'Suvs'),
	('Chino', 'chino', 15000, 'Muscle'),
	('Chino S', 'chino2', 20000, 'Muscle'),
	('Cliff hanger', 'cliffhanger', 7700, 'Motor'),
	('COG55', 'cog55', 25000, 'Sedans'),
	('Cogcabrio', 'cogcabrio', 40000, 'Coupes'),
	('Cognoscenti', 'cognoscenti', 30000, 'Sedans'),
	('Comet SX', 'comet2', 80000, 'Sports'),
	('Contender', 'contender', 70000, 'Suvs'),
	('Coquette', 'coquette', 45000, 'Sports'),
	('Coquette SC', 'coquette2', 54000, 'Sports Classics'),
	('Coquette GM', 'coquette3', 80000, 'Muscle'),
	('Cyclone', 'cyclone', 127000, 'Super'),
	('Daemon', 'daemon', 18100, 'Motor'),
	('Defiler', 'defiler', 5000, 'Motor'),
	('Diabolus Custom', 'diablous2', 50000, 'Motor'),
	('Dilettante', 'dilettante', 40000, 'Compacts'),
	('Dominator', 'dominator', 55000, 'Muscle'),
	('Double-T', 'double', 35000, 'Motor'),
	('drafter', 'drafter', 500000, 'Super'),
	('Dubsta', 'dubsta', 95000, 'Suvs'),
	('Elegy', 'elegy', 75000, 'Sports'),
	('Elegy S', 'elegy2', 78000, 'Sports'),
	('Emperor', 'emperor', 8000, 'Sedans'),
	('Entity XF', 'entityxf', 60000, 'Super'),
	('Ess key', 'esskey', 14000, 'Motor'),
	('Exemplar', 'exemplar', 60000, 'Coupes'),
	('F620', 'f620', 70000, 'Coupes'),
	('Faction', 'faction', 35000, 'Muscle'),
	('Faggio S', 'faggio', 5500, 'Motor'),
	('FCR', 'fcr', 13500, 'Motor'),
	('FCR S', 'fcr2', 19600, 'Motor'),
	('Felon', 'felon', 70000, 'Coupes'),
	('Felon GT', 'felon2', 60000, 'Coupes'),
	('Feltzer S', 'feltzer2', 63100, 'Sports'),
	('Feltzer SC', 'feltzer3', 80000, 'Sports Classics'),
	('FMJ', 'fmj', 150000, 'Super'),
	('FQ2', 'fq2', 63000, 'Suvs'),
	('Fugitive', 'fugitive', 35000, 'Sedans'),
	('Furore GT', 'furoregt', 50000, 'Sports'),
	('Fusilade', 'fusilade', 66000, 'Sports'),
	('Futo', 'futo', 75000, 'Sports'),
	('Gargoyle', 'gargoyle', 34000, 'Motor'),
	('Gauntlet', 'gauntlet', 40000, 'Muscle'),
	('Glendale', 'glendale', 25000, 'Sedans'),
	('GPL', 'gp1', 127000, 'Super'),
	('Granger', 'granger', 50000, 'Suvs'),
	('Gresley', 'gresley', 70000, 'Suvs'),
	('GT500', 'gt500', 70000, 'Sports Classics'),
	('Guardian', 'guardian', 160000, 'Off Road'),
	('Habanero', 'habanero', 62000, 'Suvs'),
	('Hakuchou', 'hakuchou', 60000, 'Motor'),
	('Hermes', 'hermes', 53000, 'Muscle'),
	('Hexer', 'hexer', 19500, 'Motor'),
	('Hotknife', 'hotknife', 50000, 'Muscle'),
	('Huntley', 'huntley', 100000, 'Suvs'),
	('Infernus SC', 'infernus2', 70000, 'Sports Classics'),
	('Ingot', 'ingot', 45000, 'Sedans'),
	('Innovation', 'innovation', 32000, 'Motor'),
	('Intruder', 'intruder', 53000, 'Sedans'),
	('Issi S', 'issi2', 38500, 'Compacts'),
	('Italigtb', 'italigtb', 200000, 'Super'),
	('Jackal', 'jackal', 92000, 'Coupes'),
	('Jester', 'jester', 150000, 'Sports'),
	('Journey', 'journey', 80000, 'Vans'),
	('jugular', 'jugular', 500000, 'Super'),
	('Khamelion', 'khamelion', 83000, 'Sports'),
	('Kuruma', 'kuruma', 98000, 'Sports'),
	('Lands Talker', 'landstalker', 85000, 'Suvs'),
	('LE7B', 'le7b', 85000, 'Super'),
	('Lectro', 'lectro', 40000, 'Motor'),
	('Lynx S', 'lynx2', 57300, 'Sports'),
	('Mamba', 'mamba', 40000, 'Sports Classics'),
	('Manana', 'manana', 66000, 'Sports Classics'),
	('Massacro', 'massacro', 88000, 'Sports'),
	('Mesa S', 'mesa', 60000, 'Suvs'),
	('Mesa OR', 'mesa3', 45000, 'Off Road'),
	('Minivan', 'minivan', 70000, 'Vans'),
	('Minivan2', 'minivan2', 50000, 'Vans'),
	('Monroe', 'monroe', 84000, 'Sports Classics'),
	('Moon Beam', 'moonbeam', 65000, 'Muscle'),
	('Neon', 'neon', 170000, 'Sports'),
	('Nero', 'nero', 220000, 'Super'),
	('Nightblade', 'nightblade', 25000, 'Motor'),
	('Night Shade', 'nightshade', 30300, 'Muscle'),
	('Ninef', 'ninef', 63000, 'Sports'),
	('Oracle XS', 'oracle', 82000, 'Coupes'),
	('Oracle', 'oracle2', 87000, 'Coupes'),
	('Osiris', 'osiris', 100000, 'Super'),
	('Panto', 'panto', 22000, 'Compacts'),
	('Pariah', 'pariah', 72200, 'Sports'),
	('Patriot', 'patriot', 70000, 'Suvs'),
	('PCJ', 'pcj', 13500, 'Motor'),
	('Penetrator', 'penetrator', 69999, 'Super'),
	('Penumbra', 'penumbra', 66500, 'Sports'),
	('Peyote', 'peyote', 86500, 'Sports Classics'),
	('Pfister', 'pfister811', 130000, 'Super'),
	('Picador', 'picador', 15000, 'Muscle'),
	('Pigalle', 'pigalle', 20000, 'Sports Classics'),
	('Prairie', 'prairie', 60000, 'Compacts'),
	('Premier', 'premier', 35000, 'Sedans'),
	('Primo', 'primo', 50000, 'Sedans'),
	('Prototipo', 'prototipo', 125000, 'Super'),
	('Radi', 'radi', 74000, 'Suvs'),
	('Raiden', 'raiden', 68800, 'Sports'),
	('Rancher XL', 'rancherxl', 30000, 'Off Road'),
	('Rapid GT', 'rapidgt', 35000, 'Sports'),
	('Rapidgt Turbo', 'rapidgt2', 82500, 'Sports'),
	('Rapid GTSC', 'rapidgt3', 38000, 'Sports Classics'),
	('Ratloader MS', 'ratloader2', 18000, 'Muscle'),
	('Reaper', 'reaper', 167000, 'Super'),
	('Rebel OR', 'rebel2', 20000, 'Off Road'),
	('Regina', 'regina', 22500, 'Sedans'),
	('Retinue', 'retinue', 78000, 'Sports Classics'),
	('Revolter', 'revolter', 40000, 'Sports'),
	('Rhapsody', 'rhapsody', 30000, 'Compacts'),
	('Rocoto', 'rocoto', 60000, 'Suvs'),
	('Ruffian', 'ruffian', 10000, 'Motor'),
	('Ruiner', 'ruiner', 54000, 'Muscle'),
	('Rumpo VN', 'rumpo3', 65000, 'Vans'),
	('ruston', 'ruston', 93200, 'Sports'),
	('Sabre GT', 'sabregt', 87000, 'Muscle'),
	('Sadler', 'sadler', 100000, 'Suvs'),
	('Sanchez', 'sanchez2', 15000, 'Motor'),
	('Savestra', 'savestra', 85000, 'Sports Classics'),
	('SCL', 'sc1', 100000, 'Super'),
	('Schafter SD', 'schafter2', 45000, 'Sedans'),
	('Schafter ST', 'schafter3', 40000, 'Sports'),
	('Schwarzer', 'schwarzer', 65350, 'Sports'),
	('Seminole', 'seminole', 97000, 'Suvs'),
	('sentinel', 'sentinel', 100000, 'Coupes'),
	('Serrano', 'serrano', 78000, 'Suvs'),
	('Seven 70', 'seven70', 93000, 'Sports'),
	('Sheava', 'sheava', 147000, 'Super'),
	('Slam Van', 'slamvan', 80000, 'Muscle'),
	('Specter', 'specter', 58750, 'Sports'),
	('Speedo', 'speedo', 100000, 'Vans'),
	('stalion', 'stalion', 42000, 'Muscle'),
	('Stanier', 'stanier', 40000, 'Sedans'),
	('Stinger', 'stinger', 76000, 'Sports Classics'),
	('Stratum', 'stratum', 63000, 'Sedans'),
	('Streiter', 'streiter', 100000, 'Sports'),
	('Stretch', 'stretch', 100000, 'Sedans'),
	('Stromberg', 'stromberg', 77000, 'Sports Classics'),
	('Sultan', 'sultan', 86642, 'Sports'),
	('sultanrs', 'sultanrs', 95000, 'Super'),
	('Superd', 'superd', 42000, 'Sedans'),
	('Surano', 'surano', 71350, 'Sports'),
	('Surge', 'surge', 30000, 'Sedans'),
	('T20', 't20', 250000, 'Super'),
	('Tailgater', 'tailgater', 86000, 'Sedans'),
	('Tampa GT', 'tampa', 20000, 'Muscle'),
	('Tampa ST', 'tampa2', 43500, 'Sports'),
	('Tempesta', 'tempesta', 127000, 'Super'),
	('Tropos', 'tropos', 95000, 'Sports'),
	('Turismo SC', 'turismo2', 90000, 'Sports Classics'),
	('Turismor', 'turismor', 127000, 'Super'),
	('Tyrus', 'tyrus', 135000, 'Super'),
	('Vader', 'vader', 11700, 'Motor'),
	('Vagner', 'vagner', 127000, 'Super'),
	('Vamos', 'vamos', 50000, 'Muscle'),
	('Verlierer ST', 'verlierer2', 96000, 'Sports'),
	('Vigero', 'vigero', 78000, 'Muscle'),
	('Virgo', 'virgo', 75000, 'Muscle'),
	('Viseris', 'viseris', 100000, 'Sports Classics'),
	('Visione', 'visione', 130000, 'Super'),
	('Voltic', 'voltic', 127000, 'Super'),
	('Voodoo', 'voodoo', 70000, 'Muscle'),
	('Vortex', 'vortex', 13356, 'Motor'),
	('Warrener', 'warrener', 35000, 'Sedans'),
	('Washington', 'washington', 25000, 'Sedans'),
	('Windsor', 'windsor', 70000, 'Coupes'),
	('Windsor Drop', 'windsor2', 70000, 'Coupes'),
	('Wolfsbane', 'wolfsbane', 27000, 'Motor'),
	('XA21', 'xa21', 150000, 'Super'),
	('XLS', 'xls', 70000, 'Suvs'),
	('Yosemite', 'yosemite', 70000, 'Muscle'),
	('Youga', 'Youga', 24000, 'Vans'),
	('Youga VN', 'youga2', 20000, 'Vans'),
	('Zentorno', 'zentorno', 325000, 'Super'),
	('zion', 'zion', 75000, 'Coupes'),
	('Zion Cabrio', 'zion2', 80000, 'Coupes'),
	('Ztype', 'ztype', 100000, 'Sports Classics');

-- Dumping structure for trigger esse.phone_instagram_decrement_comment_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_decrement_comment_count
AFTER DELETE ON phone_instagram_comments
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_posts
    SET comment_count = comment_count - 1
    WHERE id = OLD.post_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_decrement_like_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_decrement_like_count
AFTER DELETE ON phone_instagram_likes
FOR EACH ROW
BEGIN
    IF OLD.is_comment = 0 THEN
        UPDATE phone_instagram_posts
        SET like_count = like_count - 1
        WHERE id = OLD.id;
    ELSE
        UPDATE phone_instagram_comments
        SET like_count = like_count - 1
        WHERE id = OLD.id;
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_decrement_post_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_decrement_post_count
AFTER DELETE ON phone_instagram_posts
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_accounts
    SET post_count = post_count - 1
    WHERE username = OLD.username;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_decrement_story_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_decrement_story_count
AFTER DELETE ON phone_instagram_stories
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_accounts
    SET story_count = story_count - 1
    WHERE username = OLD.username;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_increment_comment_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_increment_comment_count
AFTER INSERT ON phone_instagram_comments
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_posts
    SET comment_count = comment_count + 1
    WHERE id = NEW.post_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_increment_like_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_increment_like_count
AFTER INSERT ON phone_instagram_likes
FOR EACH ROW
BEGIN
    IF NEW.is_comment = 0 THEN
        UPDATE phone_instagram_posts
        SET like_count = like_count + 1
        WHERE id = NEW.id;
    ELSE
        UPDATE phone_instagram_comments
        SET like_count = like_count + 1
        WHERE id = NEW.id;
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_increment_post_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_increment_post_count
AFTER INSERT ON phone_instagram_posts
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_accounts
    SET post_count = post_count + 1
    WHERE username = NEW.username;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_increment_story_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_increment_story_count
AFTER INSERT ON phone_instagram_stories
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_accounts
    SET story_count = story_count + 1
    WHERE username = NEW.username;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_update_counts_after_follow
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_update_counts_after_follow
AFTER INSERT ON phone_instagram_follows
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_accounts
    SET follower_count = follower_count + 1
    WHERE username = NEW.followed;

    UPDATE phone_instagram_accounts
    SET following_count = following_count + 1
    WHERE username = NEW.follower;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_instagram_update_counts_after_unfollow
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_instagram_update_counts_after_unfollow
AFTER DELETE ON phone_instagram_follows
FOR EACH ROW
BEGIN
    UPDATE phone_instagram_accounts
    SET follower_count = follower_count - 1
    WHERE username = OLD.followed;

    UPDATE phone_instagram_accounts
    SET following_count = following_count - 1
    WHERE username = OLD.follower;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_decrement_account_likes
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_decrement_account_likes
AFTER DELETE ON phone_tiktok_likes
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_accounts
    JOIN phone_tiktok_videos ON phone_tiktok_videos.username = phone_tiktok_accounts.username
    SET phone_tiktok_accounts.like_count = phone_tiktok_accounts.like_count - 1
    WHERE phone_tiktok_videos.id = OLD.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_decrement_comment_likes
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_decrement_comment_likes
AFTER DELETE ON phone_tiktok_comments_likes
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_comments
    SET likes = likes - 1
    WHERE id = OLD.comment_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_decrement_video_comments
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_decrement_video_comments
BEFORE DELETE ON phone_tiktok_comments
FOR EACH ROW
BEGIN
    DECLARE v_replies_count INT;

    -- Count the replies for the comment
    SELECT COUNT(*) INTO v_replies_count
    FROM phone_tiktok_comments
    WHERE reply_to = OLD.id;

    -- Update the video's comments count
    UPDATE phone_tiktok_videos
    SET comments = comments - (1 + v_replies_count)
    WHERE id = OLD.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_decrement_video_likes
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_decrement_video_likes
AFTER DELETE ON phone_tiktok_likes
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_videos
    SET likes = likes - 1
    WHERE id = OLD.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_decrement_video_saves
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_decrement_video_saves
AFTER DELETE ON phone_tiktok_saves
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_videos
    SET saves = saves - 1
    WHERE id = OLD.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_increment_account_likes
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_increment_account_likes
AFTER INSERT ON phone_tiktok_likes
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_accounts
    JOIN phone_tiktok_videos ON phone_tiktok_videos.username = phone_tiktok_accounts.username
    SET phone_tiktok_accounts.like_count = phone_tiktok_accounts.like_count + 1
    WHERE phone_tiktok_videos.id = NEW.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_increment_comment_likes
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_increment_comment_likes
AFTER INSERT ON phone_tiktok_comments_likes
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_comments
    SET likes = likes + 1
    WHERE id = NEW.comment_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_increment_video_comments
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_increment_video_comments
AFTER INSERT ON phone_tiktok_comments
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_videos
    SET comments = comments + 1
    WHERE id = NEW.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_increment_video_count
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_increment_video_count
AFTER INSERT ON phone_tiktok_videos
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_accounts
    SET video_count = video_count + 1
    WHERE username = NEW.username;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_increment_video_likes
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_increment_video_likes
AFTER INSERT ON phone_tiktok_likes
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_videos
    SET likes = likes + 1
    WHERE id = NEW.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_increment_video_saves
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_increment_video_saves
AFTER INSERT ON phone_tiktok_saves
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_videos
    SET saves = saves + 1
    WHERE id = NEW.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_increment_video_views
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_increment_video_views
AFTER INSERT ON phone_tiktok_views
FOR EACH ROW
BEGIN
    UPDATE phone_tiktok_videos
    SET views = views + 1
    WHERE id = NEW.video_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_update_counts_after_follow
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_update_counts_after_follow
AFTER INSERT ON phone_tiktok_follows
FOR EACH ROW
BEGIN
    -- Increment the follower_count for the followed user
    UPDATE phone_tiktok_accounts
    SET follower_count = follower_count + 1
    WHERE username = NEW.followed;

    -- Increment the following_count for the follower user
    UPDATE phone_tiktok_accounts
    SET following_count = following_count + 1
    WHERE username = NEW.follower;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_update_counts_after_unfollow
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_update_counts_after_unfollow
AFTER DELETE ON phone_tiktok_follows
FOR EACH ROW
BEGIN
    -- Decrement the follower_count for the followed user
    UPDATE phone_tiktok_accounts
    SET follower_count = follower_count - 1
    WHERE username = OLD.followed;

    -- Decrement the following_count for the follower user
    UPDATE phone_tiktok_accounts
    SET following_count = following_count - 1
    WHERE username = OLD.follower;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_tiktok_update_last_message
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_tiktok_update_last_message
AFTER INSERT ON phone_tiktok_messages
FOR EACH ROW
BEGIN
    DECLARE modified_content TEXT CHARACTER SET utf8mb4;

    IF NEW.content LIKE '<!SHARED-VIDEO-URL%' THEN
        SET modified_content = 'Shared a video';
    ELSEIF LENGTH(NEW.content) > 50 THEN
        SET modified_content = CONCAT(SUBSTR(NEW.content, 1, 17), '...');
    ELSE
        SET modified_content = NEW.content;
    END IF;

    UPDATE phone_tiktok_channels
    SET last_message = modified_content
    WHERE id = NEW.channel_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_twitter_update_counts_after_follow
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_twitter_update_counts_after_follow
AFTER INSERT ON phone_twitter_follows
FOR EACH ROW
BEGIN
    -- Increment the follower_count for the followed user
    UPDATE phone_twitter_accounts
    SET follower_count = follower_count + 1
    WHERE username = NEW.followed;

    -- Increment the following_count for the follower user
    UPDATE phone_twitter_accounts
    SET following_count = following_count + 1
    WHERE username = NEW.follower;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_twitter_update_counts_after_unfollow
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_twitter_update_counts_after_unfollow
AFTER DELETE ON phone_twitter_follows
FOR EACH ROW
BEGIN
    -- Decrement the follower_count for the followed user
    UPDATE phone_twitter_accounts
    SET follower_count = follower_count - 1
    WHERE username = OLD.followed;

    -- Decrement the following_count for the follower user
    UPDATE phone_twitter_accounts
    SET following_count = following_count - 1
    WHERE username = OLD.follower;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_twitter_update_like_count_after_like
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_twitter_update_like_count_after_like
AFTER INSERT ON phone_twitter_likes
FOR EACH ROW
BEGIN
    UPDATE phone_twitter_tweets
    SET like_count = like_count + 1
    WHERE id = NEW.tweet_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_twitter_update_like_count_after_unlike
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_twitter_update_like_count_after_unlike
AFTER DELETE ON phone_twitter_likes
FOR EACH ROW
BEGIN
    UPDATE phone_twitter_tweets
    SET like_count = like_count - 1
    WHERE id = OLD.tweet_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_twitter_update_retweet_count_after_retweet
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_twitter_update_retweet_count_after_retweet
AFTER INSERT ON phone_twitter_retweets
FOR EACH ROW
BEGIN
    UPDATE phone_twitter_tweets
    SET retweet_count = retweet_count + 1
    WHERE id = NEW.tweet_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.phone_twitter_update_retweet_count_after_unretweet
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER IF NOT EXISTS phone_twitter_update_retweet_count_after_unretweet
AFTER DELETE ON phone_twitter_retweets
FOR EACH ROW
BEGIN
    UPDATE phone_twitter_tweets
    SET retweet_count = retweet_count - 1
    WHERE id = OLD.tweet_id;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Dumping structure for trigger esse.update_last_modified_on_status_change
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER update_last_modified_on_status_change
                BEFORE UPDATE ON s_billing_invoices
                FOR EACH ROW
                BEGIN
                    IF OLD.status <> NEW.status THEN
                        SET NEW.last_modified = CURRENT_TIMESTAMP();
                    END IF;
                END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
