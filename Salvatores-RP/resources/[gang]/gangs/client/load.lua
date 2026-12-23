local ESX                    = nil
local PlayerData, MyGangData = {}, {}
local KeyPressedCD           = false

CreateThread(function()
    while ESX == nil do
        TriggerEvent(Config.ESX, function(obj) ESX = obj end)
        Wait(500)
    end
    PlayerData = ESX.GetPlayerData()
end)
-----------------------------
--- ESX
-----------------------------
RegisterNetEvent(Config.DefaultEvents['setGang'])
AddEventHandler(Config.DefaultEvents['setGang'], function(gang)
    PlayerData.gang = gang
    -- RemveoAllZones()
    RemoveAllMarkers()

	-- UPDATE
    -- LoadZoneOfGangOptions()
    if PlayerData.gang.name ~= 'nogang' then
        LoadMyGangOptions()
    end
end)
RegisterNetEvent(Config.DefaultEvents['playerLoaded'])
AddEventHandler(Config.DefaultEvents['playerLoaded'], function(xPlayer)
    PlayerData = xPlayer
    -- RemveoAllZones()
    RemoveAllMarkers()
	-- UPDATE
    -- LoadZoneOfGangOptions()
    if PlayerData.gang.name ~= 'nogang' then
        LoadMyGangOptions()
    end
end)
RegisterNetEvent('For5M:UpdateMyGang')
AddEventHandler('For5M:UpdateMyGang', function(GangName)
    RemveoAllZones()
    if PlayerData.gang.name == GangName then
        RemoveAllMarkers()

        LoadMyGangOptions()
    end
	-- UPDATE
    -- LoadZoneOfGangOptions()
end)

RegisterNetEvent('For5M:UpdateMyGangOthersData')
AddEventHandler('For5M:UpdateMyGangOthersData', function(GangName, OthersData)
    if PlayerData.gang.name == GangName then
        MyGangData.others = OthersData
    end
end)
AddEventHandler('onResourceStart', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    Wait(1000)
    while ESX == nil do Wait(500) end
    ESX.TriggerServerCallback('FMGangs:GetPlayerData', function(data)
        PlayerData = data
        -- RemveoAllZones()
        RemoveAllMarkers()

        LoadMyGangOptions()
	    -- UPDATE
        -- LoadZoneOfGangOptions()
    end)
end)
AddEventHandler('onResourceStop', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    -- RemveoAllZones()
    RemoveAllMarkers()
end)
-----------------------------
-- Load Zone For All
-----------------------------
function LoadZoneOfGangOptions()
    ESX.TriggerServerCallback('FMGangs:GetAllGangs', function(data)
        for k, v in pairs(data) do
            -- if type(data[k].blip) == 'table' then
            --     for key, blip in pairs(data[k].blip) do
            --         MakeZoneForRadius(vector3(blip.coord.x, blip.coord.y, blip.coord.z), 50.0, 73)
            --     end
            -- end
            if type(data[k].flag) == 'table' then
                for key, flag in pairs(data[k].flag) do
                    flag.label = false
                    CreateMarker('flag' .. '-' .. key, flag)
                end
            end
            if type(data[k].bots) == 'table' then
                for key, bots in pairs(data[k].bots) do
                    bots.label = false
                    CreateMarker('bots' .. '-' .. key, bots)
                end
            end
        end
    end)
end

-----------------------------
--- load Functions
-----------------------------
function LoadMyGangOptions()
    ESX.TriggerServerCallback('For5M:GetGangData', function(Active, data)
        MyGangData = {}
        if Active then
            MyGangData.gang_name = data.label
            MyGangData.Active = true
            MyGangData.others = data.others
            MyGangData.grades = data.grades
            ----------------------
            MyGangData.blip = data.blip or {}

            for k, blip in pairs(MyGangData.blip) do
                CreateBlip(MyGangData.gang_name, blip)
            end
            ----------------------
            MyGangData.boss = data.boss or {}
            for k, boss in pairs(MyGangData.boss) do
                boss.label = 'boss'
                CreateMarker('boss' .. '-' .. k, boss, function(KeyPressed)
                    OpenBossMenu()
                end)
            end
            ---------------------
            MyGangData.locker = data.locker or {}
            for k, locker in pairs(MyGangData.locker) do
                locker.label = 'locker'
                CreateMarker('locker' .. '-' .. k, locker, function(KeyPressed)
                    OpenLockerMenu(MyGangData.others)
                end)
            end
            ---------------------
            MyGangData.armory = data.armory or {}
            for k, armory in pairs(MyGangData.armory) do
                armory.label = 'armory'
                CreateMarker('armory' .. '-' .. k, armory, function(KeyPressed)
                    OpenArmoryMenu(armory.code)
                end)
            end
            ---------------------
            MyGangData.craft = data.craft or {}
            for k, craft in pairs(MyGangData.craft) do
                craft.label = 'craft'
                CreateMarker('craft' .. '-' .. k, craft, function(KeyPressed)
                    OpenCraftMenu()
                end)
            end
            ---------------------
            MyGangData.shop = data.shop or {}
            for k, shop in pairs(MyGangData.shop) do
                shop.label = 'Shop'
                CreateMarker('shop' .. '-' .. k, shop, function(KeyPressed)
                    OpenShopMenu()
                end)
            end
            ---------------------
            MyGangData.veh = data.veh or {}
            for k, veh in pairs(MyGangData.veh) do
                veh.label = 'vehicle'
                CreateMarker('veh' .. '-' .. k, veh, function(KeyPressed)
                    OpenVehicleMenu()
                end)
            end
            ---------------------
            MyGangData.vehspawn = data.vehspawn or {}
            ---------------------
            MyGangData.heli = data.heli or {}
            for k, heli in pairs(MyGangData.heli) do
                heli.label = 'heli'
                CreateMarker('heli' .. '-' .. k, heli, function(KeyPressed)
                    OpenHeliMenu()
                end)
            end
            ---------------------
            MyGangData.helispawn = data.helispawn or {}
            ---------------------
            MyGangData.boat = data.boat or {}
            for k, boat in pairs(MyGangData.boat) do
                boat.label = 'boat'
                CreateMarker('boat' .. '-' .. k, boat, function(KeyPressed)
                    OpenBoatMenu()
                end)
            end
            ---------------------
            MyGangData.boatspawn = data.boatspawn or {}
            ---------------------
            MyGangData.delete = data.deletecars or {}
            for k, delete in pairs(MyGangData.delete) do
                delete.label = 'delete'
                CreateMarker('delete' .. '-' .. k, delete, function(KeyPressed)
                    DeleteTheVehicle()
                end)
            end
            ---------------------
        else
            Notifiaction('Your Gang Is Not Active')
        end
    end, PlayerData.gang.name)
end

----------------------
--- Options
----------------------
function OpenBossMenu()
    TriggerEvent("FMGangsBoss:client:OpenMenu")
end

function OpenLockerMenu(GangOthers)
    local elements1 = {}
    ESX.TriggerServerCallback('FMGangs:GetRankAccess', function(access)
        table.insert(elements1, { label = 'Citizen Clothes', value = 'self' })
        table.insert(elements1, { label = 'Gang Clothes', value = 'list' })
        table.insert(elements1, { label = 'Gang Armour', value = 'Armour' })
        if access['setclothe'] then
            table.insert(elements1, { label = 'Clothing management', value = 'manage' })
        end
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'Lebas_menu',
            {
                title    = 'Clothes Menu',
                align    = 'center',
                elements = elements1
            },
            function(data, menu)
                if data.current.value == 'self' then
                    ESX.TriggerServerCallback(Config.Skin .. ':' .. 'getPlayerSkin', function(skin)
                        TriggerEvent(Config.skinchanger .. ':' .. 'loadSkin', skin)
                    end)
                elseif data.current.value == 'Armour' then
                    SetPedArmour(PlayerPedId(), MyGangData.others.armor)
                elseif data.current.value == 'list' then
                    local elements2 = {}
                    ESX.TriggerServerCallback('FMGangs:GetRankCloths', function(Dataa)
                        if Dataa[1] == nil then return Notifiaction('Lebasi Set Nashode') end
                        for k, v in pairs(Dataa) do
                            table.insert(elements2, { label = v.name, value = json.decode(v.outfit) })
                        end
                        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'Lebas_menu2',
                            {
                                title    = 'Clothes Menu',
                                align    = 'center',
                                elements = elements2
                            },
                            function(data2, menu2)
                                ESX.TriggerServerCallback(Config.Skin .. ':' .. 'getPlayerSkin',
                                    function(skin)
                                        TriggerEvent(Config.skinchanger .. ':loadClothes', skin, data2.current.value)
                                    end)
                            end, function(data2, menu2)
                                menu2.close()
                            end)
                    end)
                elseif data.current.value == 'manage' then
                    SelectRank(MyGangData.grades, function(grade)
                        local FirstClothesSkin = {}
                        ESX.TriggerServerCallback(Config.Skin .. ':' .. 'getPlayerSkin', function(myskin)
                            FirstClothesSkin = myskin
                        end)
                        ESX.TriggerServerCallback('FMGangs:GetRankClothsByRank', function(Outfitss)
                            local elements3 = {}
                            for k, v in pairs(Outfitss) do
                                table.insert(elements3, { label = v.name, value = k, fulldata = v })
                            end
                            table.insert(elements3, { label = 'Add Outfit', value = 'add' })
                            ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'Lebas_menu22212',
                                {
                                    title    = 'Clothes Menu',
                                    align    = 'center',
                                    elements = elements3
                                },
                                function(data44, menu44)
                                    if data44.current.value == 'add' then
                                        TriggerEvent(Config.MenuSkintrigger, function(skindata, skinmenu)
                                                skinmenu.close()
                                                ESX.UI.Menu.CloseAll()
                                                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'lebas_name', {
                                                    title = 'OutfitName'
                                                }, function(savedata, savemenu)
                                                    local name = savedata.value
                                                    if name == nil then
                                                        ESX.ShowNotification('Lotfam Esm Ra Vared Konid')
                                                    else
                                                        ESX.TriggerServerCallback(Config.Skin .. ':' .. 'getPlayerSkin',
                                                            function(myskin)
                                                                TriggerEvent(Config.skinchanger .. ':' .. 'getSkin',
                                                                    function(skin)
                                                                        ESX.TriggerServerCallback('FMGangs:SetClothRank',
                                                                            function()
                                                                                TriggerServerEvent('For5M:SendLog',
                                                                                    GetPlayerServerId(PlayerId()),
                                                                                    'Locker',
                                                                                    'New Clothe Add To Locker  | ' ..
                                                                                    name)
                                                                            end, grade, skin, name)
                                                                    end)
                                                                TriggerEvent(Config.skinchanger .. ':' .. 'loadSkin',
                                                                    FirstClothesSkin)
                                                                Wait(tonumber(1000))
                                                                TriggerServerEvent(Config.Skin .. ':' .. 'save',
                                                                    FirstClothesSkin)
                                                                Wait(tonumber(1000))
                                                                ESX.TriggerServerCallback(
                                                                    Config.Skin .. ':' .. 'getPlayerSkin',
                                                                    function(skin, jobSkin)
                                                                        TriggerEvent(
                                                                            Config.skinchanger .. ':' .. 'loadSkin', skin)
                                                                    end)
                                                            end)
                                                    end
                                                end, function(savedata, savemenu)
                                                    savemenu.close()
                                                end)
                                            end,
                                            function(skindata, skinmenu)
                                                skinmenu.close()
                                            end,
                                            {
                                                "tshirt_1",
                                                "tshirt_2",
                                                "torso_1",
                                                "torso_2",
                                                "decals_1",
                                                "decals_2",
                                                "arms",
                                                "mask_1",
                                                "mask_2",
                                                "pants_1",
                                                "pants_2",
                                                "shoes_1",
                                                "shoes_2",
                                                "chain_1",
                                                "chain_2",
                                                "helmet_1",
                                                "helmet_2",
                                                "glasses_1",
                                                "glasses_2",
                                                "bags_1",
                                                "bags_2",
                                                "bproof_1",
                                                "bproof_2",
                                            }, function(name, value)

                                            end)
                                    else
                                        local elements4 = {}
                                        table.insert(elements4,
                                            { label = 'Edit Clothe', value = 'edit', fulldata = data44.current.fulldata })
                                        table.insert(elements4,
                                            { label = 'Delete Clothe', value = 'del', fulldata = data44.current.fulldata })
                                        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'Lebas_menu4',
                                            {
                                                title    = 'Clothes Menu',
                                                align    = 'center',
                                                elements = elements4
                                            },
                                            function(data4, menu4)
                                                if data4.current.value == 'edit' then
                                                    ESX.TriggerServerCallback(Config.Skin .. ':' .. 'getPlayerSkin',
                                                        function(skin)
                                                            TriggerEvent(Config.skinchanger .. ':loadClothes', skin,
                                                                json.decode(data44.current.fulldata.outfit))
                                                        end)
                                                    TriggerEvent(Config.MenuSkintrigger, function(skindata, skinmenu)
                                                            skinmenu.close()
                                                            Wait(1000)
                                                            ESX.TriggerServerCallback(
                                                                Config.Skin .. ':' .. 'getPlayerSkin', function(myskin)
                                                                    TriggerServerEvent(Config.Skin .. ':' .. 'save',
                                                                        myskin)
                                                                    TriggerEvent(Config.skinchanger .. ':' .. 'getSkin',
                                                                        function(skin)
                                                                            ESX.UI.Menu.CloseAll()
                                                                            ESX.TriggerServerCallback(
                                                                                'FMGangs:SetClothRank2', function()
                                                                                    TriggerServerEvent('For5M:SendLog',
                                                                                        GetPlayerServerId(PlayerId()),
                                                                                        'Locker',
                                                                                        ' Edit Clothe | ' ..
                                                                                        data44.current.fulldata.name)
                                                                                end, grade, skin,
                                                                                data44.current.fulldata.name)
                                                                        end)
                                                                    TriggerEvent(Config.skinchanger .. ':' .. 'loadSkin',
                                                                        myskin)
                                                                    Wait(tonumber(1000))
                                                                    TriggerServerEvent(Config.Skin .. ':' .. 'save',
                                                                        myskin)
                                                                    Wait(tonumber(1000))
                                                                    ESX.TriggerServerCallback(
                                                                        Config.Skin .. ':' .. 'getPlayerSkin',
                                                                        function(skin, jobSkin)
                                                                            TriggerEvent(
                                                                                Config.skinchanger .. ':' .. 'loadSkin',
                                                                                skin)
                                                                        end)
                                                                end)
                                                        end,
                                                        function(skindata, skinmenu)
                                                            skinmenu.close()
                                                        end,
                                                        {
                                                            "tshirt_1",
                                                            "tshirt_2",
                                                            "torso_1",
                                                            "torso_2",
                                                            "decals_1",
                                                            "decals_2",
                                                            "arms",
                                                            "mask_1",
                                                            "mask_2",
                                                            "pants_1",
                                                            "pants_2",
                                                            "shoes_1",
                                                            "shoes_2",
                                                            "chain_1",
                                                            "chain_2",
                                                            "helmet_1",
                                                            "helmet_2",
                                                            "glasses_1",
                                                            "glasses_2",
                                                            "bags_1",
                                                            "bags_2",
                                                            "bproof_1",
                                                            "bproof_2",
                                                        }, function(name, value)

                                                        end)
                                                elseif data4.current.value == 'del' then
                                                    ESX.TriggerServerCallback('FMGangs:DelClothRank', function()
                                                        ESX.UI.Menu.CloseAll()
                                                    end, grade, data4.current.fulldata.name)
                                                end
                                            end, function(data4, menu4)
                                                menu4.close()
                                            end)
                                    end
                                end, function(data44, menu44)
                                    menu44.close()
                                end)
                        end, grade)
                    end)
                end
            end, function(data, menu)
                menu.close()
                isMenuOpen = false
            end)
            isMenuOpen = true
    end)
end

function SelectRank(Ranks, cb)
    local elements = {}
    for k, v in pairs(Ranks) do
        table.insert(elements, { label = v.label, value = v.grade })
    end
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'Lebas_menu2',
        {
            title    = 'Select Rank',
            align    = 'center',
            elements = elements
        },
        function(data2, menu2)
            cb(data2.current.value)
        end, function(data2, menu2)
            menu2.close()
        end)
end

function OpenArmoryMenu(armory)
    if KeyPressedCD then return end
    KeyPressedCD = true
    SetTimeout(1500, function() KeyPressedCD = false end)
    ESX.TriggerServerCallback('For5M:OpenInventory', function(open)
        if not open then
            Notifiaction('Can`t Open Armory , try again ')
        end
    end, armory)
end

function OpenCraftMenu()
    if KeyPressedCD then return end
    KeyPressedCD = true
    SetTimeout(1500, function() KeyPressedCD = false end)
    TriggerEvent('For5M:OpenCraftMenu')
end

function OpenShopMenu()
    if KeyPressedCD then return end
    KeyPressedCD = true
    SetTimeout(1500, function() KeyPressedCD = false end)
    TriggerEvent('FMBlackMarket:openShop')
end

function OpenVehicleMenu()
    if IsPedInAnyVehicle(PlayerPedId()) then return end
    if KeyPressedCD then return end
    KeyPressedCD = true
    SetTimeout(1500, function() KeyPressedCD = false end)
    if next(MyGangData.vehspawn) then
        local Distance, Key = GetNeaestrCoordsValueInTable(MyGangData.vehspawn)
        if Distance < 80.0 then
            ESX.TriggerServerCallback('FMGangs:GetRankAccess', function(access)
                if access['garage'] then
                    TriggerEvent('OpenGarageMenu', {
                        x = MyGangData.vehspawn[Key].coord.x,
                        y = MyGangData.vehspawn[Key].coord.y,
                        z = MyGangData.vehspawn[Key].coord.z,
                        h = MyGangData.vehspawn[Key].heading
                    }, PlayerData.gang.name, 'car')
                else
                    Notifiaction('You Does Not Have Access To Open Garage !!')
                end
            end)
        else
            Notifiaction(' This Gang Does not Have Any Vehicle Spawn Point Near You !!')
        end
    else
        Notifiaction(' This Gang Does not Have Any Vehicle Spawn Point !!')
    end
end

function OpenHeliMenu()
    if IsPedInAnyVehicle(PlayerPedId()) then return end
    if KeyPressedCD then return end
    KeyPressedCD = true
    SetTimeout(1500, function() KeyPressedCD = false end)
    if next(MyGangData.helispawn) then
        local Distance, Key = GetNeaestrCoordsValueInTable(MyGangData.helispawn)

        if Distance < 80.0 then
            ESX.TriggerServerCallback('FMGangs:GetRankAccess', function(access)
                if access['heliaccse'] then
                    TriggerEvent('OpenGarageMenu', {
                        x = MyGangData.helispawn[Key].coord.x,
                        y = MyGangData.helispawn[Key].coord.y,
                        z = MyGangData.helispawn[Key].coord.z,
                        h = MyGangData.helispawn[Key].heading
                    }, PlayerData.gang.name, 'aircraft')
                else
                    Notifiaction('You Does Not Have Access To Open Heli Garage !!')
                end
            end)
        else
            Notifiaction(' This Gang  Does not Have Any Heli Spawn Point  Near You !!')
        end
    else
        Notifiaction(' This Gang Does not Have Any Heli Spawn Point !!')
    end
end

function OpenBoatMenu()
    if IsPedInAnyVehicle(PlayerPedId()) then return end
    if KeyPressedCD then return end
    KeyPressedCD = true
    SetTimeout(1500, function() KeyPressedCD = false end)
    if next(MyGangData.boatspawn) then
        local Distance, Key = GetNeaestrCoordsValueInTable(MyGangData.boatspawn)
        if Distance < 80.0 then
            ESX.TriggerServerCallback('FMGangs:GetRankAccess', function(access)
                if access['boataccse'] then
                    TriggerEvent('OpenGarageMenu', {
                        x = MyGangData.boatspawn[Key].coord.x,
                        y = MyGangData.boatspawn[Key].coord.y,
                        z = MyGangData.boatspawn[Key].coord.z,
                        h = MyGangData.boatspawn[Key].heading
                    }, PlayerData.gang.name, 'boat')
                else
                    Notifiaction('You Does Not Have Access To Open Boat Garage !!')
                end
            end)
        else
            Notifiaction(' This Gang  Does not Have Any Boat Spawn Point Near You !!')
        end
    else
        Notifiaction(' This Gang Does not Have Any Boat Spawn Point !!')
    end
end

local damages = {}
function DeleteTheVehicle(type)
    if KeyPressedCD then return end
    local Vehicle = GetVehiclePedIsIn(PlayerPedId())
    local veh = GetVehiclePedIsUsing(PlayerPedId())
    if DoesEntityExist(Vehicle) then
        ESX.TriggerServerCallback('For5mG-garage:getvehiclebyplate', function(gangveh)
            if gangveh then
                local props = ESX.Game.GetVehicleProperties(Vehicle)
                local plate = props.plate
                TaskLeaveVehicle(PlayerPedId(), veh, 0)
                while IsPedInVehicle(PlayerPedId(), veh, true) do
                    Citizen.Wait(0)
                end
                SetVehicleEngineOn(veh, false, false, true)
                Citizen.Wait(500)
                damages[plate] = exports['s_Garage']:GetVehicleProperties(veh)
                NetworkFadeOutEntity(veh, true, true)
                Citizen.Wait(100)
                TriggerServerEvent("s_Garage:putInVehicle", plate, 'Garage Gang', props, damages[plate])
                ESX.Game.DeleteVehicle(Vehicle)
                TriggerServerEvent('For5M:SendLog', GetPlayerServerId(PlayerId()), 'Garage', 'stored Vehicle')
            else
                Notifiaction('This Vehicle Its Not For This Gang')
            end
        end, GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId())))
    end
end

-------------------------
--- Gang Menu
-------------------------
AddEventHandler('onKeyDown', function(key)
    if key == 'f5' and PlayerData.gang.name ~= 'nogang' and next(MyGangData) and MyGangData.Active and not ESX.isDeadOrCuff() then
        OpenGangMenu(MyGangData)
    end
end)
function OpenGangMenu(MyGangData)
    local elements = {}
    if tonumber(MyGangData.others.search) == 1 then
        table.insert(elements, { label = 'Search', value = 'search' })
    end
    if tonumber(MyGangData.others.cuff) == 1 then
        table.insert(elements, { label = 'Cuff', value = 'cuff' })
        table.insert(elements, { label = 'UnCuff', value = 'uncuff' })
        table.insert(elements, { label = 'Drag', value = 'drag' })
        table.insert(elements, { label = 'Put in Veh', value = 'putin' })
        table.insert(elements, { label = 'Put out Veh', value = 'putout' })
    end
    -- if tonumber(MyGangData.others.lockpick) == 1 then
    --     table.insert(elements, { label = 'LockPick', value = 'lock' })
    -- end
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'gang_menu',
        {
            title    = 'Action Menu',
            align    = 'right',
            elements = elements
        },
        function(data, menu)
            menu.close()
            if data.current.value == 'search' then
                TriggerEvent(Config.DefaultEvents['Search'])
            elseif data.current.value == 'cuff' then
                exports['s_Jobs']:cuffplayer()
            elseif data.current.value == 'uncuff' then
                exports['s_Jobs']:uncuffplayer()
            elseif data.current.value == 'drag' then
                exports['s_Jobs']:dragplayer()
            elseif data.current.value == 'putin' then
                exports['s_Jobs']:putinvehicle()
            elseif data.current.value == 'putout' then
                exports['s_Jobs']:putoutvehicle()
            elseif data.current.value == 'lock' then
                TriggerEvent(Config.DefaultEvents['LockPick'])
            end
        end, function(data, menu)
            menu.close()
        end)
end

RegisterNetEvent('For5M:LockPick')
AddEventHandler("For5M:LockPick", function()
    local playerPed = GetPlayerPed(-1)


    if IsPedSittingInAnyVehicle(playerPed) then
        ESX.ShowNotification('Savar Mashin Nmishe')
        return
    end



    ESX.selectVehicleMenu(function(targetVehicle)
        if targetVehicle and targetVehicle ~= 0 and DoesEntityExist(targetVehicle) then
            IsBusy = true
            TaskStartScenarioInPlace(playerPed, "WORLD_HUMAN_WELDING", 0, true)
            SetVehicleAlarm(targetVehicle, true)
            StartVehicleAlarm(targetVehicle)
            SetVehicleAlarmTimeLeft(targetVehicle, 20000)

            TriggerEvent("mythic_progbar:client:progress", {
                name = "lockpicking_veh",
                duration = 10000,
                label = "Dar Hal Baaz Kardan Mashin...",
                useWhileDead = false,
                canCancel = true,
                controlDisables = {
                    disableMovement = true,
                    disableCarMovement = true,
                    disableMouse = false,
                    disableCombat = true,
                }
            }, function(status)
                if not status then
                    SetVehicleDoorsLocked(targetVehicle, 1)
                    SetVehicleDoorsLockedForAllPlayers(targetVehicle, false)
                    ClearPedTasksImmediately(playerPed)
                    ESX.ShowNotification('Dar Vehicles Baz Shod')
                    IsBusy = false
                else
                    IsBusy = false
                    ClearPedTasksImmediately(playerPed)
                end
            end)
        else
            ESX.ShowNotification('Mashini Nazdik Nist!')
            return
        end
    end, 3.0)
end)


function loadanimdict(dictname)
    if not HasAnimDictLoaded(dictname) then
        RequestAnimDict(dictname)
        while not HasAnimDictLoaded(dictname) do
            Wait(1)
        end
    end
end
