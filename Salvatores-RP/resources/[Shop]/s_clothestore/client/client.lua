local cam, cameraOffset = nil
local lastSkin = nil
local clothestorecallback = nil
local isMenuOpened = false
local handsup = false
local gender = nil
ClotheOpen = false

if Config.Core == "ESX" then
    ESX = Config.CoreExport()
end

function HidePlayers()
    CreateThread(function()
        while ClotheOpen do
            local time = 500
            time = 1
            for _, player in ipairs(GetActivePlayers()) do
                if player ~= PlayerId() and NetworkIsPlayerActive(player) then
                    NetworkFadeInEntity(GetPlayerPed(player), true)
                end
            end
            Wait(time)
        end
        for _, player in ipairs(GetActivePlayers()) do
            if player ~= PlayerId() and NetworkIsPlayerActive(player) then
                NetworkFadeOutEntity(GetPlayerPed(player), false)
            end
        end
    end)
end

local function DeleteSkinCam()
    FreezeEntityPosition(PlayerPedId(), false)
    ClearPedTasks(PlayerPedId())
    ClearPedTasksImmediately(PlayerPedId())
    SetCamActive(cam, false)
    cam = nil
    RenderScriptCams(false, true, 500, true, true)
    if Config.BlurBehindPlayer then
        ClearTimecycleModifier()
    end
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    ClearPedTasks(PlayerPedId())
    isMenuOpened = false
    Config.Hud:Enable()
    if Config.UseQSInventory then
        exports[Config.QSInventoryName]:setInClothing(false)
    end
end

local function openSaveMenu()
    if not Config.SaveClothesMenu then
        return
    end
    isMenuOpened = true
    if Config.Core == "ESX" then
        ESX.TriggerServerCallback('vms_clothestore:checkPropertyDataStore', function(foundStore)
            if foundStore then
                if Config.Menu == "esx_menu_default" then
                    local elements = {
                        { label = Config.Translate['menu:yes'].name, value = 'yes' },
                        { label = Config.Translate['menu:no'].name,  value = 'no' },
                    }
                    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'shop',
                        {
                            title = Config.Translate['menu:header'].name,
                            elements = elements,
                            align = Config.ESXMenuDefault_Align
                        }, function(data, menu)
                            if data.current.value == 'yes' then
                                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'input_name',
                                    { title = Config.Translate['esx_menu_default:header'] }, function(data2, menu2)
                                        if string.len(data2.value) < 1 then
                                            return ESX.ShowNotification('Name Kame')
                                        end
                                        if data2.value then
                                            TriggerEvent('skinchanger:getSkin', function(skin)
                                                TriggerServerEvent('vms_clothestore:saveOutfit', data2.value, skin)
                                            end)
                                            menu2.close()
                                            menu.close()
                                            isMenuOpened = false
                                        end
                                    end, function(data2, menu2)
                                        menu2.close()
                                    end)
                            elseif data.current.value == 'no' then
                                isMenuOpened = false
                                menu.close()
                            end
                        end, function(data, menu)
                            isMenuOpened = false
                            menu.close()
                        end)
                end
            end
        end)
    end
end

local function OpenManage()
    if Config.Core == "ESX" then
        if Config.Menu == "esx_menu_default" then
            ESX.TriggerServerCallback("vms_clothestore:getPlayerDressing", function(dressing)
                local elements = {}
                for i = 1, #dressing, 1 do
                    elements[#elements + 1] = { label = dressing[i] }
                end
                ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'select_option', {
                    title = Config.Translate['manage_header'].name,
                    elements = elements,
                    align = Config.ESXMenuDefault_Align
                }, function(data, menu)
                    if data.current.label then
                        local elements2 = {
                            { label = Config.Translate['remove_yes'].name, value = "yes", id = data.current.label },
                            { label = Config.Translate['remove_no'].name,  value = "no" }
                        }
                        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'select_option2', {
                            title = (Config.Translate['title_remove'].name):format(data.current.label),
                            elements = elements2,
                            align = Config.ESXMenuDefault_Align
                        }, function(data2, menu2)
                            if data2.current.value == "yes" and data2.current.id then
                                TriggerServerEvent('vms_clothestore:removeClothe', data2.current.id)
                                menu2.close()
                                isMenuOpened = false
                            else
                                menu2.close()
                                OpenManage()
                            end
                        end, function(data2, menu2)
                            menu2.close()
                            isMenuOpened = false
                        end)
                        menu.close()
                    end
                end, function(data, menu)
                    isMenuOpened = false
                    menu.close()
                end)
            end)
        end
    end
end

local function OpenWardrobe()
    if Config.UseQSInventory then
        exports[Config.QSInventoryName]:setInClothing(true)
    end
    if Config.Core == "ESX" then
        if Config.Menu == "esx_menu_default" then
            ESX.TriggerServerCallback("vms_clothestore:getPlayerDressing", function(dressing)
                local elements = {}
                for i = 1, #dressing, 1 do
                    elements[#elements + 1] = { label = dressing[i], value = i }
                end
                ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'select_option',
                    {
                        title = Config.Translate['wardrobe_header'].name,
                        elements = elements,
                        align = Config.ESXMenuDefault_Align
                    }, function(data, menu)
                        if data.current.value then
                            TriggerEvent("skinchanger:getSkin", function(skin)
                                ESX.TriggerServerCallback("vms_clothestore:getPlayerOutfit", function(clothes)
                                    TriggerEvent("skinchanger:loadClothes", skin, clothes)
                                    TriggerEvent("esx_skin:setLastSkin", skin)
                                    TriggerEvent('skinchanger:getSkin', function(skin)
                                        TriggerServerEvent('esx_skin:save', skin)
                                    end)
                                end, data.current.value)
                            end)
                        end
                    end, function(data, menu)
                        isMenuOpened = false
                        if Config.UseQSInventory then
                            exports[Config.QSInventoryName]:setInClothing(false)
                        end
                        menu.close()
                    end)
            end)
        end
    end
end

local function SelectCategory(store, storeId)
    if Config.Menu == "esx_menu_default" then
        local elements = {
            { icon = Config.Translate['open_wardrobe'].icon, label = Config.Translate['open_wardrobe'].name, value = "wardrobe" },
            { icon = Config.Translate['open_manage'].icon,   label = Config.Translate['open_manage'].name,   value = "manage" },
            { icon = Config.Translate['open_store'].icon,    label = Config.Translate['open_store'].name,    value = "store" },
        }
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'select_option',
            { title = Config.Translate['select_option'].name, elements = elements, align = Config.ESXMenuDefault_Align },
            function(data, menu)
                if data.current.value == 'wardrobe' then
                    menu.close()
                    OpenWardrobe()
                    isMenuOpened = true
                elseif data.current.value == 'store' then
                    menu.close()
                    OpenClothestore(store, storeId)
                    isMenuOpened = true
                elseif data.current.value == "manage" then
                    menu.close()
                    OpenManage()
                    isMenuOpened = true
                end
            end, function(data, menu)
                isMenuOpened = false
                menu.close()
            end)
    end
end

function OpenClothestore(storedata, storeId)
    if isMenuOpened then
        ESX.ShowNotification('DarHal Hazer Menu Clothes Store Baz Ast')
        return
    end
    if Config.Core == "ESX" then
        TriggerEvent('skinchanger:getSkin', function(skin)
            gender = skin.sex == 0 and 'male' or 'female'
            lastSkin = skin
        end)
        while not gender do
            Citizen.Wait(20)
        end
        refreshValues()
    end
    local data = {}
    local hasSkin = false
    local components, maxVals = getMaxValues()
    for i = 1, #components, 1 do
        data[components[i].name] = {
            value = components[i].value,
            min = components[i].min,
        }
        for k, v in pairs(maxVals) do
            if k == components[i].name then
                data[k].max = v
                break
            end
        end
    end

    TriggerEvent('skinchanger:getData', function(comp, max)
        for k, v in pairs(comp) do
            data[v.name].value = tonumber(v.value)
        end
        hasSkin = true
    end)

    while not hasSkin do
        Citizen.Wait(125)
    end

    if not DoesCamExist(cam) then
        cam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    end

    local myPed = PlayerPedId()
    local myCoords = GetEntityCoords(myPed)
    local myHeading = GetEntityHeading(myPed)
    cameraOffset = GetOffsetFromEntityInWorldCoords(myPed, 0.0, 0.0 + Config.DefaultCamDistance, 0.0)
    FreezeEntityPosition(myPed, true)
    SetCamActive(cam, true)
    RenderScriptCams(true, true, 500, true, true)

    SetCamCoord(cam, cameraOffset.x, cameraOffset.y, cameraOffset.z + 0.65)
    PointCamAtCoord(cam, myCoords.x, myCoords.y, myCoords.z + 0.65)
    SetCamFov(cam, 30.0)
    if Config.BlurBehindPlayer then
        SetTimecycleModifier('MP_corona_heist_DOF')
        SetTimecycleModifierStrength(1.0)
    end
    RequestAnimDict(Config.ClothingPedAnimation[1])
    while not HasAnimDictLoaded(Config.ClothingPedAnimation[1]) do
        Wait(1)
    end
    TaskPlayAnim(myPed, Config.ClothingPedAnimation[1], Config.ClothingPedAnimation[2], 8.0, 0.0, -1, 1, 0, 0, 0, 0)
    Config.Hud:Disable()
    if Config.UseQSInventory then
        exports[Config.QSInventoryName]:setInClothing(true)
    end
    local BlockedClothes = storedata.blockedClothes and storedata.blockedClothes[gender] or {}
    SendNUIMessage({
        action = 'openClothestore',
        disabledValues = BlockedClothes,
        handsUpKey = Config.HandsUpKey,
        enableHandsUpButton = Config.EnableHandsUpButtonUI,
        categories = storedata.categories,
        price = storedata.price,
        data = data,
        currentRotate = myHeading,
        type = storedata.type,
        store = storeId,
        currentDistance = Config.MaxDistance,
    })
    SetNuiFocus(true, true)
end

RegisterNUICallback('buyClothes', function(data)
    if Config.Core == "ESX" then
        if data.storetype == "shop" then
            ESX.TriggerServerCallback('vms_clothestore:payForClothes', function(callback)
                if callback then
                    DeleteSkinCam()
                    TriggerEvent('skinchanger:getSkin', function(skin)
                        TriggerServerEvent('esx_skin:save', skin)
                        openSaveMenu()
                    end)
                    if Config.SoundsEffects then
                        PlaySoundFrontend(-1, 'PURCHASE', 'HUD_LIQUOR_STORE_SOUNDSET', 1)
                    end
                else
                    if Config.SoundsEffects then
                        PlaySoundFrontend(-1, 'ERROR', 'HUD_LIQUOR_STORE_SOUNDSET', 1)
                    end
                end
            end, data.storeid, data.type, 'none')
        elseif data.storetype == "job" then
            TriggerEvent('skinchanger:getSkin', function(skin)
                if clothestorecallback then
                    clothestorecallback({
                        action = "success",
                        skin = skin,
                    })
                end
                DeleteSkinCam()
                clothestorecallback = nil
            end)
        end
    end
end)

RegisterNUICallback('cancelClothes', function(data)
    if data.storetype == "shop" then
        TriggerEvent('skinchanger:loadSkin', lastSkin)
    elseif data.storetype == "job" then
        if clothestorecallback then
            clothestorecallback({
                action = "cancel"
            })
        end
        clothestorecallback = nil
    end
    DeleteSkinCam()
end)

RegisterNUICallback("change", function(data)
    Character_ESX[data.type] = data.new
    if Config.Core == "ESX" then
        TriggerEvent('skinchanger:change', data.type, data.new)
    end
    local secondItem, secondValue = GetMaxVal(data.type)
    if secondItem and secondValue then
        SendNUIMessage({
            action = 'updateSecondValue',
            secondItem = secondItem,
            secondValue = secondValue
        })
        if Config.Core == "ESX" then
            TriggerEvent('skinchanger:change', secondItem, 0)
        end
    end
    if Config.SoundsEffects then
        PlaySoundFrontend(-1, "NAV_LEFT_RIGHT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
    end
end)

RegisterNUICallback("change_camera", function(data)
    if cam and data.type then
        local myPed = PlayerPedId()
        local myCoords = GetEntityCoords(myPed)
        local newCamPos = Config.CameraHeight[data.type]
        SetCamCoord(cam, cameraOffset.x, cameraOffset.y, cameraOffset.z + newCamPos.z_height)
        PointCamAtCoord(cam, myCoords.x, myCoords.y, myCoords.z + newCamPos.z_height)
        SetCamFov(cam, newCamPos.fov)
        SendNUIMessage({
            action = 'updateInputs',
            fov = math.floor(newCamPos.fov)
        })
    end
end)

RegisterNUICallback("change_distance", function(data)
    if cam and data.distance then
        local myPed = PlayerPedId()
        local camFov = GetCamFov(cam)
        SetCamFov(cam, tonumber(data.distance) + .0)
    end
end)

RegisterNUICallback("change_rotate", function(data)
    if data.rotate then
        local myPed = PlayerPedId()
        local myHeading = tonumber(math.floor(GetEntityHeading(myPed)) + .0)
        local newHeading = tonumber(math.floor(data.rotate) + .0)
        if myHeading ~= newHeading then
            SetEntityHeading(myPed, newHeading)
        end
    end
end)

RegisterNUICallback("hands_up", function(data)
    local myPed = PlayerPedId()
    if handsup then
        ClearPedTasksImmediately(myPed)
        RequestAnimDict(Config.ClothingPedAnimation[1])
        while not HasAnimDictLoaded(Config.ClothingPedAnimation[1]) do
            Wait(1)
        end
        TaskPlayAnim(myPed, Config.ClothingPedAnimation[1], Config.ClothingPedAnimation[2], 8.0, 0.0, -1, 1, 0, 0, 0, 0)
        handsup = false
    elseif not handsup then
        RequestAnimDict(Config.HandsUpAnimation[1])
        while not HasAnimDictLoaded(Config.HandsUpAnimation[1]) do
            Wait(1)
        end
        TaskPlayAnim(myPed, Config.HandsUpAnimation[1], Config.HandsUpAnimation[2], 8.0, 0.0, -1,
            Config.HandsUpAnimation[3], 0, 0, 0, 0)
        handsup = true
    end
end)

RegisterNetEvent('vms_clothestore:openMenu', function(storeId)
    local store = Config.Stores[storeId]
    if Config.ChangeClothes then
        SelectCategory(store, storeId)
    else
        OpenClothestore(store, storeId)
    end
end)

RegisterNetEvent('vms_clothestore:open')
AddEventHandler('vms_clothestore:open', function(data, cb)
    clothestorecallback = cb
    OpenClothestore(data, 0)
end)

Citizen.CreateThread(function()
    for k, v in pairs(Config.Stores) do
        if v and v.blip then
            local blip = AddBlipForCoord(v.coords)
            SetBlipSprite(blip, v.blip.sprite)
            -- SetBlipDisplay(blip, v.blip.display)
            SetBlipScale(blip, v.blip.scale)
            SetBlipColour(blip, v.blip.color)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(v.blip.name)
            EndTextCommandSetBlipName(blip)
        end
    end
end)


Citizen.CreateThread(function()
    for storeId, store in pairs(Config.Stores) do
        local modelHash = GetHashKey(store.ped)
        RequestModel(modelHash)
        while not HasModelLoaded(modelHash) do
            Wait(10)
        end

        local ped = CreatePed(4, modelHash, store.coords.x, store.coords.y, store.coords.z, store.coords.w, false, true)
        FreezeEntityPosition(ped, true)
        SetEntityAsMissionEntity(ped, true, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)

        exports.ox_target:addLocalEntity(ped, {
            {
                name = 'clothestore',
                storeId = storeId,
                onSelect = function(data)
                    TriggerEvent("vms_clothestore:openMenu", data.storeId)
                end,
                label = 'فروشگاه لباس',
                icon = 'fa-solid fa-shirt',
                distance = 3.0
            }
        })
    end
end)

exports('OpenManage', OpenManage)
exports('OpenWardrobe', OpenWardrobe)
