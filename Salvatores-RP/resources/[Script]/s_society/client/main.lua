ESX, admin, isBoss2 = nil, false, nil

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(0)
	end

	while ESX.GetPlayerData().job == nil do
		Citizen.Wait(10)
	end

	ESX.PlayerData = ESX.GetPlayerData()
end)


RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

AddEventHandler('esx_society:openBossMenu', function(society, close, options)
	OpenBossMenu(society, close, options)
end)

-- =========================================================
-- ==================== BOSS ACTION MENU =================
-- =========================================================

function OpenBossMenu(society, close, options)
	local isBoss   = nil
	isBoss2        = nil
	local options  = options or {}
	local elements = {}

	if ESX.PlayerData.job.name:find('off') then
		ESX.ShowNotification('Shoma Nmitavanid DarHalat Off-Duty Be Menu Boss Dastresi Dashte Bashid')
		return
	end

	ESX.TriggerServerCallback('esx_society:isBoss', function(result, bos)
		isBoss = result
		isBoss2 = bos
		print(result, bos)
	end, society)

	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
		if aperm >= 17 then
			admin = true
		else
			admin = false
		end
	end)

	while isBoss == nil do
		Citizen.Wait(100)
	end

	local defaultOptions = {
		withdraw  = true,
		deposit   = true,
		employees = true,
		jobmanage = true,
	}

	for k, v in pairs(defaultOptions) do
		if options[k] == nil then
			options[k] = v
		end
	end

	local wait = promise.new()
	ESX.TriggerServerCallback('esx_society:getSocietyMoney', function(money)
		table.insert(elements, { label = 'Society Money: <span style="color:green;">$' .. money .. '</span>', value = nil })
		wait:resolve()
	end, ESX.PlayerData.job.name)
	Citizen.Await(wait)

	if options.deposit then
		table.insert(elements, { label = 'Gozashtan Money', value = 'deposit_money' })
	end

	if options.withdraw then
		if admin or isBoss2 then
			table.insert(elements, { label = 'Bardash Money', value = 'withdraw_society_money' })
		end
	end

	if isBoss or isBoss2 then
		if options.employees then
			table.insert(elements, { label = 'Manage Member', value = 'manage_employees' })
		end

		if options.jobmanage then
			table.insert(elements, { label = 'Manage Job', value = 'manage_job' })
		end
	end
	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'boss_actions_' .. society, {
		title    = 'Boss Menu',
		align    = 'left',
		elements = elements
	}, function(data, menu)
		if data.current.value == 'withdraw_society_money' then
			ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'withdraw_society_money_amount_' .. society, {
				title = 'Meghdar Bardasht Ra Vared Konid'
			}, function(data, menu)
				local amount = tonumber(data.value)
				if amount == nil then
					ESX.ShowNotification('Meghdar Namotabar Ast')
				else
					menu.close()
					TriggerServerEvent('esx_society:withdrawMoney', society, amount)
					OpenBossMenu(society, close, options)
				end
			end, function(data, menu)
				menu.close()
			end)
		elseif data.current.value == 'deposit_money' then
			ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'deposit_money_amount_' .. society, {
				title = 'Cheghader Mikhahid Bezarid'
			}, function(data, menu)
				local amount = tonumber(data.value)
				if amount == nil then
					ESX.ShowNotification('Meghdar Namotabar Ast')
				else
					menu.close()
					TriggerServerEvent('esx_society:depositMoney', society, amount)
					OpenBossMenu(society, close, options)
				end
			end, function(data, menu)
				menu.close()
			end)
		elseif data.current.value == 'manage_employees' then
			OpenManageEmployeesMenu(society)
		elseif data.current.value == 'manage_job' then
			OpenManageJobMenu(society)
		end
	end, function(data, menu)
		if close then
			close(data, menu)
		end
	end)
end

function OpenManageJobMenu(society)
	ESX.TriggerServerCallback('esx_society:checkAccess', function(permj)
		local elements = {}

		if permj['clothingManagement'] then
			table.insert(elements, { label = 'Clothes Management', value = 'clothing_management' })
			if ESX.militaryJobs2[ESX.PlayerData.job.name] then
				table.insert(elements, { label = 'Clothes Nezami Management', value = 'clothing_nezami_management' })
			end
		end

		if permj['inventoryManagement'] then
			table.insert(elements, { label = 'inventory Management', value = 'manage_inventory' })
		end

		if permj['vehiclesManagement'] then
			table.insert(elements, { label = 'Car Management', value = 'manage_vehicles' })
		end

		if permj['heliManagement'] then
			table.insert(elements, { label = 'Heli Management', value = 'manage_heli' })
		end

		if not ESX.BasicJobs[ESX.PlayerData.job.name] then
			if permj['divisionManagement'] then
				table.insert(elements, { label = 'Division Management', value = 'manage_divisions' })
			end
		end
		if isBoss2 then
			table.insert(elements, { label = 'Job Management', value = 'job_management' })
		end

		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_job_' .. society, {
			title    = 'Manage Job',
			align    = 'left',
			elements = elements
		}, function(data, menu)
			local val = data.current.value
			if val == 'clothing_management' then
				OpenSelectGrade(society, 'ManageClothe')
			elseif val == 'clothing_nezami_management' then
				OpenSelectGrade(society, 'ManageClotheNezami')
			elseif val == 'manage_divisions' then
				if DoesHaveDivision(society) then
					OpenDivision(society)
				else
					ESX.ShowNotification("Job Shmoa Be Division Dastresi Nadare")
				end
			elseif val == 'manage_vehicles' then
				OpenSelectGrade(society, 'VehiclePerm')
			elseif val == 'manage_heli' then
				OpenSelectGrade(society, 'HeliPerm')
			elseif val == 'manage_inventory' then
				OpenSelectGrade(society, 'InventoryPerm')
			elseif val == 'job_management' then
				OpenManageJobMenuisBoss(society)
			end
		end, function(data, menu)
			menu.close()
		end)
	end, society)
end

function OpenManageJobMenuisBoss(society)
	local elements = {}

	if admin then
		table.insert(elements, { label = 'Salary Management', value = 'salary_management' })
	end

	if isBoss2 then
		table.insert(elements, { label = 'NickName Management', value = 'nickname_management' })
		table.insert(elements, { label = 'Rank Management', value = 'rank_management' })
	end

	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_job_boss_' .. society, {
		title    = 'Manage Job Grade',
		align    = 'left',
		elements = elements
	}, function(data, menu)
		local val = data.current.value
		if val == 'salary_management' then
			OpenManageSalayMenu(society)
		elseif val == 'rank_management' then
			OpenSelectGrade(society, 'AccessMenu')
		elseif val == 'nickname_management' then
			OpenGradeNames(society)
		end
	end, function(data, menu)
		menu.close()
	end)
end

-- =========================================================
-- ==================== CHANGE PERM GRADE =================
-- =========================================================

function ChangeInventoryPerm(society, rank)
	ESX.TriggerServerCallback('esx_society:getJobItems', function(authorizedItems)
		if not authorizedItems then
			ESX.ShowNotification("Error loading Items !")
			return
		end

		local uniqueItems = {}
		for _, item in pairs(authorizedItems) do
			if item.name then
				local name = string.lower(item.name)
				if not uniqueItems[name] then
					uniqueItems[name] = { name = item.name, label = item.label }
				end
			end
		end

		local authList = {}
		for _, data in pairs(uniqueItems) do
			table.insert(authList, data)
		end

		ESX.TriggerServerCallback('esx_society:getItems', function(items)
			local rows = {}

			for _, societyItem in ipairs(authList) do
				local status = false

				if items then
					for _, itemState in ipairs(items) do
						if string.lower(societyItem.name) == string.lower(itemState.name) then
							status = itemState.status
							break
						end
					end
				end

				local statusText = status and "✅" or "❌"

				table.insert(rows, {
					label = societyItem.label .. " | " .. statusText,
					name = societyItem.name,
					value = status
				})
			end

			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_grades_Items_' .. society, {
				title = "Manage Inventory",
				align = 'left',
				elements = rows
			}, function(data, menu)
				TriggerServerEvent('esx_society:setSocietyItemPerm', society, rank, not data.current.value,
					data.current.name)
				Wait(100)
				ChangeInventoryPerm(society, rank)
			end, function(data, menu)
				menu.close()
			end)
		end, rank, society)
	end, society)
end

function ChangeVehiclePerm(society, grade, label)
	ESX.TriggerServerCallback('esx_society:getJobvehicle', function(jobVehicles)
		if not jobVehicles or #jobVehicles == 0 then
			ESX.ShowNotification("Job Shoma Hich VasileNaghlie Nadarad")
			return
		end

		ESX.TriggerServerCallback('esx_society:getVehicles', function(vehs)
			local elements = {}

			for _, v in ipairs(jobVehicles) do
				if v.type == 'car' then
					local label = v.label
					local status = false

					if vehs then
						for _, veh_state in ipairs(vehs) do
							if veh_state.label == label then
								status = veh_state.status
								break
							end
						end
					end

					local statusText = status and "✅" or "❌"

					table.insert(elements, {
						label = label .. " | " .. statusText,
						name = label,
						value = status
					})
				end
			end

			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_access_vehicles_' .. society, {
				title = "Manage Access Car - " .. label,
				align = 'left',
				elements = elements
			}, function(data, menu)
				TriggerServerEvent('esx_society:setSocietyVehPerm', society, grade, data.current.name,
					not data.current.value)
				Wait(100)
				ChangeVehiclePerm(society, grade, label)
			end, function(data, menu)
				menu.close()
			end)
		end, grade, society)
	end)
end

function ChangeHeliPerm(society, grade, label)
	ESX.TriggerServerCallback('esx_society:getJobvehicle', function(jobVehicles)
		if not jobVehicles or #jobVehicles == 0 then
			ESX.ShowNotification("Job Shoma Hich VasileNaghlie Nadarad")
			return
		end

		ESX.TriggerServerCallback('esx_society:getHeli', function(helis)
			local elements = {}

			for _, v in ipairs(jobVehicles) do
				if v.type == 'heli' then
					local label = v.label
					local status = false

					if helis then
						for _, veh_state in ipairs(helis) do
							if veh_state.label == label then
								status = veh_state.status
								break
							end
						end
					end

					local statusText = status and "✅" or "❌"

					table.insert(elements, {
						label = label .. " | " .. statusText,
						name = label,
						value = status
					})
				end
			end

			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_access_heli_' .. society, {
				title = "Manage Access Heli - " .. label,
				align = 'left',
				elements = elements
			}, function(data, menu)
				TriggerServerEvent('esx_society:setSocietyHeliPerm', society, grade, data.current.name,
					not data.current.value)
				Wait(100)
				ChangeHeliPerm(society, grade, label)
			end, function(data, menu)
				menu.close()
			end)
		end, grade, society)
	end)
end

function OpenGradeNames(society)
	ESX.TriggerServerCallback('esx_society:getGrades', function(grades)
		local elements = {}
		for k, v in pairs(grades) do
			table.insert(elements, { label = v.label, grade = k })
		end
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_grades_name_' .. society, {
			title    = 'Manage NickName',
			align    = 'left',
			elements = elements
		}, function(data, menu)
			ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'rename_grade_' .. society, {
				title = "Esm Jadid Rank Ra Vared Konid",
			}, function(data2, menu2)
				local name = tostring(data2.value)

				if name == nil and name == "" then
					ESX.ShowNotification('Esm Mored Nazar Ghabel Ghabul Nist')
				elseif #name > 15 then
					ESX.ShowNotification('Character Esm Bishtar Az 15 Ast')
				else
					menu2.close()
					menu.close()
					ESX.TriggerServerCallback('esx_society:renameGrade', function(refresh)
						if refresh then
							ESX.ShowNotification("~w~Changed to ~y~" .. name)
						else
							ESX.ShowNotification("~r~Feiled To Change Name")
						end
					end, tonumber(data.current.grade), name)
					OpenGradeNames(society)
				end
			end, function(data2, menu2)
				menu2.close()
			end)
		end, function(data, menu)
			menu.close()
		end)
	end)
end

function OpenManageClotheMenu(society, grade, label)
	local elements = {
		{ label = "Set Clothe",    value = "poushidan" },
		{ label = "Change Clothe", value = "change" },
	}

	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_clothe_' .. society, {
		title    = 'Manage Clothe - ' .. label,
		align    = 'top-left',
		elements = elements
	}, function(data2, menu2)
		if ESX.PlayerData.job.grade < grade then
			ESX.ShowNotification('Shoma Nemitavanid Lebas Rank Bala Tar Az Khod Ra Set Ya Change Konid')
			return
		end
		if data2.current.value == "poushidan" then
			ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
				if skin.sex == 0 then
					ESX.TriggerServerCallback('esx_society:getEmployeclothes', function(skinjob)
						local finalSkin = skinjob or Config.MaleDefault
						TriggerEvent('skinchanger:loadClothes', skin, finalSkin)
					end, grade, 'male', society)
				else
					ESX.TriggerServerCallback('esx_society:getEmployeclothes', function(skinjob)
						local finalSkin = skinjob or Config.FemaleDefault
						TriggerEvent('skinchanger:loadClothes', skin, finalSkin)
					end, grade, 'female', society)
				end
			end)
		elseif data2.current.value == "change" then
			ESX.UI.Menu.CloseAll()
			local lastSkin = nil
			TriggerEvent('skinchanger:getSkin', function(skin)
				lastSkin = skin
				local sex = skin.sex
				local sexLabel = (sex == 0 and 'male' or 'female')

				ESX.TriggerServerCallback('esx_society:getEmployeclothes', function(jobSkin)
					if not jobSkin or next(jobSkin) == nil then
						jobSkin = (sex == 0 and Config.MaleDefault or Config.FemaleDefault)
					end
					TriggerEvent('skinchanger:loadClothes', lastSkin, jobSkin)
					Citizen.Wait(300)
					TriggerEvent('vms_clothestore:open', {
						categories = {
							['masks'] = true,
							['hats'] = true,
							['torsos'] = true,
							['bproofs'] = true,
							['pants'] = true,
							['shoes'] = true,
							['chains'] = true,
							['glasses'] = true,
							['watches'] = false,
							['ears'] = true,
							['bags'] = true,
						},
						price = 0,
						type = "job"
					}, function(result)
						if result.action == "success" then
							local newSkin = result.skin
							print(newSkin.sex)
							if newSkin.sex == 0 then
								TriggerServerEvent('esx_society:setUniform', society, grade, 'male', newSkin)
							else
								TriggerServerEvent('esx_society:setUniform', society, grade, 'female', newSkin)
							end
							Citizen.Wait(300)
							TriggerEvent('skinchanger:loadSkin', lastSkin)
						elseif result.action == "cancel" then
							TriggerEvent('skinchanger:loadSkin', lastSkin)
						end
					end)
				end, grade, sexLabel, society)
			end)
		end
	end, function(data2, menu2)
		menu2.close()
	end)
end

function OpenManageNezamiClotheMenu(society, grade, label)
	local elements = {
		{ label = "Set Clothe",    value = "poushidan" },
		{ label = "Change Clothe", value = "change" },
	}

	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_clothe2_' .. society, {
		title    = 'Manage NezamiClothe - ' .. label,
		align    = 'top-left',
		elements = elements
	}, function(data2, menu2)
		if ESX.PlayerData.job.grade < grade then
			ESX.ShowNotification('Shoma Nemitavanid Lebas Rank Bala Tar Az Khod Ra Set Ya Change Konid')
			return
		end
		if data2.current.value == "poushidan" then
			ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
				if skin.sex == 0 then
					ESX.TriggerServerCallback('esx_society:getEmployeclothes2', function(skinjob)
						local finalSkin = skinjob or Config.MaleDefault
						TriggerEvent('skinchanger:loadClothes', skin, finalSkin)
					end, grade, 'male', society)
				else
					ESX.TriggerServerCallback('esx_society:getEmployeclothes2', function(skinjob)
						local finalSkin = skinjob or Config.FemaleDefault
						TriggerEvent('skinchanger:loadClothes', skin, finalSkin)
					end, grade, 'female', society)
				end
			end)
		elseif data2.current.value == "change" then
			ESX.UI.Menu.CloseAll()
			local lastSkin = nil
			TriggerEvent('skinchanger:getSkin', function(skin)
				lastSkin = skin
				local sex = skin.sex
				local sexLabel = (sex == 0 and 'male' or 'female')

				ESX.TriggerServerCallback('esx_society:getEmployeclothes', function(jobSkin)
					if not jobSkin or next(jobSkin) == nil then
						jobSkin = (sex == 0 and Config.MaleDefault or Config.FemaleDefault)
					end
					TriggerEvent('skinchanger:loadClothes', lastSkin, jobSkin)
					Citizen.Wait(300)
					TriggerEvent('vms_clothestore:open', {
						categories = {
							['masks'] = true,
							['hats'] = true,
							['torsos'] = true,
							['bproofs'] = true,
							['pants'] = true,
							['shoes'] = true,
							['chains'] = true,
							['glasses'] = true,
							['watches'] = false,
							['ears'] = true,
							['bags'] = true,
						},
						price = 0,
						type = "job"
					}, function(result)
						if result.action == "success" then
							local newSkin = result.skin
							print(newSkin.sex)
							if newSkin.sex == 0 then
								TriggerServerEvent('esx_society:setUniform2', society, grade, 'male', newSkin)
							else
								TriggerServerEvent('esx_society:setUniform2', society, grade, 'female', newSkin)
							end
							Citizen.Wait(300)
							TriggerEvent('skinchanger:loadSkin', lastSkin)
						elseif result.action == "cancel" then
							TriggerEvent('skinchanger:loadSkin', lastSkin)
						end
					end)
				end, grade, sexLabel, society)
			end)
		end
	end, function(data2, menu2)
		menu2.close()
	end)
end

-- =========================================================
-- ==================== EMPLOYEES =================
-- =========================================================

function OpenManageEmployeesMenu(society)
	if DoesHaveOffDuty(society) then
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_employees_' .. society, {
			title    = 'Manage Member',
			align    = 'left',
			elements = {
				{ label = 'List Members',           value = 'employee_list' },
				{ label = 'List Members(Off Duty)', value = 'employee_listoff' },
				{ label = 'Estekhdam',              value = 'recruit' }
			}
		}, function(data, menu)
			menu.close()
			if data.current.value == 'employee_list' then
				OpenEmployeeList(society)
			end

			if data.current.value == 'employee_listoff' then
				OpenEmployeeList('off' .. society, society)
			end

			if data.current.value == 'recruit' then
				OpenRecruitMenu(society)
			end
		end, function(data, menu)
			menu.close()
		end)
	else
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_employees_' .. society, {
			title    = 'Manage Member',
			align    = 'left',
			elements = {
				{ label = 'List Members', value = 'employee_list' },
				{ label = 'Estekhdam',    value = 'recruit' }
			}
		}, function(data, menu)
			menu.close()
			if data.current.value == 'employee_list' then
				OpenEmployeeList(society)
			end

			if data.current.value == 'recruit' then
				OpenRecruitMenu(society)
			end
		end, function(data, menu)
			menu.close()
		end)
	end
end

function OpenEmployeeList(society, societyreal)
	ESX.TriggerServerCallback('esx_society:getEmployees', function(employees)
		local elements = {
			head = { 'Name', 'Rank', 'Actions' },
			rows = {}
		}

		for i = 1, #employees, 1 do
			local gradeLabel = (employees[i].job.grade_label == '' and employees[i].job.label or employees[i].job.grade_label)

			table.insert(elements.rows, {
				data = employees[i],
				cols = {
					employees[i].name,
					gradeLabel,
					'{{Promote|promote}} {{Division|div}} {{Fire|fire}}',
				},

			})
		end

		ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'employee_list_' .. society, elements,
			function(data, menu)
				local employee = data.data

				if data.value == 'promote' then
					menu.close()
					OpenPromoteMenu(society, employee)
				elseif data.value == 'div' then
					menu.close()
					if DoesHaveDivision(society) then
						OpenDivisionMenu(society, employee)
					else
						ESX.ShowNotification("Job Shmoa Be Division Dastresi Nadare")
					end
				elseif data.value == 'fire' then
					menu.close()
					local alert = lib.alertDialog({
						header = 'Fire',
						content = ('Aya Mayel Be Fire %s Hastid?'):format(employee.name),
						centered = true,
						cancel = true
					})
					if alert == 'confirm' then
						if ESX.PlayerData.job.grade <= employee.job.grade and not admin then
							ESX.ShowNotification('Shoma Nemitavanid Rank Bala Tar Az Khod Ra Fire Konid')
							return
						end
						ESX.TriggerServerCallback('esx_society:setJob', function(valid)
							if valid then
								ESX.ShowNotification('Success Employees Fire', 'success')
							else
								ESX.ShowNotification('Feiled Employees Fire', 'error')
							end
						end, employee.identifier, 'nojob', 0, 'fire')
					end
				end
			end, function(data, menu)
				menu.close()
				OpenManageEmployeesMenu(societyreal)
			end)
	end, society)
end

function OpenRecruitMenu(society)
	ESX.selectPlayerMenu(function(src)
		ESX.TriggerServerCallback('esx_society:setJob', function()
			Wait(1000)
			OpenRecruitMenu(society)
		end, src, society, 1, 'hire')
	end, 20)
end

function OpenDivisionMenu(society, employee)
	ESX.TriggerServerCallback('esx_society:getDivision', function(divisions)
		local elements = {}
		if not divisions then
			divisions = {}
		end
		for i, v in ipairs(divisions) do
			if v.state then
				table.insert(elements, { label = v.name .. " | ✅" })
			else
				table.insert(elements, { label = v.name .. " | ❌" })
			end
		end
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'employe_divisions', {
			title = "Divisions " .. employee.name,
			align = 'left',
			elements = elements
		}, function(data, menu)
		end, function(data, menu)
			menu.close()
		end)
	end, employee.identifier)
end

function OpenPromoteMenu(society, employee)
	if ESX.PlayerData.job.grade <= employee.job.grade and not admin then
		ESX.ShowNotification('Shoma Nemitavanid Rank Bala Tar Az Khod Ra Avaz Konid')
		return
	end

	ESX.TriggerServerCallback('esx_society:getJob', function(job)
		local elements = {}
		for i = 1, #job.grades, 1 do
			if ESX.PlayerData.job.grade > job.grades[i].grade then
				local gradeLabel = (job.grades[i].label == '' and job.label or job.grades[i].label)
				table.insert(elements, {
					label = gradeLabel,
					value = job.grades[i].grade,
					selected = (employee.job.grade == job.grades[i].grade)
				})
			end
		end

		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'promote_employee_' .. society, {
			title    = 'Change Rank ' .. employee.name,
			align    = 'left',
			elements = elements
		}, function(data, menu)
			menu.close()
			ESX.TriggerServerCallback('esx_society:setJob', function(valid)
				if valid then
					ESX.ShowNotification('Success To Change Rank', 'success')
				else
					ESX.ShowNotification('Feiled To Change Rank', 'error')
				end
			end, employee.identifier, society, data.current.value, 'promote')
		end, function(data, menu)
			menu.close()
		end)
	end, society)
end

-- =========================================================
-- ==================== DIVISIONS =================
-- =========================================================

function OpenDivision(society)
	ESX.TriggerServerCallback('esx_society:getJobDivision', function(divisions)
		local elements = {}
		for i, v in ipairs(divisions) do
			table.insert(elements, { label = v, value = v })
		end
		table.insert(elements, { label = '<font color=Lime>Ezafe kardan</font>', value = 'add' })

		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'employe_divisions', {
			title = "Divisions",
			align = 'left',
			elements = elements
		}, function(data, menu)
			local action = data.current.value
			if action == 'add' then
				if isBoss2 then
					ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'add_division', {
						title = "Esm Division Jadid Ra Vared Konid",
					}, function(data2, menu2)
						local name = tostring(data2.value or "")
						name = name:gsub("^%s*(.-)%s*$", "%1")
						if name == "" then
							ESX.ShowNotification('Esm Mored Nazar Nemitavanad Khali Bashad')
							return
						end
						if not name:match("^[%a%d_-]+$") then
							ESX.ShowNotification('Esm Division Shamel Character Haye Mojaz Nist')
							return
						end
						if #name > 15 then
							ESX.ShowNotification('Tool Esm Division Bayad Kamtar Az 15 Character Bashad')
							return
						end
						menu2.close()
						menu.close()
						ESX.TriggerServerCallback('esx_society:addDivision', function(valid)
							if valid then
								ESX.ShowNotification("~y~" .. name .. '~w~ Added!')
							else
								ESX.ShowNotification("~r~" .. name .. ' Failed To Added!')
							end
							OpenDivision(society)
						end, name)
					end, function(data2, menu2)
						menu2.close()
					end)
				else
					ESX.ShowNotification("Shoma Dastresi Add Divisin Ra Nadarid!")
				end
			else
				menu.close()
				OpenEditDivision(society, action)
			end
		end, function(data, menu)
			menu.close()
		end)
	end)
end

function OpenEditDivision(society, name)
	local elements = {
		{ label = 'Manage inventory',                       value = 'div_items' },
		{ label = 'Manage Garage',                          value = 'div_vehicles' },
		{ label = 'Manage Heli',                            value = 'div_heli' },
		{ label = 'Manage Clothes',                         value = 'div_outfit' },
		{ label = '<font color=red>Delete Division</font>', value = 'div_delete' },
	}
	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_div_' .. name, {
		title    = 'Division : ' .. name,
		align    = 'left',
		elements = elements
	}, function(data, menu)
		if data.current.value == 'div_delete' then
			if isBoss2 then
				local alert = lib.alertDialog({
					header = 'Delete Division',
					content = ('Aya Mikhahid Division %s Ra Delete Konid ?'):format(name),
					centered = true,
					cancel = true
				})
				if alert == 'confirm' then
					ESX.TriggerServerCallback('esx_society:removeDivision', function()
						OpenDivision(society)
					end, name)
				end
			else
				ESX.ShowNotification("Shoma Dastresi Remove Division Ra Nadarid!")
			end
		elseif data.current.value == 'div_items' then
			ChangeInventoryDivPerm(society, name)
		elseif data.current.value == 'div_vehicles' then
			ChangeVehicleDivPerm(society, name)
		elseif data.current.value == 'div_heli' then
			ChangeHeliDivPerm(society, name)
		elseif data.current.value == 'div_outfit' then
			OpenManageDivClotheMenu(society, name)
		end
	end, function(data, menu)
		menu.close()
	end)
end

function ChangeInventoryDivPerm(society, divname)
	ESX.TriggerServerCallback('esx_society:getJobItems', function(allitems)
		if not allitems then
			ESX.ShowNotification("Error Loading Items")
			return
		end

		local uniqueItems = {}
		for _, item in pairs(allitems) do
			if item.name then
				local name = string.lower(item.name)
				if not uniqueItems[name] then
					uniqueItems[name] = { name = item.name, label = item.label }
				end
			end
		end

		local authList = {}
		for _, data in pairs(uniqueItems) do
			table.insert(authList, data)
		end

		ESX.TriggerServerCallback('esx_society:getdivItems', function(items)
			local rows = {}

			for _, societyItem in ipairs(authList) do
				local status = false

				if items then
					for _, itemState in ipairs(items) do
						if string.lower(societyItem.name) == string.lower(itemState.name) then
							status = itemState.status
							break
						end
					end
				end

				local statusText = status and "✅" or "❌"

				table.insert(rows, {
					label = societyItem.label .. " | " .. statusText,
					name = societyItem.name,
					value = status
				})
			end

			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_grades_Items_div_' .. society, {
				title = "Manage Division Inventory - " .. divname,
				align = 'left',
				elements = rows
			}, function(data, menu)
				TriggerServerEvent('esx_society:setSocietydivItemPerm', society, divname, not data.current.value,
					data.current.name)
				Wait(100)
				ChangeInventoryDivPerm(society, divname)
			end, function(data, menu)
				menu.close()
			end)
		end, divname)
	end, society)
end

function ChangeVehicleDivPerm(society, name)
	ESX.TriggerServerCallback('esx_society:getJobvehicle', function(jobVehicles)
		if not jobVehicles or #jobVehicles == 0 then
			ESX.ShowNotification("Job Shoma Hich VasileNaghlie Nadarad")
			return
		end

		ESX.TriggerServerCallback('esx_society:getDivVehicles', function(vehs)
			local elements = {}

			for _, v in ipairs(jobVehicles) do
				if v.type == 'car' then
					local label = v.label
					local status = false

					if vehs then
						for _, veh_state in ipairs(vehs) do
							if veh_state.label == label then
								status = veh_state.status
								break
							end
						end
					end

					local statusText = status and "✅" or "❌"

					table.insert(elements, {
						label = label .. " | " .. statusText,
						name = label,
						value = status
					})
				end
			end

			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_access_div_vehicles_' .. society, {
				title = "Manage Access Car Division - " .. name,
				align = 'left',
				elements = elements
			}, function(data, menu)
				TriggerServerEvent('esx_society:setSocietyDivVehPerm', society, name, data.current.name,
					not data.current.value)
				Wait(100)
				ChangeVehicleDivPerm(society, name)
			end, function(data, menu)
				menu.close()
			end)
		end, name)
	end)
end

function ChangeHeliDivPerm(society, name)
	ESX.TriggerServerCallback('esx_society:getJobvehicle', function(jobVehicles)
		if not jobVehicles or #jobVehicles == 0 then
			ESX.ShowNotification("Job Shoma Hich VasileNaghlie Nadarad")
			return
		end

		ESX.TriggerServerCallback('esx_society:getDivHeli', function(helis)
			local elements = {}

			for _, v in ipairs(jobVehicles) do
				if v.type == 'heli' then
					local label = v.label
					local status = false

					if helis then
						for _, veh_state in ipairs(helis) do
							if veh_state.label == label then
								status = veh_state.status
								break
							end
						end
					end

					local statusText = status and "✅" or "❌"

					table.insert(elements, {
						label = label .. " | " .. statusText,
						name = label,
						value = status
					})
				end
			end

			ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_access_div_heli_' .. society, {
				title = "Manage Access Division Heli - " .. name,
				align = 'left',
				elements = elements
			}, function(data, menu)
				TriggerServerEvent('esx_society:setSocietyDivHeliPerm', society, name, data.current.name,
					not data.current.value)
				Wait(100)
				ChangeHeliDivPerm(society, name)
			end, function(data, menu)
				menu.close()
			end)
		end, name)
	end)
end

function OpenManageDivClotheMenu(society, divname)
	local elements = {
		{ label = "Set Clothe",    value = "poushidan" },
		{ label = "Change Clothe", value = "change" },
	}

	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_clothediv_' .. society, {
		title    = 'Manage Division Clothe - ' .. divname,
		align    = 'top-left',
		elements = elements
	}, function(data2, menu2)
		if data2.current.value == "poushidan" then
			ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
				if skin.sex == 0 then
					ESX.TriggerServerCallback('esx_society:getdivisionclothes', function(skinjob)
						local finalSkin = skinjob or Config.MaleDefault
						TriggerEvent('skinchanger:loadClothes', skin, finalSkin)
					end, divname, 'male')
				else
					ESX.TriggerServerCallback('esx_society:getdivisionclothes', function(skinjob)
						local finalSkin = skinjob or Config.FemaleDefault
						TriggerEvent('skinchanger:loadClothes', skin, finalSkin)
					end, divname, 'female')
				end
			end)
		elseif data2.current.value == "change" then
			ESX.UI.Menu.CloseAll()
			local lastSkin = nil
			TriggerEvent('skinchanger:getSkin', function(skin)
				lastSkin = skin
				local sex = skin.sex
				local sexLabel = (sex == 0 and 'male' or 'female')
				ESX.TriggerServerCallback('esx_society:getdivisionclothes', function(jobSkin)
					if not jobSkin or next(jobSkin) == nil then
						jobSkin = (sex == 0 and Config.MaleDefault or Config.FemaleDefault)
					end
					TriggerEvent('skinchanger:loadClothes', lastSkin, jobSkin)
					Citizen.Wait(300)
					TriggerEvent('vms_clothestore:open', {
						categories = {
							['masks'] = true,
							['hats'] = true,
							['torsos'] = true,
							['bproofs'] = true,
							['pants'] = true,
							['shoes'] = true,
							['chains'] = true,
							['glasses'] = true,
							['watches'] = false,
							['ears'] = true,
							['bags'] = true,
						},
						price = 0,
						type = "job"
					}, function(result)
						if result.action == "success" then
							local newSkin = result.skin
							if newSkin.sex == 0 then
								TriggerServerEvent('esx_society:setdivUniform', society, divname, 'male', newSkin)
							else
								TriggerServerEvent('esx_society:setdivUniform', society, divname, 'female', newSkin)
							end
							Citizen.Wait(300)
							TriggerEvent('skinchanger:loadSkin', lastSkin)
						elseif result.action == "cancel" then
							TriggerEvent('skinchanger:loadSkin', lastSkin)
						end
					end)
				end, divname, sexLabel)
			end)
		end
	end, function(data2, menu2)
		menu2.close()
	end)
end

-- =========================================================
-- ==================== SALARY =================
-- =========================================================

function OpenManageSalayMenu(society)
	ESX.TriggerServerCallback('esx_society:getJob', function(job)
		local elements = {}

		for i = 1, #job.grades, 1 do
			local gradeLabel = (job.grades[i].label == '' and job.label or job.grades[i].label)

			table.insert(elements, {
				label = ('%s - <span style="color:green;">%s</span>'):format(gradeLabel,
					'$' .. ESX.Math.GroupDigits(job.grades[i].salary)),
				value = job.grades[i].grade
			})
		end

		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_salary_' .. society, {
			title    = 'Manage Salary',
			align    = 'left',
			elements = elements
		}, function(data, menu)
			ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'get_salary_amount_' .. society, {
				title = 'Meghdar Hoghoogh'
			}, function(data2, menu2)
				local amount = tonumber(data2.value)
				if amount == nil then
					ESX.ShowNotification('Meghdar Namotabar Ast')
				elseif amount > Config.MaxSalary then
					ESX.ShowNotification('Meghdar Salary Bish Az Andaze Ast')
				else
					menu2.close()
					ESX.TriggerServerCallback('esx_society:setJobSalary', function()
						OpenManageSalayMenu(society)
					end, society, data.current.value, amount)
				end
			end, function(data2, menu2)
				menu2.close()
			end)
		end, function(data, menu)
			menu.close()
		end)
	end, society)
end

-- =========================================================
-- ==================== ACCESS GRADE =================
-- =========================================================

function OpenAccessMenu(society, grade, label)
	ESX.TriggerServerCallback('esx_society:getJob', function(job, perms)
		local elements = {}
		table.insert(elements,
			{
				value = 'toggleAccess',
				label = 'Boss : ' .. (perms and perms[tostring(grade)] and perms[tostring(grade)].boss and '✅' or '❌'),
				isTrue = perms and perms[tostring(grade)] and perms[tostring(grade)].boss and true or false,
				var = 'boss'
			})
		table.insert(elements,
			{
				value = 'toggleAccess',
				label = 'Clothing Management : ' ..(perms and perms[tostring(grade)] and perms[tostring(grade)].clothingManagement and '✅' or '❌'),
				isTrue = perms and perms[tostring(grade)] and perms[tostring(grade)].clothingManagement and true or false,
				var =
				'clothingManagement'
			})
		table.insert(elements,
			{
				value = 'toggleAccess',
				label = 'Inventory Management : ' ..(perms and perms[tostring(grade)] and perms[tostring(grade)].inventoryManagement and '✅' or '❌'),
				isTrue = perms and perms[tostring(grade)] and perms[tostring(grade)].inventoryManagement and true or false,
				var =
				'inventoryManagement'
			})
		table.insert(elements,
			{
				value = 'toggleAccess',
				label = 'Vehicles Management : ' ..(perms and perms[tostring(grade)] and perms[tostring(grade)].vehiclesManagement and '✅' or '❌'),
				isTrue = perms and perms[tostring(grade)] and perms[tostring(grade)].vehiclesManagement and true or false,
				var =
				'vehiclesManagement'
			})
		table.insert(elements,
			{
				value = 'toggleAccess',
				label = 'Heli Management : ' ..(perms and perms[tostring(grade)] and perms[tostring(grade)].heliManagement and '✅' or '❌'),
				isTrue = perms and perms[tostring(grade)] and perms[tostring(grade)].heliManagement and true or false,
				var = 'heliManagement'
			})
		if not ESX.BasicJobs[ESX.PlayerData.job.name] then
			table.insert(elements,
				{
					value = 'toggleAccess',
					label = 'Division Management : ' ..(perms and perms[tostring(grade)] and perms[tostring(grade)].divisionManagement and '✅' or '❌'),
					isTrue = perms and perms[tostring(grade)] and perms[tostring(grade)].divisionManagement and true or false,
					var =
					'divisionManagement'
				})
		end
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'manage_access_' .. society, {
			title = "Manage Access - " .. label,
			align = 'left',
			elements = elements
		}, function(data, menu)
			local value = tostring(data.current.value)
			if value == "toggleAccess" then
				local isTrue = data.current.isTrue
				TriggerServerEvent('esx_society:setAccess', society, grade, data.current.var, not isTrue)
				Wait(100)
				OpenAccessMenu(society, grade, label)
			end
		end, function(data, menu)
			menu.close()
		end)
	end, society)
end

-- =========================================================
-- ==================== UTILS =================
-- =========================================================

function DoesHaveOffDuty(job)
	local access = false
	for i, v in ipairs(Config.Offjobs) do
		if v == job then
			access = true
			break
		end
	end
	return access
end

function DoesHaveDivision(job)
	local access = false
	for i, v in ipairs(Config.divjobs) do
		if v == job then
			access = true
			break
		end
	end
	return access
end

function OpenSelectGrade(society, type)
	ESX.TriggerServerCallback('esx_society:getGrades', function(grades)
		local elements = {}
		for k, v in pairs(grades) do
			table.insert(elements, { label = v.label, grade = k })
		end
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'select_grade_' .. society .. '_' .. type, {
			title = "Select Grade",
			align = 'left',
			elements = elements
		}, function(data, menu)
			local grade = tonumber(data.current.grade)
			local label = tostring(data.current.label)
			if type == 'AccessMenu' then
				OpenAccessMenu(society, grade, label)
			elseif type == 'VehiclePerm' then
				ChangeVehiclePerm(society, grade, label)
			elseif type == 'HeliPerm' then
				ChangeHeliPerm(society, grade, label)
			elseif type == 'InventoryPerm' then
				ChangeInventoryPerm(society, grade)
			elseif type == 'ManageClothe' then
				OpenManageClotheMenu(society, grade, label)
			elseif type == 'ManageClotheNezami' then
				OpenManageNezamiClotheMenu(society, grade, label)
			end
		end, function(data1, menu1)
			menu1.close()
		end)
	end, society)
end

RegisterNetEvent('society:addCarJob', function()
	if IsPedInAnyVehicle(PlayerPedId(), false) then
		local data = ESX.Game.GetVehicleProperties(GetVehiclePedIsIn(PlayerPedId()))
		local input = lib.inputDialog('Label Mashin Ra Vared Konid', {
			{ type = 'input', label = 'Label', required = true },
			{
				type = 'select',
				label = 'Type',
				options = {
					{ label = 'Car',  value = 'car' },
					{ label = 'Heli', value = 'heli' }
				},
				default = 'car'
			},
		})

		if input and input[1] and input[2] then
			TriggerServerEvent('esx_society:addcarjob', data, input[1], input[2])
		end
	else
		ESX.ShowNotification('Savar Mashin Nisti')
	end
end)

RegisterNetEvent('society:DeleteCarJob')
AddEventHandler('society:DeleteCarJob', function(data)
	local List = {}

	if #data.cars > 0 or #data.helis > 0 then
		for k, v in ipairs(data.cars) do
			table.insert(List, {
				img = 'Salva.png',
				text = v.label,
				text2 = 'Car',
				callBack = function()
					TriggerServerEvent('esx_society:DeleteCar', 'car', v.label)
					exports.icon_menu:ForceCloseMenu()
				end
			})
		end

		for k, v in ipairs(data.helis) do
			table.insert(List, {
				img = 'Salva.png',
				text = v.label,
				text2 = 'Heli',
				callBack = function()
					TriggerServerEvent('esx_society:DeleteCar', 'heli', v.label)
					exports.icon_menu:ForceCloseMenu()
				end
			})
		end
	else
		ESX.ShowNotification('In Job Mashin & Heli Nadare')
	end
	exports.icon_menu:OpenMenu(List)
end)
