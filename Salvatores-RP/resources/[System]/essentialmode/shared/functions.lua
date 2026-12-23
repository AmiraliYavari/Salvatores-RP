local Charset = {}

for i = 48, 57 do table.insert(Charset, string.char(i)) end
for i = 65, 90 do table.insert(Charset, string.char(i)) end
for i = 97, 122 do table.insert(Charset, string.char(i)) end

ESX.GetRandomString = function(length)
	math.randomseed(GetGameTimer())
	if length > 0 then
		return ESX.GetRandomString(length - 1) .. Charset[math.random(1, #Charset)]
	else
		return ''
	end
end

ESX.GetConfig = function()
	return Config
end

ESX.splitString = function(inputstr, sep)
	if sep == nil then
		sep = "%s"
	end
	local t = {}; i = 1
	for str in string.gmatch(inputstr, "([^" .. sep .. "]+)") do
		t[i] = str
		i = i + 1
	end
	return t
end

ESX.FirstToUpper = function(str)
	return (str:gsub("^%l", string.upper))
end

ESX.GetWeaponList = function()
	return Config.Weapons
end

ESX.GetWeaponLabel = function(weaponName)
	if not weaponName then
		return "no name"
	end
	weaponName = string.upper(weaponName)
	local weapons = ESX.GetWeaponList()

	for i = 1, #weapons, 1 do
		if weapons[i].name == weaponName then
			return weapons[i].label
		end
	end
end

ESX.GetWeaponComponent = function(weaponName, weaponComponent)
	weaponName = string.upper(weaponName)
	local weapons = ESX.GetWeaponList()

	for i = 1, #weapons, 1 do
		if weapons[i].name == weaponName then
			for j = 1, #weapons[i].components, 1 do
				if weapons[i].components[j].name == weaponComponent then
					return weapons[i].components[j]
				end
			end
		end
	end
end

ESX.Chance = function(chance, max)
	if math.random(1, max or 100) <= chance then
		return true
	end
	return false
end

ESX.TableContainsValue = function(table, value)
	for k, v in pairs(table) do
		if v == value then
			return true
		end
	end

	return false
end

ESX.TableFind = function(tbl, value)
	for k, v in pairs(tbl) do
		if v == value then
			return k
		end
	end
	return false
end

ESX.dump = function(table, nb)
	if nb == nil then
		nb = 0
	end

	if type(table) == 'table' then
		local s = ''
		for i = 1, nb + 1, 1 do
			s = s .. "    "
		end

		s = '{\n'
		for k, v in pairs(table) do
			if type(k) ~= 'number' then k = '"' .. k .. '"' end
			for i = 1, nb, 1 do
				s = s .. "    "
			end
			s = s .. '[' .. k .. '] = ' .. ESX.dump(v, nb + 1) .. ',\n'
		end

		for i = 1, nb, 1 do
			s = s .. "    "
		end

		return s .. '}'
	else
		return tostring(table)
	end
end

ESX.Round = function(value, numDecimalPlaces)
	return ESX.Math.Round(value, numDecimalPlaces)
end

ESX.CopyTable = function(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in pairs(orig) do
            copy[orig_key] = orig_value
        end
    else -- number, string, boolean, etc
        copy = orig
    end
    return copy
end

ESX.TableLength = function(T)
	local count = 0
	for _ in pairs(T) do count = count + 1 end
	return count
end
ESX.tableLength = ESX.TableLength

ESX.GetDistance = function(vec1, vec2)
	if vec1 and vec2 then
		return #(vec1 - vec2)
	end
end

ESX.displayTime = function(time)
	local temprestante = (((time) / 60) / 60) / 24
	floord = math.floor(temprestante)
	floorh = math.floor((temprestante - floord) * 24)
	floorm = math.floor(((temprestante - floord) * 24 - floorh) * 60)
	text = string.format("%sD : %sH : %sM", floord, floorh, floorm)
	return text
end
