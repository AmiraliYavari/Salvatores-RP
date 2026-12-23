ESX = nil
TriggerEvent(Config.ESX, function(obj) ESX = obj end)
Gangs = {}
GangsMemberList = {}

function DataBase(sql)
    if sql == 'gangs' then
        local Data = MySQL.Sync.fetchAll('SELECT * FROM gangs')
        return Data
    elseif sql == 'gangs_data' then
        local Data = MySQL.Sync.fetchAll('SELECT * FROM gangs_data')
        return Data
    elseif sql == 'gang_grades' then
        local Data = MySQL.Sync.fetchAll('SELECT * FROM gang_grades')
        return Data
    end
end

function GetGangMembers(gangName)
    if not gangName or gangName == 'nogang' then return {} end
    
    local members = {}
    for k, v in pairs(GangsMemberList) do
        if v.gang == gangName then
            table.insert(members, v)
        end
    end

    return members
end

function GetGangMembersCount(gangName)
    if not gangName or gangName == 'nogang' then return 0 end

    local members = {}
    for k, v in pairs(GangsMemberList) do
        if v.gang == gangName then
            table.insert(members, v)
        end
    end

    return CountTable(members)
end

MySQL.ready(function()
    local memberList = MySQL.Sync.fetchAll('SELECT identifier, firstname, lastname, gang, gang_grade FROM users WHERE gang != "nogang"')
    for k, v in pairs(memberList) do
        GangsMemberList[v.identifier] = v
    end

    local GetGangsTable = DataBase('gangs')
    for i = 1, #GetGangsTable, 1 do
        if GetGangsTable[i].name ~= 'nogang' then
            if GetGangsTable[i].logo == "" then
                GetGangsTable[i].logo = Config.DefaultAvatar
            end
            Gangs[GetGangsTable[i].name] = {}
            Gangs[GetGangsTable[i].name].label = GetGangsTable[i].label
            Gangs[GetGangsTable[i].name].webhook = GetGangsTable[i].webhook
            Gangs[GetGangsTable[i].name].logo = GetGangsTable[i].logo
            Gangs[GetGangsTable[i].name].expire = GetGangsTable[i].expire
            Gangs[GetGangsTable[i].name].expire_day = GetGangsTable[i].expire_day
            Gangs[GetGangsTable[i].name].name = GetGangsTable[i].name
            Gangs[GetGangsTable[i].name].level = GetGangsTable[i].level
            Gangs[GetGangsTable[i].name].xp = GetGangsTable[i].xp
            Gangs[GetGangsTable[i].name].disband = GetGangsTable[i].disband
            Gangs[GetGangsTable[i].name].Vehicles = {}
            Gangs[GetGangsTable[i].name].grades = {}

            MySQL.Async.fetchAll('SELECT * FROM owned_vehicles WHERE owner = @owner', {
                ['@owner'] = GetGangsTable[i].name
            }, function(vehResult)
                for j = 1, #vehResult do
                    Gangs[GetGangsTable[i].name].Vehicles[j] = json.decode(vehResult[j].vehicle)
                end
            end)
        end
    end

    local GetGangsGradesTable = DataBase('gang_grades')
    for i = 1, #GetGangsGradesTable, 1 do
        if GetGangsGradesTable[i].gang_name ~= 'nogang' then
            Gangs[GetGangsGradesTable[i].gang_name].grades[tonumber(GetGangsGradesTable[i].grade)] = GetGangsGradesTable
                [i]
            Gangs[GetGangsGradesTable[i].gang_name].grades[tonumber(GetGangsGradesTable[i].grade)].clothes = json.decode(
                GetGangsGradesTable[i].clothes) or {}
            Gangs[GetGangsGradesTable[i].gang_name].grades[tonumber(GetGangsGradesTable[i].grade)].access = json.decode(
                GetGangsGradesTable[i].access) or {}
            Gangs[GetGangsGradesTable[i].gang_name].grades[tonumber(GetGangsGradesTable[i].grade)].salary =
                GetGangsGradesTable[i].salary or 0
        end
    end

    local GetGangsDataTable = DataBase('gangs_data')
    for i = 1, #GetGangsDataTable, 1 do
        Gangs[GetGangsDataTable[i].gang_name].blip = json.decode(GetGangsDataTable[i].blip)
        Gangs[GetGangsDataTable[i].gang_name].boss = json.decode(GetGangsDataTable[i].boss)
        Gangs[GetGangsDataTable[i].gang_name].locker = json.decode(GetGangsDataTable[i].locker)
        Gangs[GetGangsDataTable[i].gang_name].armory = json.decode(GetGangsDataTable[i].armory)
        Gangs[GetGangsDataTable[i].gang_name].veh = json.decode(GetGangsDataTable[i].veh)
        Gangs[GetGangsDataTable[i].gang_name].vehspawn = json.decode(GetGangsDataTable[i].vehspawn)
        Gangs[GetGangsDataTable[i].gang_name].heli = json.decode(GetGangsDataTable[i].heli)
        Gangs[GetGangsDataTable[i].gang_name].helispawn = json.decode(GetGangsDataTable[i].helispawn)
        Gangs[GetGangsDataTable[i].gang_name].boat = json.decode(GetGangsDataTable[i].boat)
        Gangs[GetGangsDataTable[i].gang_name].boatspawn = json.decode(GetGangsDataTable[i].boatspawn)
        Gangs[GetGangsDataTable[i].gang_name].deletecars = json.decode(GetGangsDataTable[i].deletecars)
        Gangs[GetGangsDataTable[i].gang_name].craft = json.decode(GetGangsDataTable[i].craft)
        Gangs[GetGangsDataTable[i].gang_name].shop = json.decode(GetGangsDataTable[i].shop)
	    -- UPDATE
        -- Gangs[GetGangsDataTable[i].gang_name].flag = json.decode(GetGangsDataTable[i].flag)
        -- Gangs[GetGangsDataTable[i].gang_name].bots = json.decode(GetGangsDataTable[i].bots)
        Gangs[GetGangsDataTable[i].gang_name].others = json.decode(GetGangsDataTable[i].others)
    end

	-- UPDATE
    -- TriggerEvent('SL-Gang:SetGangs', Gangs)
end)

RegisterServerEvent('For5M:SetXPAndLevel')
AddEventHandler('For5M:SetXPAndLevel', function(gang, Level, XP)
    if Gangs[gang] ~= nil then
        Gangs[gang].level = Level
        Gangs[gang].xp = XP
    end
end)

AddEventHandler('esx:setGang', function(source, gang, lastgang)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and gang then
        if gang.name ~= "nogang" then
            if GangsMemberList[xPlayer.identifier] ~= nil then
                GangsMemberList[xPlayer.identifier].gang = gang.name
                GangsMemberList[xPlayer.identifier].gang_grade = gang.grade
            else
                GangsMemberList[xPlayer.identifier] = {}
                GangsMemberList[xPlayer.identifier].identifier = xPlayer.identifier
                GangsMemberList[xPlayer.identifier].firstname = xPlayer.firstName
                GangsMemberList[xPlayer.identifier].lastname = xPlayer.lastname
                GangsMemberList[xPlayer.identifier].gang = gang.name
                GangsMemberList[xPlayer.identifier].gang_grade = gang.grade
            end
        else
            GangsMemberList[xPlayer.identifier] = nil
        end
    end
end)

ESX.RegisterServerCallback('FMGangs:GetGangDataFromName', function(source, cb, name)
    if name and Gangs[name] ~= nil then
        cb(Gangs[name])
    else
        cb(nil)
    end
end)

ESX.RegisterServerCallback('FMGangs:isBoss', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local gangName = xPlayer.gang.name
    if Gangs[gangName] then
        local LastRank = CountTable(Gangs[gangName].grades)
        if xPlayer.gang.grade == LastRank then
            cb(true, Gangs[gangName].logo)
        else
            cb(false, Gangs[gangName].logo)
        end
    else
        cb(false, '')
    end
end)

ESX.RegisterServerCallback('FMGangs:GetMyGangLogo', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if Gangs[xPlayer.gang.name] ~= nil then
        cb(Gangs[xPlayer.gang.name].logo, GetAvatar(source))
    else
        cb('')
    end
end)

ESX.RegisterServerCallback('FMGangs:GetCoordDataFromName', function(source, cb, name, option)
    if name and option and Gangs[name] ~= nil then
        if Gangs[name][option] == nil then
            Gangs[name][option] = {}
            cb(Gangs[name][option])
        else
            local SendData = {}
            local SendedData = Gangs[name][option]
            for k, v in pairs(SendedData) do
                table.insert(SendData, v)
            end
            cb(SendData)
        end
    else
        cb({})
    end
end)

ESX.RegisterServerCallback('FMGangs:GetAllGangs', function(source, cb)
    local Data = {}
    for k, v in pairs(Gangs) do
        Data[k] = {
            blip = Gangs[k].blip
	        -- UPDATE
            -- flag = Gangs[k].flag,
            -- bots = Gangs[k].bots
        }
    end
    cb(Data)
end)

ESX.RegisterServerCallback('For5M:GetGangData', function(source, cb, name)
    if name and Gangs[name] ~= nil then
        local Expire = Gangs[name].expire
        local Expire_Day = Gangs[name].expire_day
        local Disband = Gangs[name].disband
        local UnixExpire = (Expire - os.time()) / 86400
        local Az100 = 100 / Expire_Day * UnixExpire
        if Az100 > 0 and Disband == 0 then
            cb(true, Gangs[name])
        else
            cb(false, nil)
        end
    else
        cb(false, nil)
    end
end)

ESX.RegisterServerCallback('FMGangs:GetGangData', function(source, cb, gangName)
    if not gangName or gangName == 'nogang' or not Gangs[gangName] then
        cb({}, {}, {}, {})
        return
    end

    local GangData = Gangs[gangName]
    local gangMembers = GetGangMembers(gangName)

    local UnixExpire = (GangData.expire - os.time()) / 86400
    local Az100 = 100 / GangData.expire_day * UnixExpire
    local Expire = Az100

    local onlineMembers = {}
    local offlineMembers = {}

    local xPlayers = ESX.GetExtendedPlayers('gang', gangName)
    for _, pid in ipairs(xPlayers) do
        local grade = tonumber(pid.gang.grade)
        local gradeData = GangData.grades[grade]
        onlineMembers[pid.identifier] = {
            Name = pid.get('firstName') .. ' ' .. (pid.get('lastName') or ''),
            Grade = gradeData and gradeData.label or 'Unknown',
            Hex = pid.identifier,
            Avatar = GetAvatar(pid.source),
            status = 'online',
            gang = gangName,
            grade_number = grade,
            ID = pid.source
        }
    end

    for _, member in ipairs(gangMembers) do
        if not onlineMembers[member.identifier] and member.gang == gangName then
            local grade = tonumber(member.gang_grade)
            local gradeData = GangData.grades[grade]
            table.insert(offlineMembers, {
                Name = member.firstname .. ' ' .. (member.lastname or ''),
                Grade = gradeData and gradeData.label or 'Unknown',
                Hex = member.identifier,
                Avatar = Config.DefaultAvatar,
                status = 'offline',
                gang = gangName,
                grade_number = grade
            })
        end
    end

    local AllMembers = {
        ['online'] = onlineMembers,
        ['offline'] = offlineMembers
    }

    local GangReturn = GangData
    cb(GangReturn, Expire, AllMembers)
end)

ESX.RegisterServerCallback('FMGangs:CreateGang', function(source, cb, data)
    local xPlayer = ESX.GetPlayerFromId(source)
    if data.name and data.label and data.expire and data.logo then
        if Gangs[data.name] == nil then
            Gangs[data.name] = {}
            Gangs[data.name].label = data.label
            Gangs[data.name].logo = data.logo
            Gangs[data.name].expire = (data.expire * 86400) + os.time()
            Gangs[data.name].expire_day = data.expire
            Gangs[data.name].name = data.name
            Gangs[data.name].webhook = data.webhook
            Gangs[data.name].level = 0
            Gangs[data.name].xp = 0
            Gangs[data.name].disband = 0
            Gangs[data.name].Vehicles = {}
            Gangs[data.name].grades = {}
            Gangs[data.name].others = {
                ['money'] = 50000,
                ['gps'] = 0,
                ['basealaram'] = 1,
                ['clothe'] = 4,
                ['armor'] = 30,
                ['cuff'] = 1,
                ['lockpick'] = 1,
                ['search'] = 1,
                ['slot'] = 15,
            }
            CreateGangs(data.name, data.label, data.logo, (data.expire * 86400) + os.time(), data.expire, data.webhook)
            local Ranks_Data = Config.DefaultRanks
            for i = 1, #Ranks_Data, 1 do
                Gangs[data.name].grades[tonumber(Ranks_Data[i].Grade)] = {
                    gang_name = data.name,
                    grade = Ranks_Data[i].Grade,
                    label = Ranks_Data[i].Label,
                    name = Ranks_Data[i].Name,
                    clothes = {},
                    access = { ['putitem'] = false, ['takeitem'] = false, ['garage'] = false, ['setclothe'] = false, ['heliaccse'] = false, ['boataccse'] = false, ['bossaction'] = false, },
                    salary = 0
                }
                MySQL.Async.execute(
                    'INSERT INTO gang_grades (gang_name, grade, label, name , access , salary) VALUES (@gang_name, @grade, @label, @name , @access ,@salary )',
                    {
                        ['@gang_name'] = data.name,
                        ['@grade']     = Ranks_Data[i].Grade,
                        ['@label']     = Ranks_Data[i].Label,
                        ['@name']      = Ranks_Data[i].Name,
                        ['@access']    = json.encode({
                            ['putitem']    = false,
                            ['takeitem']   = false,
                            ['garage']     = false,
                            ['setclothe']  = false,
                            ['heliaccse']  = false,
                            ['boataccse']  = false,
                            ['bossaction'] = false,
                        }),
                        ['@salary']    = 0
                    })
            end
	        -- UPDATE
            TriggerEvent('SL-Gang:SetGangs', data.name, data.label, Gangs[data.name].grades)
            cb(true, 'gang sakhe shod')
        else
            cb(false, 'in gang vojood darad')
        end
    else
        cb(false, 'etelaat ro kamel vared kon')
    end
end)

function CreateGangs(Name, Label, Logo, Expire, Expire_Day, webhook)
    if Name and Label and Logo and Expire then
        MySQL.Async.execute(
            'INSERT INTO gangs (name, label, logo, expire, level ,xp ,disband, expire_day ,webhook) VALUES (@name, @label, @logo, @expire, @level, @xp, @disband, @expire_day , @webhook)',
            {
                ['@name']       = Name,
                ['@label']      = Label,
                ['@logo']       = Logo,
                ['@expire']     = Expire,
                ['@level']      = 0,
                ['@xp']         = 0,
                ['@disband']    = 0,
                ['@expire_day'] = Expire_Day,
                ['@webhook']    = webhook,
            })
        MySQL.Async.execute('INSERT INTO gangs_data (gang_name, others) VALUES (@gang_name, @others)',
            {
                ['@gang_name'] = Name,
                ['@others']    = json.encode({
                    ['money'] = 5000,
                    ['gps'] = 0,
                    ['basealaram'] = 0,
                    ['clothe'] = 4,
                    ['armor'] = 30,
                    ['cuff'] = 1,
                    ['search'] = 1,
                    ['lockpick'] = 1,
                    ['slot'] = 20,
                }),
            })
    end
end

function UpdateGangsData(Name, Type, Data)
    if Data ~= nil and Name then
        MySQL.Async.execute('UPDATE gangs_data SET ' .. Type .. ' = @type WHERE gang_name = @gang_name',
            {
                ['@type'] = json.encode(Data),
                ['@gang_name'] = Name
            }, function(result)
                Gangs[Name][Type] = Data
            end)
    end
end

ESX.RegisterServerCallback('FMGangs:AddRank', function(source, cb, Name, Label, GradeName, salary)
    if Label and GradeName then
        local GangGrades = Gangs[Name].grades
        local NewGrade = #GangGrades + 1
        MySQL.Async.execute(
            'INSERT INTO gang_grades (gang_name, grade, label, name , access , salary) VALUES (@gang_name, @grade, @label, @name , @access , @salary)',
            {
                ['@gang_name'] = Name,
                ['@grade']     = NewGrade,
                ['@label']     = Label,
                ['@name']      = GradeName,
                ['@access']    = json.encode({
                    ['putitem']    = false,
                    ['takeitem']   = false,
                    ['garage']     = false,
                    ['setclothe']  = false,
                    ['heli']       = false,
                    ['boat']       = false,
                    ['bossaction'] = false,
                }),
                ['@salary']    = salary,
            })
        Gangs[Name].grades[tonumber(NewGrade)] = { gang_name = Name, grade = NewGrade, label = Label, name = GradeName, clothes = {}, access = { ['putitem'] = false, ['takeitem'] = false, ['garage'] = false, ['setclothe'] = false, ['heliaccse'] = false, ['boataccse'] = false, ['bossaction'] = false, }, }
        -- UPDATE
        -- TriggerEvent('SL-Gang:SetGangs', Gangs)
        local LastRank = CountTable(Gangs[Name].grades)
        UpdateRankOfPlayersUP(Name, LastRank - 1)
        cb(Gangs[Name].grades)
    else
        cb(Gangs[Name].grades)
    end
end)

ESX.RegisterServerCallback('FMGangs:EditRank', function(source, cb, GangName, GradeNumber, GradeName, GradeLabel, salary)
    MySQL.Async.execute('UPDATE gang_grades SET label = @label, name = @name, salary = @salary WHERE gang_name = @gang_name AND grade = @grade',
        {
            ['@label'] = GradeLabel,
            ['@name'] = GradeName,
            ['@gang_name'] = GangName,
            ['@grade'] = GradeNumber,
            ['@salary'] = salary,
        }, function(result)
            Gangs[GangName].grades[tonumber(GradeNumber)].label = GradeLabel
            Gangs[GangName].grades[tonumber(GradeNumber)].name = GradeName
            Gangs[GangName].grades[tonumber(GradeNumber)].salary = salary
	        -- UPDATE
            -- TriggerEvent('SL-Gang:SetGangs', Gangs)
            cb(Gangs[GangName].grades)
        end)
end)

ESX.RegisterServerCallback('FMGangs:DeleteRank', function(source, cb, GangName, GradeNumber)
    local FinalRank = CountTable(Gangs[GangName].grades)
    if FinalRank == 1 then
        TriggerClientEvent(Config.showNotification, source, 'You Can`t Delete Last Rank')
        cb(Gangs[GangName].grades)
        return
    end
    MySQL.Async.execute('DELETE FROM gang_grades WHERE grade = @grade AND gang_name = @gang_name',
        { ['@grade'] = GradeNumber, ['@gang_name'] = GangName })
    local GradesData = Gangs[GangName].grades
    Gangs[GangName].grades = {}
    local FirstNum = 0
    for i, v in pairs(GradesData) do
        if tonumber(GradesData[i].grade) ~= tonumber(GradeNumber) then
            FirstNum = FirstNum + 1
            local ThisGrade = FirstNum
            Gangs[GangName].grades[tonumber(ThisGrade)] = {
                gang_name = GradesData[i].gang_name,
                grade = ThisGrade,
                label = GradesData[i].label,
                name = GradesData[i].name,
                clothes = GradesData[i].clothes,
                access = GradesData[i].access
            }
            MySQL.Async.execute('UPDATE gang_grades SET grade = @grade WHERE gang_name = @gang_name AND name = @name',
                {
                    ['@grade'] = ThisGrade,
                    ['@gang_name'] = GangName,
                    ['@name'] = GradesData[i].name
                }, function(result)
                    UpdateRankOfPlayers(GangName, FinalRank)
	                -- UPDATE
                    -- TriggerEvent('SL-Gang:SetGangs', Gangs)
                end)
        end
    end
    cb(Gangs[GangName].grades)
end)

ESX.RegisterServerCallback('FMGangs:EditAccess', function(source, cb, GangName, GradeNumber, accesskey, value)
    Gangs[GangName].grades[tonumber(GradeNumber)].access[accesskey] = value
    MySQL.Async.execute('UPDATE gang_grades SET access = @access WHERE gang_name = @gang_name AND grade = @grade',
        {
            ['@gang_name'] = GangName,
            ['@grade'] = GradeNumber,
            ['@access'] = json.encode(Gangs[GangName].grades[tonumber(GradeNumber)].access),
        }, function(result)
            cb(value)
        end)
end)

ESX.RegisterServerCallback('FMGangs:GetRankCloths', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local gangName = xPlayer.gang.name
    if Gangs[gangName] and Gangs[gangName].grades[xPlayer.gang.grade] then
        cb(Gangs[gangName].grades[xPlayer.gang.grade].clothes or {})
    else
        cb({})
    end
end)

ESX.RegisterServerCallback('FMGangs:GetRankClothsByRank', function(source, cb, rank)
    local xPlayer = ESX.GetPlayerFromId(source)
    local gangName = xPlayer.gang.name
    if Gangs[gangName] and Gangs[gangName].grades[tonumber(rank)] then
        cb(Gangs[gangName].grades[tonumber(rank)].clothes)
    else
        cb({})
    end
end)

ESX.RegisterServerCallback('FMGangs:SetClothRank', function(source, cb, rank, outfit, name)
    local xPlayer = ESX.GetPlayerFromId(source)
    local gangName = xPlayer.gang.name
    table.insert(Gangs[gangName].grades[tonumber(rank)].clothes, { name = name, outfit = json.encode(outfit) })
    MySQL.Async.execute('UPDATE gang_grades SET clothes = @clothes WHERE gang_name = @gang_name AND grade = @grade',
        {
            ['@clothes'] = json.encode(Gangs[gangName].grades[tonumber(rank)].clothes),
            ['@gang_name'] = gangName,
            ['@grade'] = rank,
        }, function(result)
            cb(true)
        end)
end)

ESX.RegisterServerCallback('FMGangs:SetClothRank2', function(source, cb, rank, outfit, name)
    local xPlayer = ESX.GetPlayerFromId(source)
    local gangName = xPlayer.gang.name
    for k, v in pairs(Gangs[gangName].grades[tonumber(rank)].clothes) do
        if v.name == name then
            Gangs[gangName].grades[tonumber(rank)].clothes[k] = { name = name, outfit = json.encode(outfit) }
            break
        end
    end
    MySQL.Async.execute('UPDATE gang_grades SET clothes = @clothes WHERE gang_name = @gang_name AND grade = @grade',
        {
            ['@clothes'] = json.encode(Gangs[gangName].grades[tonumber(rank)].clothes),
            ['@gang_name'] = gangName,
            ['@grade'] = rank,
        }, function(result)
            cb(true)
        end)
end)

ESX.RegisterServerCallback('FMGangs:DelClothRank', function(source, cb, rank, name)
    local xPlayer = ESX.GetPlayerFromId(source)
    local gangName = xPlayer.gang.name
    for k, v in pairs(Gangs[gangName].grades[tonumber(rank)].clothes) do
        if v.name == name then
            table.remove(Gangs[gangName].grades[tonumber(rank)].clothes, k)
            break
        end
    end
    MySQL.Async.execute('UPDATE gang_grades SET clothes = @clothes WHERE gang_name = @gang_name AND grade = @grade',
        {
            ['@clothes'] = json.encode(Gangs[gangName].grades[tonumber(rank)].clothes),
            ['@gang_name'] = gangName,
            ['@grade'] = rank,
        }, function(result)
            cb(true)
        end)
end)

ESX.RegisterServerCallback('FMGangs:DeleteGang', function(source, cb, GangName)
    if GangName then
        local GradesData = Gangs[GangName].grades
        for i = 1, #GradesData, 1 do
            MySQL.Async.execute('DELETE FROM gang_grades WHERE grade = @grade AND gang_name = @gang_name',
                { ['@grade'] = GradesData[i].grade, ['@gang_name'] = GangName })
        end
        MySQL.Async.execute('DELETE FROM gangs_data WHERE gang_name = @gang_name', { ['@gang_name'] = GangName })
        MySQL.Async.execute('DELETE FROM owned_vehicles WHERE owner = @gang_name', { ['@gang_name'] = GangName })
        MySQL.Async.execute('DELETE FROM gangs WHERE name = @name', { ['@name'] = GangName })
        MySQL.Async.execute('DELETE FROM codem_new_stash WHERE stashname LIKE @stashname',
            { ['@stashname'] = GangName .. "%" })

        local gangMembers = GetGangMembers(GangName)
        for i, v in ipairs(gangMembers) do
            local xPlayer = ESX.GetPlayerFromIdentifier(v.identifier)
            if xPlayer then
                xPlayer.setGang("nogang", 0)
            else
                MySQL.Async.execute(
                    'UPDATE users SET gang = @gang, gang_grade = @gang_grade WHERE identifier = @identifier',
                    {
                        ['@gang'] = 'nogang',
                        ['@gang_grade'] = 0,
                        ['@identifier'] = v.identifier
                    }
                )
            end
        end

        local NewGangs = {}
        for k, v in pairs(Gangs) do
            if k ~= GangName then
                NewGangs[k] = v
            end
        end
        Wait(50)
        Gangs = NewGangs
	    -- UPDATE
        TriggerEvent('SL-Gang:SetGangs', GangName)
        cb(true)
    end
end)

ESX.RegisterServerCallback('FMGangs:DisbandGang', function(source, cb, GangName)
    if GangName then
        local state = 1
        if Gangs[GangName].disband == 1 then state = 0 end
        MySQL.Async.execute('UPDATE gangs SET disband = @disband WHERE name = @gang_name',
            {
                ['@disband'] = state,
                ['@gang_name'] = GangName
            }, function(result)
                local xPlayers = ESX.GetExtendedPlayers('gang', GangName, true)
                for _, playerId in ipairs(xPlayers) do
                    TriggerClientEvent('For5M:UpdateMyGang', playerId, GangName)
                end
                Gangs[GangName].disband = state
                cb(true)
            end)
    end
end)

ESX.RegisterServerCallback('FMGangs:TeleportToGang', function(source, cb, GangName)
    if GangName and Gangs[GangName] ~= nil then
        if Gangs[GangName].boss and Gangs[GangName].boss[1] ~= nil and Gangs[GangName].boss[1].coord ~= nil then
            TriggerClientEvent('For5M:TpToCoord', source, Gangs[GangName].boss[1].coord)
        end
    end
end)

ESX.RegisterServerCallback('FMGangs:DeleteMarker', function(source, cb, GangName, Type, ActionID)
    if GangName and ActionID and Type then
        DeleteAction(GangName, ActionID, Type)
        local xPlayers = ESX.GetExtendedPlayers('gang', GangName, true)
        for _, playerId in ipairs(xPlayers) do
            TriggerClientEvent('For5M:UpdateMyGang', playerId, GangName)
        end
        cb(true)
    end
end)

function DeleteAction(GangName, ActionID, Type)
    if GangName and ActionID and Type then
        local Data = Gangs[GangName][Type]
        for i, v in pairs(Data) do
            if Data[i].code == ActionID then
                Data[i] = nil
                break
            end
        end
        MySQL.Async.execute('UPDATE gangs_data SET ' .. Type .. ' = @type WHERE gang_name = @gang_name',
            {
                ['@type'] = json.encode(Gangs[GangName][Type]),
                ['@gang_name'] = GangName
            }, function(result)
                Gangs[GangName][Type] = Data
            end)
        if Type == 'armory' then
            MySQL.Async.execute('DELETE FROM codem_new_stash WHERE stashname = @name',
                { ['@name'] = GangName .. ActionID })
        end
    end
end

ESX.RegisterServerCallback('FMGangs:EditMarker', function(source, cb, GangName, Option, Code, NewData)
    if GangName and Code and NewData then
        EditAction(GangName, Code, Option, NewData)
        local xPlayers = ESX.GetExtendedPlayers('gang', GangName, true)
        for _, playerId in ipairs(xPlayers) do
            TriggerClientEvent('For5M:UpdateMyGang', playerId, GangName)
        end
        cb(true)
    end
end)

function EditAction(GangName, ActionID, Type, NewData)
    if GangName and ActionID and Type and NewData then
        local Data = Gangs[GangName][Type]
        for i, v in pairs(Data) do
            if Data[i].code == ActionID then
                Gangs[GangName][Type][i].coord = { x = NewData.coord.x, y = NewData.coord.y, z = NewData.coord.z }
                Gangs[GangName][Type][i].heading = NewData.heading
                MySQL.Async.execute('UPDATE gangs_data SET ' .. Type .. ' = @type WHERE gang_name = @gang_name',
                    {
                        ['@type'] = json.encode(Gangs[GangName][Type]),
                        ['@gang_name'] = GangName
                    }
                )
                break
            end
        end
    end
end

ESX.RegisterServerCallback('FMGangs:UpdateOthers', function(source, cb, GangName, Type, Amount)
    if GangName and Type and Amount then
        UpdateOthers(GangName, Type, Amount, false)
        cb(true)
    end
end)

function UpdateOthers(GangName, Type, Amount, remove_or_add)
    if GangName and Type and Amount then
        if Type == 'money' then
            if remove_or_add == 'add' then
                local Data = Gangs[GangName].others[Type]
                local NewData = Data + Amount
                Gangs[GangName].others[Type] = NewData
            elseif remove_or_add == 'remove' then
                local Data = Gangs[GangName].others[Type]
                if Data >= Amount then
                    local NewData = Data - Amount
                    Gangs[GangName].others[Type] = NewData
                end
            end
        else
            Gangs[GangName].others[Type] = Amount
        end
        MySQL.Async.execute('UPDATE gangs_data SET others = @others WHERE gang_name = @gang_name',
            {
                ['@others'] = json.encode(Gangs[GangName].others),
                ['@gang_name'] = GangName
            }, function(result)
                local xPlayers = ESX.GetExtendedPlayers('gang', GangName, true)
                for _, playerId in ipairs(xPlayers) do
                    TriggerClientEvent('For5M:UpdateMyGangOthersData', playerId, GangName, Gangs[GangName].others)
                end
            end)
    end
end

function UpdateXPAndLeveL(GangName, Type, Amount)
    if GangName and Type and Amount and Gangs[GangName] then
        if Type == 'xp' then
            if Gangs[GangName].xp + Amount >= Config.GangLeveL[Gangs[GangName].level + 1] then
                Gangs[GangName].xp = Gangs[GangName].xp + Amount - Config.GangLeveL[Gangs[GangName].level + 1]
                Gangs[GangName].level = Gangs[GangName].level + 1
            else
                Gangs[GangName].xp = Gangs[GangName].xp + Amount
            end
        elseif Type == 'level' then
            Gangs[GangName].level = Gangs[GangName].level + Amount
        end
        MySQL.Async.execute('UPDATE gangs SET xp = @xp, level = @level WHERE name = @name',
            {
                ['@xp'] = Gangs[GangName].xp,
                ['@level'] = Gangs[GangName].level,
                ['@name'] = GangName
            }
        )
    end
end

ESX.RegisterServerCallback('FMGangs:UpdateGang', function(source, cb, gangname, label, expire, logo, webhook)
    if label and expire and logo then
        local DayToSecond = (expire * 86400) + os.time()
        MySQL.Async.execute(
            'UPDATE gangs SET expire = @expire, expire_day = @expire_day, label = @label, logo = @logo, webhook = @webhook WHERE name = @name',
            {
                ['@expire'] = DayToSecond,
                ['@expire_day'] = expire,
                ['@label'] = label,
                ['@logo'] = logo,
                ['@name'] = gangname,
                ['@webhook'] = webhook,
            }, function(result)
                Gangs[gangname].expire = DayToSecond
                Gangs[gangname].expire_day = expire
                Gangs[gangname].label = label
                Gangs[gangname].logo = logo
                Gangs[gangname].webhook = webhook
                cb(true)
            end)
    end
end)

ESX.RegisterServerCallback('FMGangs:AddOption', function(source, cb, GangName, Type, Data)
    if GangName and Type and Data then
        local OldData = Gangs[GangName][Type] or {}
        local newCode = CountTable(OldData) + 1

        local newEntry = {
            coord = { x = Data.coord.x, y = Data.coord.y, z = Data.coord.z },
            type = Data.type,
            code = newCode,
            marker = Data.marker,
            heading = Data.heading,
            size = Data.size,
            color = Data.color
        }

        if Type == 'blip' then
            newEntry = {
                type = Data.type,
                marker = Data.marker,
                color = Data.color,
                coord = { x = Data.coord.x, y = Data.coord.y, z = Data.coord.z },
                heading = 0,
                code = newCode
            }
        elseif Type == 'armory' then
            newEntry.armory = {}
        elseif Type == 'flag' then
            newEntry.type = 'flag'
        elseif Type == 'bots' then
            newEntry.type = 'ped'
        end

        table.insert(OldData, newEntry)

        MySQL.Async.execute('UPDATE gangs_data SET ' .. Type .. ' = @type WHERE gang_name = @gang_name',
            {
                ['@type'] = json.encode(OldData),
                ['@gang_name'] = GangName
            }, function(result)
                Gangs[GangName][Type] = OldData
                local xPlayers = ESX.GetExtendedPlayers('gang', GangName, true)
                for _, playerId in ipairs(xPlayers) do
                    TriggerClientEvent('For5M:UpdateMyGang', playerId, GangName)
                end
            end)
    end
end)

ESX.RegisterServerCallback('FMGangs:GetPanelData', function(source, cb)
    local TopGangs = {}

    for k, v in pairs(Gangs) do
        local UnixExpire = (v.expire - os.time()) / 86400
        local Az100 = 100 / v.expire_day * UnixExpire
        table.insert(TopGangs, { Name = v.name, Level = v.level, XP = v.xp, Expire = v.expire_day, ExpirationDP = Az100, logo = v.logo })
    end

    table.sort(TopGangs, function(a, b) return a.Level > b.Level end)

    local TopGangMembers = GetGangMembers(TopGangs[1].Name)
    local Members = {}
    Members['online'] = {}
    Members['offline'] = {}

    local GangData = Gangs[TopGangs[1].Name]

    local xPlayers = ESX.GetExtendedPlayers('gang', TopGangs[1].Name)
    for _, player in ipairs(xPlayers) do
        local grade = tonumber(player.gang.grade)
        local gradeData = GangData.grades[grade]
        Members['online'][player.identifier] = {
            Name = player.get('firstName') .. ' ' .. (player.get('lastName') or ''),
            Grade = gradeData and gradeData.label or 'Unknown',
            Hex = player.identifier,
            Avatar = GetAvatar(player.source)
        }
    end

    for _, member in ipairs(TopGangMembers) do
        if not Members['offline'][member.identifier] and member.gang == TopGangs[1].Name then
            local grade = tonumber(member.gang_grade)
            local gradeData = GangData.grades[grade]
            table.insert(Members['offline'], {
                Name = member.firstname .. ' ' .. (member.lastname or ''),
                Grade = gradeData and gradeData.label or 'Unknown',
                Hex = member.identifier,
                Avatar = Config.DefaultAvatar
            })
        end
    end

    cb(CountTable(Gangs), TopGangs, Members)
end)

ESX.RegisterServerCallback('FMGangs:GetOthersFromGang', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local name = xPlayer.gang.name
    if name and name ~= 'nogang' and Gangs[name] ~= nil then
        local PlayersOfGang = GetGangMembersCount(name)
        cb(Gangs[name].others, PlayersOfGang)
    else
        cb({}, 0)
    end
end)

function CountTable(tab)
    local C = 0
    for k, v in pairs(tab) do
        C = C + 1
    end
    return C
end

ESX.RegisterServerCallback('FMGangs:GetGangsData', function(source, cb)
    local GangsReturn = {}
    local Expires = {}

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then
        cb({}, {}, {}, {})
        return
    end
    for k, v in pairs(Gangs) do
        local GangsData = Gangs[k]
        local UnixExpire = (GangsData.expire - os.time()) / 86400
        local Az100 = 100 / GangsData.expire_day * UnixExpire
        GangsReturn[k] = {logo = GangsData.logo, level = GangsData.level, xp = GangsData.xp}
        Expires[k] = Az100
    end
    cb(GangsReturn, Expires)
end)

ESX.RegisterServerCallback('FMGangs:GetGangGps', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local playergang = xPlayer.gang.name
        if playergang ~= 'nogang' and Gangs[playergang] and tonumber(Gangs[playergang].others['gps']) == 1 then
            cb(true)
        else
            cb(false)
        end
    else
        cb(false)
    end
end)

ESX.RegisterServerCallback('FMGangs:GetGangAlarm', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local playergang = xPlayer.gang.name
        if playergang ~= 'nogang' and Gangs[playergang] and tonumber(Gangs[playergang].others['basealaram']) == 1 then
            cb(true)
        else
            cb(false)
        end
    else
        cb(false)
    end
end)

-- local dutyTable = {}
-- CreateThread(function()
--     while true do
--         local sendTable = {}
--         for k, v in pairs(dutyTable) do
--             local coords = GetEntityCoords(GetPlayerPed(k))
--             local tempVar = v
--             tempVar.playerId = k
--             tempVar.coords = coords
--             table.insert(sendTable, tempVar)
--         end
--         for player, kekw in pairs(dutyTable) do
--             TriggerClientEvent('For5MGBlip:receiveData', player, player, sendTable)
--         end
--         Wait(7000)
--     end
-- end)

-- RegisterNetEvent('For5MGBlip:setDuty')
-- AddEventHandler('For5MGBlip:setDuty', function(onDuty)
--     local src = source
--     if onDuty then
--         local xPlayer = ESX.GetPlayerFromId(src)
--         local playergangname = xPlayer.gang.name
--         local playergang = xPlayer.gang
--         if tonumber(Gangs[playergangname].others['gps']) == 1 then
--             dutyTable[src] = {
--                 gang = playergang.name,
--                 name = xPlayer.fullname,
--                 prefix = nil,
--             }
--         end
--     else
--         if dutyTable[src] then
--             dutyTable[src] = nil
--             for k, v in pairs(dutyTable) do
--                 TriggerClientEvent('For5MGBlip:removeUser', k, src)
--             end
--         end
--     end
-- end)


-- AddEventHandler('playerDropped', function(reason)
--     local src = source
--     if dutyTable[src] then
--         dutyTable[src] = nil
--         for k, v in pairs(dutyTable) do
--             TriggerClientEvent('For5MGBlip:removeUser', k, src)
--         end
--     end
-- end)


local PlayersOGInventory = {}
ESX.RegisterServerCallback('For5M:OpenInventory', function(source, cb, code)
    PlayersOGInventory[source] = code
    local playergang           = ESX.GetPlayerFromId(source).gang.name
    local armory, key          = GetArmoryByCode(playergang, code)
    local xPlayer              = ESX.GetPlayerFromId(source)
    if not Gangs[playergang].grades[xPlayer.gang.grade].access['takeitem'] then
        return TriggerClientEvent(
            Config.showNotification, source, 'You Dont Have Access To Inventory')
    end
    if key == 0 then return cb(false) end
    TriggerClientEvent('codem-inventory:openstash', source, playergang .. code, 1000, 5000000, ESX.GetPlayerFromId(source).gang.label)
    cb(true)
end)

GetRandomString = function()
    local characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
    local randomString = ""
    for i = 1, 11 do
        local randomIndex = math.random(1, #characters)
        local randomChar = characters:sub(randomIndex, randomIndex)
        randomString = randomString .. randomChar
    end
    return randomString
end

RegisterNetEvent('For5M:itemPacks')
AddEventHandler('For5M:itemPacks', function(gang, packName)
    local stashItems      = exports['s_inventory']:GetStashItems(gang)
    local itemlist        = exports['s_inventory']:GetItemList()
    local DurabilityItems = exports['s_inventory']:DurabilityItems()

    local slot            = 1
    for k, v in pairs(stashItems) do
        local s = tonumber(v.slot)
        if s and s >= slot then
            slot = s + 1
        end
    end

    for packItem, packData in pairs(Config.Packs[packName]) do
        local itemInfo = itemlist[packItem] or {}
        local info = {}

        if DurabilityItems[packItem] then
            local configData = DurabilityItems[packItem]
            info.quality     = 100
            info.maxrepair   = configData.maxrepair or 1
            info.repair      = 0
            info.durability  = configData.durability or 100
            info.decay       = configData.decay
            if configData.decay == 'time' then
                info.lastuse = os.time()
            end
        end

        if type(packData) == "table" and packData.Count then
            for i = 1, packData.Count do
                stashItems[tostring(slot)] = {
                    label       = itemInfo.label or packItem,
                    info        = {
                        ammo = packData.ammo,
                        attachments = {},
                        tint = 0,
                        series = GetRandomString(),
                        quality = info.quality or 100,
                        maxrepair = info.maxrepair or 1,
                        repair = info.repair or 0,
                        durability = info.durability or 100,
                        decay = info.decay,
                        lastuse = info.lastuse
                    },
                    unique      = true,
                    type        = "weapon",
                    name        = packItem,
                    slot        = tostring(slot),
                    amount      = 1,
                    description = itemInfo.description,
                    shouldClose = itemInfo.shouldClose,
                    image       = itemInfo.image,
                    weight      = itemInfo.weight,
                    useable     = itemInfo.useable,
                }
                slot = slot + 1
            end
        else
            stashItems[tostring(slot)] = {
                label       = itemInfo.label,
                info        = itemInfo.info or {},
                unique      = itemInfo.unique,
                weight      = itemInfo.weight,
                type        = itemInfo.type,
                description = itemInfo.description,
                shouldClose = itemInfo.shouldClose,
                image       = itemInfo.image,
                name        = packItem,
                slot        = tostring(slot),
                amount      = packData,
                useable     = itemInfo.useable
            }

            slot = slot + 1
        end
    end

    exports['s_inventory']:UpdateStash(gang, stashItems)
end)



function GetArmoryByCode(playergang, code)
    local key = 0
    if not Gangs[playergang] or not Gangs[playergang]['armory'] then return {}, 0 end
    for k, v in pairs(Gangs[playergang]['armory']) do
        if v.code == code then
            key = k
        end
    end
    if key > 0 then
        return Gangs[playergang]['armory'][key], key
    end
end

ESX.RegisterServerCallback('FMGangs:MyGangLevel', function(source, cb)
    local playergang = ESX.GetPlayerFromId(source).gang.name
    if Gangs[playergang] ~= nil then
        cb(Gangs[playergang].level, Gangs[playergang].xp)
    else
        cb(0)
    end
end)
ESX.RegisterServerCallback('FMGangs:GetRankAccess', function(source, cb)
    local playergang = ESX.GetPlayerFromId(source).gang.name
    local GradeNumber = ESX.GetPlayerFromId(source).gang.grade
    if Gangs[playergang] ~= nil then
        cb(Gangs[playergang].grades[tonumber(GradeNumber)].access)
    else
        cb({})
    end
end)
ESX.RegisterServerCallback('FMGangs:GetPlayerData', function(source, cb)
    local player = ESX.GetPlayerFromId(source)
    cb(player, GetAvatar(source))
end)
exports("GetMoneyOfGang", function(playergang)
    if Gangs[playergang] ~= nil then
        return Gangs[playergang].others.money
    else
        return 0
    end
end)
exports("AddGangMoney", function(playergang, Amount)
    if Gangs[playergang] ~= nil then
        UpdateOthers(playergang, 'money', Amount, 'add')
        return true
    else
        return false
    end
end)
exports("RemoveGangMoney", function(playergang, Amount)
    if Gangs[playergang] ~= nil then
        if Gangs[playergang].others.money >= Amount then
            UpdateOthers(playergang, 'money', Amount, 'remove')
            return true
        else
            return false
        end
    else
        return false
    end
end)

-- function GangPayCheck()
--     local xPlayers = ESX.GetPlayers()
--     for i = 1, #xPlayers, 1 do
--         local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
--         local gang    = xPlayer.gang.name

--         if gang ~= 'nogang' and Gangs[gang] ~= nil then
--             local BossMoney = Gangs[gang].others.money
--             local gsalary   = Gangs[gang].grades[xPlayer.gang.grade].salary
--             if gsalary and type(gsalary) == 'number' and tonumber(gsalary) and BossMoney >= gsalary then
--                 xPlayer.addBank(gsalary)
--                 UpdateOthers(gang, 'money', gsalary, 'remove')
--                 TriggerClientEvent(Config.showAdvancedNotification, xPlayer.source, '~h~Gang House',
--                     '~h~Payame Daryafte Hoghogh', '~h~Mablaqe Daryafti: ' .. gsalary, 'CHAR_MP_DETONATEPHONE', 9)
--             end
--         end
--     end
-- end

-- CreateThread(function()
--     Wait(3000)
--     UpdatePayCheck()
-- end)
-- function UpdatePayCheck()
--     SetTimeout(Config.TimeToPay * 60000, function()
--         GangPayCheck()
--         UpdatePayCheck()
--     end)
-- end

function UpdateRankOfPlayers(GangName, FinalRank)
    for i, v in pairs(Members) do
        if Members[i].gang == GangName then
            local xPlayer = ESX.GetPlayerFromIdentifier(Members[i].identifier)
            if xPlayer then
                if xPlayer.gang.grade == FinalRank then
                    xPlayer.setGang(GangName, FinalRank - 1)
                end
            else
                MySQL.Async.execute(
                    'UPDATE users SET gang_grade = @gang_grade WHERE identifier = @identifier AND gang = @gang  AND gang_grade = @gang_gradef  ',
                    {
                        ['@gang'] = GangName,
                        ['@gang_gradef'] = FinalRank,
                        ['@gang_grade'] = FinalRank - 1,
                        ['@identifier'] = Members[i].identifier
                    }, function(result)

                    end)
            end
        end
    end
end

function UpdateRankOfPlayersUP(GangName, FinalRank)
    for i, v in pairs(Members) do
        if Members[i].gang == GangName then
            local xPlayer = ESX.GetPlayerFromIdentifier(Members[i].identifier)
            if xPlayer then
                if xPlayer.gang.grade == FinalRank then
                    xPlayer.setGang(GangName, FinalRank + 1)
                end
            else
                MySQL.Async.execute(
                    'UPDATE users SET gang_grade = @gang_grade WHERE identifier = @identifier AND gang = @gang  AND gang_grade = @gang_gradef  ',
                    {
                        ['@gang'] = GangName,
                        ['@gang_gradef'] = FinalRank,
                        ['@gang_grade'] = FinalRank + 1,
                        ['@identifier'] = Members[i].identifier
                    }, function(result)

                    end)
            end
        end
    end
end

exports("RemovePlayerFromGang", function(identifier)
    GangsMemberList[identifier] = nil
end)