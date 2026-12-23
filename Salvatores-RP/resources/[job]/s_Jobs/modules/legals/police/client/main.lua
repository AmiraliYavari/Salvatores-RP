function openPoliceCitizenInteractionMenu()
    local elements = {
        {label = 'Cuff',		    value = 'handcuff'},
        {label = 'Uncuff',			value = 'uncuff'},
		{label = 'Drag',			value = 'drag'},
        {label = 'Put In Vehicle',	value = 'put_in_vehicle'},
        {label = 'Put Out vehicle',	value = 'out_the_vehicle'},
		{label = 'ID Card',			value = 'identity_card'},
        {label = 'Search',			value = 'body_search'},
	}
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'citizen_interaction', {
            title    = 'Citizen Interaction',
            align    = 'top-left',
            elements = elements
        }, function(data2, menu2)
            if IsPedInAnyVehicle(PlayerPedId(), false) then return menu2.close() end
            local action = data2.current.value
            menu2.close()
            if action == 'identity_card' then
                TriggerEvent("s_jobs:idcard")
            elseif action == 'body_search' then
                TriggerEvent("search")
            elseif action == 'handcuff' then
                exports['s_Jobs']:cuffplayer()
            elseif action == 'uncuff' then
                exports['s_Jobs']:uncuffplayer()
            elseif action == 'drag' then
                exports['s_Jobs']:dragplayer()
            elseif action == 'put_in_vehicle' then
                exports['s_Jobs']:putinvehicle()
            elseif action == 'out_the_vehicle' then
                exports['s_Jobs']:putoutvehicle()
            end
    end, function(data2, menu)
        menu.close()
    end)
end

function MenuEkhtar()
	local elements = {}
	local warnList

	if ESX.PlayerData.job.name == 'police' then
		warnList = {
			{ label = 'Ekhtar 1',         value = 'warn', msg = "Ekhtar 1/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Ekhtar 2',         value = 'warn', msg = "Ekhtar 2/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Ekhtar 3',         value = 'warn', msg = "Ekhtar 3/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Hokme Tir',        value = 'warn', msg = "Hokm Tir Be Dalil Adame Hamkari Sader Shod" },
			{ label = 'Police Dar Mahal', value = 'warn', msg = "L.S.P.D Dar Mahal" },
			{ label = 'Bezan Baghal 1',   value = 'warn', msg = "Ekhtar 1/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
			{ label = 'Bezan Baghal 2',   value = 'warn', msg = "Ekhtar 2/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
			{ label = 'Bezan Baghal 3',   value = 'warn', msg = "Ekhtar 3/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
		}
	elseif ESX.PlayerData.job.name == 'sheriff' then
		warnList = {
			{ label = 'Ekhtar 1',          value = 'warn', msg = "Ekhtar 1/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Ekhtar 2',          value = 'warn', msg = "Ekhtar 2/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Ekhtar 3',          value = 'warn', msg = "Ekhtar 3/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Hokme Tir',         value = 'warn', msg = "Hokm Tir Be Dalil Adame Hamkari Sader Shod" },
			{ label = 'Sheriff Dar Mahal', value = 'warn', msg = "B.C.S.D Dar Mahal" },
			{ label = 'Bezan Baghal 1',    value = 'warn', msg = "Ekhtar 1/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
			{ label = 'Bezan Baghal 2',    value = 'warn', msg = "Ekhtar 2/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
			{ label = 'Bezan Baghal 3',    value = 'warn', msg = "Ekhtar 3/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
		}
	elseif ESX.PlayerData.job.name == 'mt' then
		warnList = {
			{ label = 'Ekhtar 1',               value = 'warn', msg = "Ekhtar 1/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Ekhtar 2',               value = 'warn', msg = "Ekhtar 2/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Ekhtar 3',               value = 'warn', msg = "Ekhtar 3/3: Shoma Mohasere Shodid, Lotfan Taslim Shid Va Aslaheye Khod Ra Roye Zamin Begozarid" },
			{ label = 'Hokme Tir',              value = 'warn', msg = "Hokm Tir Be Dalil Adame Hamkari Sader Shod" },
			{ label = 'Metropolitan Dar Mahal', value = 'warn', msg = "Metropolitan Dar Mahal" },
			{ label = 'Bezan Baghal 1',         value = 'warn', msg = "Ekhtar 1/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
			{ label = 'Bezan Baghal 2',         value = 'warn', msg = "Ekhtar 2/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
			{ label = 'Bezan Baghal 3',         value = 'warn', msg = "Ekhtar 3/3: Lotfan Vasile Naghlie Khod Ra Motevaghef Konid Va Az Vasile Naghlie Piade Shavid" },
		}
	end

	for _, v in ipairs(warnList) do
		table.insert(elements, { label = v.label, value = v.value, msg = v.msg })
	end

	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'warn_interaction',
		{
			title    = 'List EkhtarHa',
			align    = 'left',
			elements = elements
		}, function(data2, menu2)
			local action = data2.current.value
			local msg = data2.current.msg
			if action == 'warn' then
				if msg then
					ExecuteCommand('mp ' .. msg)
				end
			end
		end, function(data, menu)
			menu.close()
		end)
end

function vehicleinfos()
	ESX.selectVehicleMenu(function(Vehicle)
		if DoesEntityExist(Vehicle) then
			local vehicleData = ESX.Game.GetVehicleProperties(Vehicle)
			ESX.TriggerServerCallback('s_jobs:getVehicleInfos', function(retrivedInfo)
				local elements = {}
				table.insert(elements, { label = 'Plate: ' .. retrivedInfo.plate, value = nil })
				if retrivedInfo.owner == nil then
					table.insert(elements, { label = 'Owner: Unknown', value = nil })
				else
					table.insert(elements, { label = 'Owner: ' .. retrivedInfo.owner, value = nil })
				end
				ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'vehicle_infos',
					{
						title    = 'Vehicle Info',
						align    = 'top-left',
						elements = elements
					}, nil, function(data, menu)
						menu.close()
					end)
			end, vehicleData.plate)
		else
			ESX.ShowNotification("~r~Mashin Nazdik Shoma Nist", 'error')
		end
	end, 5.0)
end

local VehicleInteraction = {
	{
		label = 'Vehicle Info',
		cb = vehicleinfos
	},
	{
		label = 'Impound Vehicle',
		cb = mechanicImpound
	},
	{
		label = 'Lockpick Vehicle',
		cb = hajack
	},
}

function openPoliceVehicleInteractionMenu()
	local elements = {}

	for k, v in pairs(VehicleInteraction) do
		table.insert(elements, { label = type(v.label) == 'string' and v.label or v.label(), k = k })
	end

	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'f6_veh', {

		title    = 'Menu Job',

		align    = 'top-left',

		elements = elements

	}, function(data, menu)
		menu.close()
		VehicleInteraction[data.current.k].cb()
	end, function(data, menu)
		menu.close()
	end)
end
