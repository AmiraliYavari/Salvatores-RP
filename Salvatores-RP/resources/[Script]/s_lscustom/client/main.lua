ESX = nil
local lsMenuIsShowed = false
local myCar = {}
local DefaultCar = nil
local oldCar
nearAnyGarage = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    ESX.PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    ESX.PlayerData.job = job
end)

function InstanMod(vehicle)
    oldCar = myCar
    myCar = ESX.Game.GetVehicleProperties(vehicle)
end

local globlalvehicle = 0
RegisterNetEvent('esx_lscustom:DontInstallMod')
AddEventHandler('esx_lscustom:DontInstallMod', function()
    myCar = oldCar
    ESX.Game.SetVehicleProperties(globlalvehicle, myCar)
    oldCar = nil
end)

RegisterNetEvent('esx_lscustom:cancelInstallMod')
AddEventHandler('esx_lscustom:cancelInstallMod', function(vehicle)
    ESX.Game.SetVehicleProperties(vehicle, myCar)
end)

local orginal = {}
function CustomColor()
	local multiplier = Config.Classes[GetVehicleClass(globlalvehicle)]
	price = math.floor(multiplier * 167)
	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'custom_colormc', {
			title    = 'LS CUSTOM',
			align    = 'top-left',
			elements = {
                { label = 'Primary color', value = 'primary' },
                { label = 'Secondary color', value = 'secondary' }
            }
		}, function(data, menu)
			local value = data.current.value
			local elements = {
                { label = 'Default', value = 'de' },
                { label = 'Select color ($' .. price .. ')', value = 'select' }
            }
			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'custom_colormc2', {
					title    = 'LS CUSTOM',
					align    = 'top-left',
					elements = elements
				}, function(data2, menu2)
					if data2.current.value == 'de' then
						if value == 'primary' then
							ClearVehicleCustomPrimaryColour(globlalvehicle)
						elseif value == 'secondary' then
							ClearVehicleCustomSecondaryColour(globlalvehicle)
						end
						pr = {}
						pr.color1 = 64
						pr.color2 = 0
						ESX.Game.SetVehicleProperties(globlalvehicle, pr)
						myCar = ESX.Game.GetVehicleProperties(globlalvehicle)
					elseif data2.current.value == 'select' then
						ESX.UI.Menu.CloseAll()
						local r1, g1, b1 = GetVehicleCustomPrimaryColour(globlalvehicle)
						local r2, g2, b2 = GetVehicleCustomSecondaryColour(globlalvehicle)
						orginal.r1 = r1
						orginal.g1 = g1
						orginal.b1 = b1
						orginal.r2 = r2
						orginal.g2 = g2
						orginal.b2 = b2
						Wait(300)
						local r3, g3, b3
						if value == 'primary' then
							r3, g3, b3 = r1, g1, b1
						elseif value == 'secondary' then
							r3, g3, b3 = r2, g2, b2
						end
						TriggerEvent('colorPicker:pick', r3, g3, b3, true, function(r, g, b)
							if value == 'primary' then
								SetVehicleCustomPrimaryColour(globlalvehicle, r, g, b)
							elseif value == 'secondary' then
								SetVehicleCustomSecondaryColour(globlalvehicle, r, g, b)
							end
						end, function()
							InstanMod(globlalvehicle)
							TriggerServerEvent('esx_lscustom:buyMod', price, VehToNet(globlalvehicle))
						end, function()
							if value == 'primary' then
								SetVehicleCustomPrimaryColour(globlalvehicle, r1, g1, b1)
							elseif value == 'secondary' then
								SetVehicleCustomSecondaryColour(globlalvehicle, r2, g2, b2)
							end
						end)
					end
				end, function(data2, menu2)
					menu2.close()
				end)
		end, function(data, menu)
			menu.close()
		end)
end

function OpenLSMenu(elems, menuName, menuTitle, parent, vehicle)
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), menuName,
        {
            title    = menuTitle,
            align    = 'left',
            elements = elems
        }, function(data, menu)
            if GetVehiclePedIsIn(PlayerPedId()) ~= globlalvehicle then return end
            local isRimMod, found = false, false
            if data.current.modType == "modFrontWheels" then
                isRimMod = true
            end
            if data.current.value == 'cc' then
                CustomColor()
            else
                for k, v in pairs(Config.Menus) do
                    if k == data.current.modType or isRimMod then
                        if data.current.label == _U('by_default') or string.match(data.current.label, _U('installed')) then
                            ESX.ShowNotification(_U('already_own', data.current.label))
                        else
                            local multiplier = Config.Classes[GetVehicleClass(vehicle)]
                            if isRimMod then
                                price = math.floor(data.current.price * multiplier)
                                InstanMod(vehicle)
                                TriggerServerEvent('esx_lscustom:buyMod', price, VehToNet(vehicle))
                            elseif v.modType == 11 or v.modType == 12 or v.modType == 13 or v.modType == 15 or v.modType == 16 then
                                price = math.floor(v.price[data.current.modNum + 1] * multiplier)
                                InstanMod(vehicle)
                                TriggerServerEvent('esx_lscustom:buyMod', price, VehToNet(vehicle))
                            else
                                price = math.floor(v.price * multiplier)
                                InstanMod(vehicle)
                                TriggerServerEvent('esx_lscustom:buyMod', price, VehToNet(vehicle))
                            end
                        end
                        menu.close()
                        found = true
                        break
                    end
                end
            end
            if not found then
                GetAction(data.current, vehicle)
            end
        end, function(data, menu) -- on cancel
            menu.close()
            lsMenuIsShowed = false
            TriggerEvent('esx_lscustom:cancelInstallMod', vehicle)
            SetVehicleDoorsShut(vehicle, false)
            if parent == nil then
                myCar = {}
            end
        end, function(data, menu) -- on change
            UpdateMods(data.current, vehicle)
        end, function()
            lsMenuIsShowed = false
            TriggerEvent('esx_lscustom:cancelInstallMod', vehicle)
            SetVehicleDoorsShut(vehicle, false)
        end)
end

function UpdateMods(data, vehicle)
    if data.modType then
        local props = {}

        if data.wheelType then
            props['wheels'] = data.wheelType
            ESX.Game.SetVehicleProperties(vehicle, props)
            props = {}
        elseif data.modType == 'neonColor' then
            if data.modNum[1] == 0 and data.modNum[2] == 0 and data.modNum[3] == 0 then
                props['neonEnabled'] = { false, false, false, false }
            else
                props['neonEnabled'] = { true, true, true, true }
            end
            ESX.Game.SetVehicleProperties(vehicle, props)
            props = {}
        elseif data.modType == 'tyreSmokeColor' then
            props['modSmokeEnabled'] = true
            ESX.Game.SetVehicleProperties(vehicle, props)
            props = {}
		elseif data.modType == 'dashboardColor' then
			SetVehicleDashboardColor(vehicle, data.modNum)
			return
		elseif data.modType == 'interiorColor' then
			SetVehicleInteriorColor(vehicle, data.modNum)
			return
		end

        props[data.modType] = data.modNum
        ESX.Game.SetVehicleProperties(vehicle, props)
    end
end

function GetAction(data, vehicle)
    local elements    = {}
    local menuName    = ''
    local menuTitle   = ''
    local parent      = nil

    local playerPed   = PlayerPedId()
    local currentMods = ESX.Game.GetVehicleProperties(vehicle)

    if data.value == 'modSpeakers' or
        data.value == 'modTrunk' or
        data.value == 'modHydrolic' or
        data.value == 'modEngineBlock' or
        data.value == 'modAirFilter' or
        data.value == 'modStruts' or
        data.value == 'modTank' then
        SetVehicleDoorOpen(vehicle, 4, false)
        SetVehicleDoorOpen(vehicle, 5, false)
    elseif data.value == 'modDoorSpeaker' then
        SetVehicleDoorOpen(vehicle, 0, false)
        SetVehicleDoorOpen(vehicle, 1, false)
        SetVehicleDoorOpen(vehicle, 2, false)
        SetVehicleDoorOpen(vehicle, 3, false)
    else
        SetVehicleDoorsShut(vehicle, false)
    end

    local multiplier = Config.Classes[GetVehicleClass(vehicle)]

    for k, v in pairs(Config.Menus) do
        if data.value == k then
            menuName  = k
            menuTitle = v.label
            parent    = v.parent

            if v.modType then
                if v.modType == 22 then
                    table.insert(elements, { label = " " .. _U('by_default'), modType = k, modNum = false })
                elseif v.modType == 'neonColor' or v.modType == 'tyreSmokeColor' then -- disable neon
                    table.insert(elements, { label = " " .. _U('by_default'), modType = k, modNum = { 0, 0, 0 } })
                elseif v.modType == 'color1' or v.modType == 'color2' or v.modType == 'pearlescentColor' or v.modType == 'wheelColor' or v.modType == 'dashboardColor' or v.modType == 'interiorColor' then
                    local num = myCar[v.modType]
                    table.insert(elements, { label = " " .. _U('by_default'), modType = k, modNum = num })
                else
                    table.insert(elements, { label = " " .. _U('by_default'), modType = k, modNum = -1 })
                end

                if v.modType == 14 then -- HORNS
                    for j = 0, 51, 1 do
                        local _label = ''
                        if j == currentMods.modHorns then
                            _label = GetHornName(j) ..
                                ' - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                        else
                            price = math.floor(v.price * multiplier)
                            _label = GetHornName(j) .. ' - <span style="color:green;">$' .. price .. ' </span>'
                        end
                        table.insert(elements, { label = _label, modType = k, modNum = j })
                    end
                elseif v.modType == 'plateIndex' then -- PLATES
                    for j = 0, 4, 1 do
                        local _label = ''
                        if j == currentMods.plateIndex then
                            _label = GetPlatesName(j) .. ' - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                        else
                            price = math.floor(v.price * multiplier)
                            _label = GetPlatesName(j) .. ' - <span style="color:green;">$' .. price .. ' </span>'
                        end
                        table.insert(elements, { label = _label, modType = k, modNum = j })
                    end
                elseif v.modType == 22 then -- NEON
                    local _label = ''
                    if currentMods.modXenon then
                        _label = _U('neon') .. ' - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                    else
                        price = math.floor(v.price * multiplier)
                        _label = _U('neon') .. ' - <span style="color:green;">$' .. price .. ' </span>'
                    end
                    table.insert(elements, { label = _label, modType = k, modNum = true })
                elseif v.modType == 'neonColor' or v.modType == 'tyreSmokeColor' then -- NEON & SMOKE COLOR
                    local neons = GetNeons()
                    price = math.floor(v.price * multiplier)
                    for i = 1, #neons, 1 do
                        table.insert(elements, {
                            label = '<span style="color:rgb(' ..
                                neons[i].r ..
                                ',' ..
                                neons[i].g ..
                                ',' ..
                                neons[i].b ..
                                ');">' .. neons[i].label .. ' - <span style="color:green;">$' .. price .. '</span>',
                            modType = k,
                            modNum = { neons[i].r, neons[i].g, neons[i].b }
                        })
                    end
                elseif v.modType == 'xenonColor' then -- Xenon Color
                    if IsToggleModOn(vehicle, 22) then
                        local xenons = GetXenons()
                        price = math.floor(v.price * multiplier)
                        for i = 1, #xenons, 1 do
                            table.insert(elements, {
                                label = xenons[i].label .. ' - <span style="color:green;">$' .. price .. '</span>',
                                modType = k,
                                modNum = xenons[i].color
                            })
                        end
                    else
                        table.insert(elements, {
                            label = 'Install Xenon First',
                            modType = k
                        })
                    end
                elseif v.modType == 'color1' or v.modType == 'color2' or v.modType == 'pearlescentColor' or v.modType == 'wheelColor' or v.modType == 'dashboardColor' or v.modType == 'interiorColor' then -- RESPRAYS
                    local colors = GetColors(data.color)
                    for j = 1, #colors, 1 do
                        local _label = ''
                        price = math.floor(v.price * multiplier)
                        _label = colors[j].label .. ' - <span style="color:green;">$' .. price .. ' </span>'
                        table.insert(elements, { label = _label, modType = k, modNum = colors[j].index })
                    end
                elseif v.modType == 'windowTint' then -- WINDOWS TINT
                    for j = 1, 5, 1 do
                        local _label = ''
                        if j == currentMods.modHorns then
                            _label = GetWindowName(j) ..
                                ' - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                        else
                            price = math.floor(v.price * multiplier)
                            _label = GetWindowName(j) .. ' - <span style="color:green;">$' .. price .. ' </span>'
                        end
                        table.insert(elements, { label = _label, modType = k, modNum = j })
                    end
                elseif v.modType == 23 then -- WHEELS RIM & TYPE
                    local props = {}

                    props['wheels'] = v.wheelType
                    ESX.Game.SetVehicleProperties(vehicle, props)

                    local modCount = GetNumVehicleMods(vehicle, v.modType)
                    for j = 0, modCount, 1 do
                        local modName = GetModTextLabel(vehicle, v.modType, j)
                        if modName then
                            local _label = ''
                            if j == currentMods.modFrontWheels then
                                _label = GetLabelText(modName) ..
                                    ' - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                            else
                                price = math.floor(v.price * multiplier)
                                _label = GetLabelText(modName) ..
                                    ' - <span style="color:green;">$' .. price .. ' </span>'
                            end
                            table.insert(elements,
                                {
                                    label = _label,
                                    modType = 'modFrontWheels',
                                    modNum = j,
                                    wheelType = v.wheelType,
                                    price = v.price
                                })
                        end
                    end
                elseif v.modType == 11 or v.modType == 12 or v.modType == 13 or v.modType == 15 or v.modType == 16 then
                    local modCount = GetNumVehicleMods(vehicle, v.modType) -- UPGRADES
                    for j = 0, modCount, 1 do
                        local _label = ''
                        if j == currentMods[k] then
                            _label = _U('level', j + 1) ..
                                ' - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                        else
                            price = math.floor(v.price[j + 1] * multiplier)
                            _label = _U('level', j + 1) .. ' - <span style="color:green;">$' .. price .. ' </span>'
                        end
                        table.insert(elements, { label = _label, modType = k, modNum = j })
                        if j == modCount - 1 then
                            break
                        end
                    end
                elseif v.modType == 17 then -- TURBO
                    local _label = ''
                    if currentMods[k] then
                        _label = 'Turbo - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                    else
                        _label = 'Turbo - <span style="color:green;">$' ..
                        math.floor(v.price[1] * multiplier) .. ' </span>'
                    end
                    table.insert(elements, { label = _label, modType = k, modNum = true })
                else
                    local modCount = GetNumVehicleMods(vehicle, v.modType) -- BODYPARTS
                    for j = 0, modCount, 1 do
                        local modName = GetModTextLabel(vehicle, v.modType, j)
                        if modName then
                            local _label = ''
                            if j == currentMods[k] then
                                _label = GetLabelText(modName) ..
                                    ' - <span style="color:cornflowerblue;">' .. _U('installed') .. '</span>'
                            else
                                price = math.floor(v.price * multiplier)
                                _label = GetLabelText(modName) ..
                                    ' - <span style="color:green;">$' .. price .. ' </span>'
                            end
                            table.insert(elements, { label = _label, modType = k, modNum = j })
                        end
                    end
                end
            else
                if data.value == 'primaryRespray' or data.value == 'secondaryRespray' or data.value == 'pearlescentRespray' or data.value == 'modFrontWheelsColor' then
                    for i = 1, #Config.Colors, 1 do
                        if data.value == 'primaryRespray' then
                            table.insert(elements,
                                { label = Config.Colors[i].label, value = 'color1', color = Config.Colors[i].value })
                        elseif data.value == 'secondaryRespray' then
                            table.insert(elements,
                                { label = Config.Colors[i].label, value = 'color2', color = Config.Colors[i].value })
                        elseif data.value == 'pearlescentRespray' then
                            table.insert(elements,
                                {
                                    label = Config.Colors[i].label,
                                    value = 'pearlescentColor',
                                    color = Config.Colors[i].value
                                })
                        elseif data.value == 'modFrontWheelsColor' then
                            table.insert(elements, {
                                label = Config.Colors[i].label,
                                value = 'wheelColor',
                                color = Config.Colors[i].value
                            })
						elseif data.value == 'dashboardColor' then
							table.insert(elements, { label = Config.Colors[i].label, value = 'dashColor', color = Config.Colors[i].value })
						elseif data.value == 'interiorColor' then
							table.insert(elements, { label = Config.Colors[i].label, value = 'intColor', color = Config.Colors[i].value })
						end
                    end
                else
                    for l, w in pairs(v) do
                        if l ~= 'label' and l ~= 'parent' then
                            table.insert(elements, { label = w, value = l })
                        end
                    end
                end
            end
            break
        end
    end

    table.sort(elements, function(a, b)
        return a.label < b.label
    end)

    OpenLSMenu(elements, menuName, menuTitle, parent, vehicle)
end

-- Prevent Free Tunning Bug
function threadcontrol()
    Citizen.CreateThread(function()
        while lsMenuIsShowed do
            Citizen.Wait(10)
            DisableControlAction(2, 288, true)
            DisableControlAction(2, 289, true)
            DisableControlAction(2, 170, true)
            DisableControlAction(2, 167, true)
            DisableControlAction(2, 168, true)
            DisableControlAction(2, 23, true)
        end
    end)
end

RegisterCommand('custom', function()
    local playerPed = GetPlayerPed(-1)
    local coords    = GetEntityCoords(playerPed)
    if ESX.PlayerData.job ~= nil and ESX.PlayerData.job.name == 'mechanic' and ESX.PlayerData.job.grade >= 6 then
        if NearAnyGarage(coords) then
            globlalvehicle = ESX.Game.GetVehicleInDirection(4)
            if globlalvehicle == 0 then
                globlalvehicle = GetVehiclePedIsIn(playerPed, false)
            end
            if globlalvehicle == 0 then
                ESX.ShowNotification('Shoma Be Hich Mashini Eshare Nemikonid')
                return
            end
            myCar = ESX.Game.GetVehicleProperties(globlalvehicle)

            ESX.TriggerServerCallback('esx_lscustom:IsRequstedVehicle', function(bool)
                if bool then
                    NetworkRequestControlOfEntity(globlalvehicle)
                    while not NetworkHasControlOfEntity(globlalvehicle) do
                        Wait(100)
                    end

                    ESX.UI.Menu.CloseAll()
                    GetAction({ value = 'main' }, globlalvehicle)
                    lsMenuIsShowed = true
                    threadcontrol()
                else
                    ESX.ShowNotification('Hick Kas Baraye Upgrade In Mashin Darkhast Sabt Nakarde Ast')
                end
            end, VehToNet(globlalvehicle))
        else
            ESX.ShowNotification('Shoma Faqat Dar Parking Mechanici Mitonid Custom Konid')
        end
    end
end, false)

function checkpay()
    Citizen.CreateThread(function()
        while ESX.UI.Menu.IsOpen('question', GetCurrentResourceName(), 'Aks_For_Pay') do
            Wait(10)
            if GetVehiclePedIsIn(PlayerPedId()) == 0 then
                ESX.UI.Menu.CloseAll()
            end
        end
    end)
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(500)
        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)
        local vehicle = GetVehiclePedIsIn(playerPed)

        if DoesEntityExist(vehicle) then
            nearAnyGarage = NearAnyGarage(coords, GetVehicleClass(vehicle))
        else
            nearAnyGarage = false
        end
    end
end)

AddEventHandler("onKeyDown", function(key)
    if not nearAnyGarage then
        return
    end
    if key == "y" and not ESX.isDead() then
        requestMechanicAction()
    end
end)

local AlreadyCalledMechanic = false
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(10)
        if nearAnyGarage then
            SetTextComponentFormat("STRING")
            if AlreadyCalledMechanic then
                AddTextComponentString("~INPUT_MP_TEXT_CHAT_TEAM~ Payane Kare Mashin")
            else
                AddTextComponentString("~INPUT_MP_TEXT_CHAT_TEAM~ Darkhaste Mechanic")
            end
            DisplayHelpTextFromStringLabel(0, 0, 1, -1)
        else
            Citizen.Wait(1000)
        end
    end
end)

function requestMechanicAction()
    local playerPed = PlayerPedId()
    local vehicle   = GetVehiclePedIsIn(playerPed, false)
    DefaultCar      = ESX.Game.GetVehicleProperties(vehicle)
    if GetPedInVehicleSeat(vehicle, -1) == playerPed then
        if exports['s_utils']:canAccessToVehicle(vehicle) then
            ESX.TriggerServerCallback('esx_lscustom:checkStatus', function(ordered)
                if not ordered then
                    AlreadyCalledMechanic = true
                    FreezeEntityPosition(vehicle, true)
                    TriggerServerEvent('esx_lscustom:VehiclesInWatingList', VehToNet(vehicle), true, DefaultCar)
                    ESX.TriggerServerCallback('esx_lscustom:getDefaultCar', function(prop)
                        local oldprop = ESX.Game.GetVehicleProperties(vehicle)
                        local newprop = {}
                        for k, v in pairs(prop or {}) do
                            if string.lower(type(v)) ~= 'table' then
                                if v ~= oldprop[k] then
                                    newprop[k] = v
                                end
                            end
                        end
                        ESX.Game.SetVehicleProperties(vehicle, newprop or {})
                    end, VehToNet(vehicle))
                elseif ordered then
                    ESX.TriggerServerCallback('esx_lscustom:PriceOfBill', function(price)
                        if price > 0 then
                            checkpay()
                            ESX.UI.Menu.CloseAll()
                            ESX.UI.Menu.Open('question', GetCurrentResourceName(), 'Aks_For_Pay',
                                {
                                    title    = 'Pardakht Hazine',
                                    align    = 'center',
                                    question = 'Hazine Mashin Shoma $' ..
                                    ESX.Math.GroupDigits(price) ..
                                    ' Shode Ast, Az Kodam Ravesh Mikhahid In Pool Ra Pardakht Konid?',
                                    elements = {
                                        { label = 'Naghd',   value = 'cash' },
                                        { label = 'Cart',    value = 'bank' },
                                        { label = 'Enseraf', value = 'cancel' }
                                    }
                                }, function(data, menu)
                                    if data.current.value == 'cash' then
                                        ESX.TriggerServerCallback('esx_lscustom:PayVehicleOrders', function(success)
                                            if success then
                                                paySuccess(vehicle)
                                                orginal = {}
                                                ESX.ShowNotification('Mablaghe Pardakhti: $' .. price)
                                                AlreadyCalledMechanic = false
                                            else
                                                ESX.ShowNotification('Shoma Be Andaze Kafi Poul Naghd Nadarid')
                                            end
                                        end, VehToNet(vehicle), false)
                                    elseif data.current.value == 'bank' then
                                        ESX.TriggerServerCallback('esx_lscustom:PayVehicleOrders', function(success)
                                            if success then
                                                paySuccess(vehicle)
                                                orginal = {}
                                                ESX.ShowNotification('Mablaghe Pardakhti: $' .. price)
                                                AlreadyCalledMechanic = false
                                            else
                                                ESX.ShowNotification('Mojodie Hesabe Shoma Kafi Nemibashad')
                                            end
                                        end, VehToNet(vehicle), true)
                                    elseif data.current.value == 'cancel' then
                                        local vhh = GetVehiclePedIsIn(PlayerPedId(), false)
                                        NetworkRequestControlOfEntity(vhh)
                                        while not NetworkHasControlOfEntity(vhh) do
                                            Wait(100)
                                        end
                                        ESX.TriggerServerCallback('esx_lscustom:getDefaultCar', function(prop)
                                            TriggerServerEvent('esx_lscustom:VehiclesInWatingList', VehToNet(vhh), false,
                                                DefaultCar)
                                            ESX.Game.SetVehicleProperties(vehicle, prop or {})
                                            FreezeEntityPosition(vehicle, false)
                                            DefaultCar = nil
                                            menu.close()
                                            AlreadyCalledMechanic = false
                                            if GetIsVehiclePrimaryColourCustom(vehicle) then
												SetVehicleCustomPrimaryColour(vehicle, orginal.r1, orginal.g1, orginal.b1)
											end
											if GetIsVehicleSecondaryColourCustom(vehicle) then
												SetVehicleCustomSecondaryColour(vehicle, orginal.r2, orginal.g2, orginal.b2)
											end
                                        end, VehToNet(vhh))
                                    end
                                end)
                        else
                            AlreadyCalledMechanic = false
                            FreezeEntityPosition(vehicle, false)
                            TriggerServerEvent('esx_lscustom:VehiclesInWatingList', VehToNet(vehicle), false, DefaultCar)
                            DefaultCar = nil
                        end
                    end, VehToNet(vehicle))
                end
            end, VehToNet(vehicle))
        else
            ESX.ShowNotification("Shoma Saheb In Mashin Nistid")
            DefaultCar = nil
        end
    else
        ESX.ShowNotification("Shoma Ranande Mashin Nistid")
    end
end

function paySuccess(vehicle)
    ESX.UI.Menu.CloseAll()
    AlreadyCalledMechanic = false
    local newcar = ESX.Game.GetVehicleProperties(vehicle)
    ESX.TriggerServerEvent('esx_lscustom:refreshOwnedVehicle', newcar)
    Wait(1000)
    ESX.TriggerServerEvent('esx_lscustom:refreshOwnedVehicle', newcar)
    Wait(1000)
    ESX.TriggerServerEvent('esx_lscustom:refreshOwnedVehicle', newcar)
    -- ESX.Game.SetVehicleProperties(vehicle, newcar)
    FreezeEntityPosition(vehicle, false)
    TriggerServerEvent('esx_lscustom:VehiclesInWatingList', VehToNet(vehicle), false, newcar)
    DefaultCar = nil
    Wait(1000)
    ESX.UI.Menu.CloseAll()
end

function NearAnyGarage(coords)
	for k, v in pairs(Config.Zones) do
		if ESX.GetDistance(coords, v[1].xyz) < v[1].w then
			return true
		end
	end
end