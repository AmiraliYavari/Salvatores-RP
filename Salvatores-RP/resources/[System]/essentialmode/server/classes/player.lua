function CreatePlayer(source, identifier, license, discord, permium, firstname, lastname, money, bank, permission_level, group, coords, inventory, loadout, gender, gang, fgrade, job, jgrade, status, divisions, stress, fightban, level)

	local self            = {}
	self.source           = source
	self.identifier       = identifier
	self.license          = license
	self.discord          = discord
	self.permission_level = permission_level
	self.money            = money
	self.bank             = bank
	self.group            = group
	self.coords           = nil
	if coords then
		self.coords = json.decode(coords)
	else
		self.coords = json.decode(settings.defaultSettings.defaultSpawn)
	end
	self.inventory = inventory
	self.job       = {}
	self.gang      = {}
	self.IsDead    = false
	self.Injure    = false
	self.gender    = tonumber(gender) or 0
	self.permium   = tonumber(permium) or 0
	self.stress    = tonumber(stress) or 0
	self.fightban  = tonumber(fightban) or 0
	self.level     = tonumber(level) or 0

	if status then
		self.status = json.decode(status)
	else
		self.status = {}
	end

	if loadout then
		self.loadout = json.decode(loadout)
	else
		self.loadout = {}
	end

	if self.permission_level > 0 then
		self.aduty = false
	end

	jgrade = tonumber(jgrade)
	local vJGrade
	if jgrade < 0 then
		vJGrade = jgrade
		jgrade = jgrade * -1
	end
	if ESX.DoesJobExist(job, jgrade) then
		local jobObject, gradeObject = ESX.Jobs[job], ESX.Jobs[job].grades[jgrade]

		self.job.id                  = jobObject.id
		self.job.name                = jobObject.name
		self.job.label               = jobObject.label

		self.job.grade               = vJGrade or jgrade
		self.job.grade_name          = gradeObject.name
		self.job.grade_label         = gradeObject.label
		self.job.grade_salary        = gradeObject.salary

		self.job.skin_male           = {}
		self.job.skin_female         = {}

		self.job.divisions           = jobObject.divisions or {}

		if gradeObject.skin_male ~= nil then
			self.job.skin_male = json.decode(gradeObject.skin_male)
		end

		if gradeObject.skin_female ~= nil then
			self.job.skin_female = json.decode(gradeObject.skin_female)
		end

		if divisions == '[]' then
			self.divisions = {}
		else
			self.divisions = {}
			local realdivisions = json.decode(divisions)
			local JobName = self.job.name:gsub("^off", "")
			for _, v in ipairs(realdivisions) do
				if ESX.DoesDivisionExist(JobName, v) then
					table.insert(self.divisions, v)
				end
			end
		end
	else
		local job, jgrade            = 'nojob', '0'
		local jobObject, gradeObject = ESX.Jobs[job], ESX.Jobs[job].grades[tonumber(jgrade)]

		self.job                     = {}

		self.job.id                  = jobObject.id
		self.job.name                = jobObject.name
		self.job.label               = jobObject.label

		self.job.grade               = tonumber(jgrade)
		self.job.grade_name          = gradeObject.name
		self.job.grade_label         = gradeObject.label
		self.job.grade_salary        = gradeObject.salary

		self.job.skin_male           = {}
		self.job.skin_female         = {}

		self.divisions               = {}
	end

	if ESX.DoesGangExist(gang, fgrade) then
		local gangObject, gradeObject = ESX.Gangs[gang], ESX.Gangs[gang].grades[tonumber(fgrade)]

		self.gang.id                  = gangObject.id
		self.gang.name                = gangObject.name
		self.gang.label               = gangObject.label
		self.gang.rank                = gangObject.rank
		self.gang.xp                  = gangObject.xp
		self.gang.level               = gangObject.level

		self.gang.grade               = tonumber(fgrade)
		self.gang.grade_name          = gradeObject.name
		self.gang.grade_label         = gradeObject.label
		self.gang.grade_salary        = gradeObject.salary
	else
		local gang, fgrade            = 'nogang', '0'
		local gangObject, gradeObject = ESX.Gangs[gang], ESX.Gangs[gang].grades[tonumber(fgrade)]

		self.gang                     = {}

		self.gang.id                  = gangObject.id
		self.gang.name                = gangObject.name
		self.gang.label               = gangObject.label
		self.gang.rank                = gangObject.rank
		self.gang.xp                  = gangObject.xp
		self.gang.level               = gangObject.level

		self.gang.grade               = tonumber(fgrade)
		self.gang.grade_name          = gradeObject.name
		self.gang.grade_label         = gradeObject.label
		self.gang.grade_salary        = gradeObject.salary
	end

	self.firstName   = firstname or GetPlayerName(self.source)
	self.lastName    = lastname or ''
	self.fullname    = self.firstName .. ' ' .. self.lastName

	self.setGroup    = function(gp)
		self.group = gp
		MySQL.query.await('UPDATE users SET `group` = @group WHERE identifier = @identifier', {
			['group']      = gp,
			['identifier'] = self.identifier
		})
	end

	self.setCoords   = function(x, y, z)
		self.coords = { x = x, y = y, z = z }
	end

	self.kick        = function(r)
		DropPlayer(self.source, r)
	end

	self.addMoney    = function(m)
		if type(m) == "number" and m > 0 then
			local newMoney = self.money + m
			self.money = newMoney
		end
		TriggerClientEvent('esx_inventoryhud:itemNotification', self.source, 'add', 'cash', 'Cash', m)
		TriggerClientEvent('moneyUpdate', self.source, self.money)
		TriggerEvent('codem-inventory:CheckPlayerMoney', self.source, m, 'add')
	end

	self.removeMoney = function(m)
		if type(m) ~= "number" or m <= 0 then return end

		self.money = math.max(self.money - m, 0)
		TriggerClientEvent('esx_inventoryhud:itemNotification', self.source, 'remove', 'cash', 'Cash', m)
		TriggerClientEvent('moneyUpdate', self.source, self.money)

		TriggerEvent('codem-inventory:CheckPlayerMoney', self.source, m, 'remove')
	end

	self.setMoney    = function(m)
		if type(m) == "number" then
			self.money = m
		end
		TriggerClientEvent('moneyUpdate', self.source, self.money)
		TriggerEvent('codem-inventory:CheckPlayerMoney', self.source, self.money, 'set')
	end

	---

	self.addBank     = function(m)
		if type(m) == "number" and m > 0 then
			local newBank = self.bank + m
			self.bank = newBank
			TriggerClientEvent("bankUpdate", self.source, self.bank)
		end
	end

	self.setBank     = function(m)
		if type(m) == "number" then
			self.bank = m
			TriggerClientEvent("bankUpdate", self.source, self.bank)
		end
	end

	self.removeBank  = function(m)
		if type(m) == "number" and m > 0 then
			local newBank = self.bank - m
			self.bank = newBank
			TriggerClientEvent("bankUpdate", self.source, self.bank)
		end
	end

	self.set         = function(k, v)
		if k == 'permission_level' then
			TriggerClientEvent('esx:UpdatePermission', self.source, v)
		end
		self[k] = v
	end

	self.get         = function(k)
		return self[k]
	end

	self.setGlobal   = function(g, default)
		self[g] = default or ""

		self["get" .. g:gsub("^%l", string.upper)] = function()
			return self[g]
		end

		self["set" .. g:gsub("^%l", string.upper)] = function(e)
			self[g] = e
		end

		ESX.Players[self.source] = self
	end


	self.GetInventoryServer = function()
		local rawInventory = exports['s_inventory']:GetInventory(self.identifier, self.source)
		if rawInventory then
			return rawInventory
		end
	end

	self.getInventoryItem = function(name)
		local rawInventory = exports['s_inventory']:GetInventory(self.identifier, self.source)
		if rawInventory then
			local totalCount = 0
			local itemData = nil
			local firstSlot = nil

			for slot, data in pairs(rawInventory) do
				if data.name == name then
					totalCount = totalCount + (data.count or data.amount or 0)
					if not itemData then
						itemData = data
						firstSlot = tonumber(slot)
					end
				end
			end

			if itemData then
				return {
					name        = itemData.name,
					count       = totalCount,
					label       = itemData.label,
					weight      = itemData.weight,
					description = itemData.description,
					shouldClose = itemData.shouldClose,
					type        = itemData.type,
					unique      = itemData.unique,
					useable     = itemData.useable,
					info        = itemData.info or {},
					slot        = firstSlot,
					image       = itemData.image,
					ammotype    = itemData.ammotype
				}, firstSlot
			end
		end


		local item = ESX.Items[name]
		if not item then return nil, nil end

		return {
			name        = name,
			count       = 0,
			label       = item.label,
			weight      = item.weight,
			description = item.description,
			shouldClose = item.shouldClose,
			type        = item.type,
			unique      = item.unique,
			useable     = item.useable,
			info        = {},
			slot        = nil,
			image       = item.image,
			ammotype    = item.ammotype
		}
	end



	self.addInventoryItem = function(name, count, slot, info)
		local itemadded = exports['s_inventory']:AddItem(self.source, name, count, slot, info)
		if not itemadded then return false end
		local item, i = self.getInventoryItem(name)
		if not item then return false end
		return itemadded
	end

	self.removeInventoryItem = function(name, count, slot)
		local itemremove = exports['s_inventory']:RemoveItem(self.source, name, count, slot)
		if not itemremove then return end
		local item, i = self.getInventoryItem(name)
		if not item then return end
	end

	self.setInventoryItem = function(name, count)
		local item, i = self.getInventoryItem(name)
		if not item then return end
		local oldCount = item.count
		if count < oldCount then
			self.removeInventoryItem(name, oldCount - count)
		elseif count > oldCount then
			self.addInventoryItem(name, count - oldCount)
		end
	end

	self.setStress = function(new)
		self.stress = new
	end

	self.setJob = function(job, grade)
		local lastJob = json.decode(json.encode(self.job))
		grade = tonumber(grade)
		local vGrade
		if grade < 0 then
			vGrade = grade
			grade = grade * -1
		end
		if ESX.DoesJobExist(job, grade) then
			local jobObject, gradeObject = ESX.Jobs[job], ESX.Jobs[job].grades[grade]
			self.job.id                  = jobObject.id
			self.job.name                = jobObject.name
			self.job.label               = jobObject.label

			self.job.grade               = vGrade or grade
			self.job.grade_name          = gradeObject.name
			self.job.grade_label         = gradeObject.label
			self.job.grade_salary        = gradeObject.salary

			self.job.skin_male           = {}
			self.job.skin_female         = {}

			if jobObject.divisions ~= nil then
				self.job.divisions = jobObject.divisions
			else
				self.job.divisions = {}
			end

			if jobObject.name ~= lastJob.name then
				if not string.find(jobObject.name, "off") and not string.find(lastJob.name, "off") then
					self.divisions = {}
				end
			end

			if gradeObject.skin_male ~= nil then
				self.job.skin_male = json.decode(gradeObject.skin_male)
			end

			if gradeObject.skin_female ~= nil then
				self.job.skin_female = json.decode(gradeObject.skin_female)
			end
			TriggerEvent('esx:setJob', self.source, self.job, lastJob)
			TriggerClientEvent('esx:setJob', self.source, self.job, lastJob)
			MySQL.query.await(
				'UPDATE users SET `job` = @job, `job_grade` = @job_grade, `divisions` = @divisions WHERE `identifier` = @identifier',
				{
					['job']        = job,
					['job_grade']  = vGrade or grade,
					['divisions']  = json.encode(self.divisions),
					['identifier'] = self.identifier
				})
		end
	end

	self.setGang = function(gang, grade)
		-- local lastGang = json.decode(json.encode(self.gang))
		grade = tostring(grade)
		if ESX.DoesGangExist(gang, grade) then
			local gangObject, gradeObject = ESX.Gangs[gang], ESX.Gangs[gang].grades[tonumber(grade)]
			self.gang.id                  = gangObject.id
			self.gang.name                = gangObject.name
			self.gang.label               = gangObject.label
			self.gang.xp                  = gangObject.xp
			self.gang.level               = gangObject.level

			self.gang.grade               = tonumber(grade)
			self.gang.grade_name          = gradeObject.name
			self.gang.grade_label         = gradeObject.label
			self.gang.grade_salary        = gradeObject.salary

			TriggerEvent('esx:setGang', self.source, self.gang, lastGang)
			TriggerClientEvent('esx:setGang', self.source, self.gang, lastGang)
			MySQL.query.await(
				'UPDATE users SET `gang` = @gang, `gang_grade` = @gang_grade WHERE `identifier` = @identifier', {
					['gang']       = gang,
					['gang_grade'] = grade,
					['identifier'] = self.identifier
				})
		end
	end

	self.addDivision = function(division)
		local divisions = self.divisions
		if ESX.DoesDivisionExist(self.job.name, division) then
			table.insert(divisions, division)
		end
		self.divisions = divisions
		self.setJob(self.job.name, self.job.grade)
	end

	self.removeDivision = function(division)
		local divisions = self.divisions
		for k, v in ipairs(divisions) do
			if v == division then
				table.remove(divisions, k)
			end
		end
		self.divisions = divisions
		self.setJob(self.job.name, self.job.grade)
	end

	self.addWeapon = function(weaponName, ammo)
		local weaponLabel = ESX.GetWeaponLabel(weaponName)

		if not self.hasWeapon(weaponName) then
			table.insert(self.loadout, {
				name = weaponName,
				ammo = ammo,
				label = weaponLabel,
				components = {}
			})
		end

		TriggerClientEvent('esx_inventoryhud:itemNotification', self.source, 'add', weaponName, weaponLabel, ammo)
		TriggerClientEvent('esx:addInventoryItem', self.source, { label = weaponLabel }, 1)
	end

	self.addWeaponComponent = function(weaponName, weaponComponent)
		local loadoutNum, weapon = self.getWeapon(weaponName)

		if self.hasWeaponComponent(weaponName, weaponComponent) then
			return
		end

		table.insert(self.loadout[loadoutNum].components, weaponComponent)
	end

	self.removeWeapon = function(weaponName, ammo)
		local weaponLabel

		for i = 1, #self.loadout, 1 do
			if self.loadout[i].name == weaponName then
				weaponLabel = self.loadout[i].label

				for j = 1, #self.loadout[i].components, 1 do
				end

				table.remove(self.loadout, i)
				break
			end
		end

		if weaponLabel then
			TriggerClientEvent('esx_inventoryhud:itemNotification', self.source, 'remove', weaponName, weaponLabel, 1)
		end
	end

	self.removeWeaponComponent = function(weaponName, weaponComponent)
		local loadoutNum, weapon = self.getWeapon(weaponName)

		if not weapon then
			return
		end

		for i = 1, #self.loadout[loadoutNum].components, 1 do
			if self.loadout[loadoutNum].components.name == weaponComponent then
				table.remove(self.loadout[loadoutNum].components, i)
				break
			end
		end
	end

	self.hasWeaponComponent = function(weaponName, weaponComponent)
		local loadoutNum, weapon = self.getWeapon(weaponName)

		if not weapon then
			return false
		end

		for i = 1, #weapon.components, 1 do
			if weapon.components[i] == weaponComponent then
				return true
			end
		end

		return false
	end

	self.hasWeapon = function(weaponName)
		for i = 1, #self.loadout, 1 do
			if self.loadout[i].name == weaponName then
				return self.loadout[i].ammo
			end
		end

		return false
	end

	self.getWeapon = function(weaponName)
		for i = 1, #self.loadout, 1 do
			if self.loadout[i].name == weaponName then
				return i, self.loadout[i]
			end
		end

		return nil
	end

	return self
end
