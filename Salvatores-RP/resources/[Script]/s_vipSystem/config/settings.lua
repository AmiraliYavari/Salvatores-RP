Settings = {} 

Settings.Debug = false -- This will print debug messages to the console.
Settings.DebugPrint = function(...)
    print("[VIP DEBUG]:", ...)
end

Settings.Framework = "esx" -- "esx" or "qb"
Settings.Mysql = "oxmysql" -- "mysql-async" or "oxmysql" or "ghmattimysql"

Settings.Phone = "qb-phone" -- "qb-phone" or "gksphone" or "gcphone"
Settings.PhoneCustomElse = false -- Read the text under, if you make it true you should follow those steps. Otherwise it should remain false
-- If you have a problem with phone number customization, check the query on utils > server.lua [line 238] and edit it to your liking.


Settings.openWithCommand = true -- This will open the menu with a command. If you want to open the menu with a command set this to true.
Settings.openCommand = "shop" -- This is the command that will open the menu. If you have openWithCommand set to true, you can change this to whatever you want. 

Settings.CashOrBank = "bank" -- "cash" or "bank" 

Settings.VehicleStored = 1 -- JUST FOR ESX 

-- item types should be same as your database table names
Settings.SqlVehicleType = "vehicle" -- This is the table name in your database for vehicles. If you want to change the table name, you can change this to whatever you want.
Settings.SqlAirType = "aircraft" -- This is the table name in your database for aircraft. If you want to change the table name, you can change this to whatever you want.
Settings.SqlBoatType = "boat" -- This is the table name in your database for boats. If you want to change the table name, you can change this to whatever you want.

Settings.testDriveBlip = true -- This will show a blip on the map for the test drive location. If you want to show a blip set this to true.
Settings.testDriveBlipText = "Test Drive" -- This is the text that will be displayed on the blip. If you have testDriveBlip set to true, you can change this to whatever you want.
Settings.testDriveDrawText = "Test Drive Zone" -- This is the text that will be displayed when the player is near the test drive location. If you want to change the test drive text, you can change this to whatever you want.
Settings.testDriveTime = 20 -- This is the time in second that the player will have to test drive the vehicle. If you want to change the test drive time, you can change this to whatever you want.
Settings.testDriveCoord = vector3(-844.631592, -3370.680908, 12.944474) -- This is the coordinates that the player will be teleported to when they test drive the vehicle. If you want to change the test drive coordinates, you can change this to whatever you want.
Settings.testDriveCarSpawn = vec4(-844.614197, -3370.685059, 13.944474, 330.175812) -- This is the coordinates that the player will be teleported to when they test drive the vehicle. If you want to change the test drive coordinates, you can change this to whatever you want.

Settings.GiveAddKeys = false -- This will give the player keys when they buy a vehicle. If you want to give keys set this to true.
Settings.GiveAddKeysFunction = function(newPlate)
    TriggerEvent("vehiclekeys:client:SetOwner", newPlate)
end

