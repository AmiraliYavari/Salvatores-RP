ALTER TABLE owned_vehicles ADD COLUMN IF NOT EXISTS stored tinyint(1) NOT NULL DEFAULT 1;
ALTER TABLE owned_vehicles ADD COLUMN IF NOT EXISTS damage  longtext NULL DEFAULT NULL;
ALTER TABLE owned_vehicles ADD COLUMN IF NOT EXISTS body_damage varchar(50) NOT NULL DEFAULT '1000';
ALTER TABLE owned_vehicles ADD COLUMN IF NOT EXISTS parking varchar(50) NULL DEFAULT NULL;
ALTER TABLE owned_vehicles ADD COLUMN IF NOT EXISTS engine_damage varchar(50) DEFAULT '1000';
ALTER TABLE owned_vehicles ADD COLUMN IF NOT EXISTS job varchar(50) NOT NULL DEFAULT 'civ';;
