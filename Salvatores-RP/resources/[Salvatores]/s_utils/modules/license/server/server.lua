ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

function AddLicense(target, type, cb)
    local xPlayer = ESX.GetPlayerFromId(target)
    if xPlayer then
        MySQL.Async.execute('INSERT INTO user_licenses (type, owner) VALUES (@type, @owner)', {
            ['@type']  = type,
            ['@owner'] = xPlayer.identifier
        }, function(rowsChanged)
            if cb ~= nil then
                cb()
            end
        end)
    end
end

function RemoveLicense(target, type, cb)
    local xPlayer = ESX.GetPlayerFromId(target)
    if xPlayer then
        MySQL.Async.execute('DELETE FROM user_licenses WHERE type = @type AND owner = @owner', {
            ['@type']  = type,
            ['@owner'] = xPlayer.identifier
        }, function(rowsChanged)
            if cb ~= nil then
                cb()
            end
        end)
    end
end

function GetLicense(type, cb)
    MySQL.Async.fetchAll('SELECT * FROM licenses WHERE type = @type', {
        ['@type'] = type
    }, function(result)
        local data = {
            type  = type,
            label = result[1].label
        }

        cb(data)
    end)
end

function GetLicenses(target, cb)
    local xPlayer = ESX.GetPlayerFromId(target)
    if xPlayer then
        MySQL.Async.fetchAll('SELECT * FROM user_licenses WHERE owner = @owner', {
            ['@owner'] = xPlayer.identifier
        }, function(result)
            local licenses   = {}
            local asyncTasks = {}

            for i = 1, #result, 1 do
                local scope = function(type)
                    table.insert(asyncTasks, function(cb)
                        MySQL.Async.fetchAll('SELECT * FROM licenses WHERE type = @type', {
                            ['@type'] = type
                        }, function(result2)
                            local iLabel = "NULL"
                            if result2[1] and result2[1].label then
                                iLabel = result2[1].label
                            end

                            table.insert(licenses, {
                                type  = type,
                                label = iLabel
                            })

                            cb()
                        end)
                    end)
                end
                scope(result[i].type)
            end

            Async.parallel(asyncTasks, function(results)
                cb(licenses)
            end)
        end)
    end
end

function CheckLicense(target, type, cb)
    local xPlayer = ESX.GetPlayerFromId(target)
    if xPlayer then
        MySQL.Async.fetchAll('SELECT COUNT(*) as count FROM user_licenses WHERE type = @type AND owner = @owner', {
            ['@type']  = type,
            ['@owner'] = xPlayer.identifier
        }, function(result)
            if tonumber(result[1].count) > 0 then
                cb(true)
            else
                cb(false)
            end
        end)
    end
end

function GetLicensesList(cb)
    MySQL.Async.fetchAll('SELECT * FROM licenses', {
        ['@type'] = type
    }, function(result)
        local licenses = {}

        for i = 1, #result, 1 do
            table.insert(licenses, {
                type  = result[i].type,
                label = result[i].label
            })
        end

        cb(licenses)
    end)
end

RegisterNetEvent('esx_license:addLicense')
AddEventHandler('esx_license:addLicense', function(target, type, cb)
    AddLicense(target, type, cb)
end)

RegisterNetEvent('esx_license:removeLicense')
AddEventHandler('esx_license:removeLicense', function(target, type, cb)
    RemoveLicense(target, type, cb)
end)

AddEventHandler('esx_license:getLicense', function(type, cb)
    GetLicense(type, cb)
end)

AddEventHandler('esx_license:getLicenses', function(target, cb)
    GetLicenses(target, cb)
end)

AddEventHandler('esx_license:checkLicense', function(target, type, cb)
    CheckLicense(target, type, cb)
end)

AddEventHandler('esx_license:getLicensesList', function(cb)
    GetLicensesList(cb)
end)

ESX.RegisterServerCallback('esx_license:getLicense', function(source, cb, type)
    GetLicense(type, cb)
end)

ESX.RegisterServerCallback('esx_license:getLicenses', function(source, cb, target)
    GetLicenses(target, cb)
end)

ESX.RegisterServerCallback('esx_license:checkLicense', function(source, cb, target, type)
    CheckLicense(target, type, cb)
end)

ESX.RegisterServerCallback('esx_license:getLicensesList', function(source, cb)
    GetLicensesList(cb)
end)

RegisterCommand("license", function(source, args, user)
    local xPlayer = ESX.GetPlayerFromId(source)
    local action = args[1]
    local targetId = tonumber(args[2])
    local licenseType = args[3]
    if targetId and licenseType and action and (action == "add" or action == "remove") then
        local target = ESX.GetPlayerFromId(targetId)
        if target then
            local licenseInfo = licenseConfig.licenses[licenseType]
            if licenseInfo then
                local hasAccess = false
                if action == "add" then
                    if licenseInfo.addAccess and licenseInfo.addAccess[xPlayer.job.name] then
                        hasAccess = true
                    end
                elseif action == "remove" then
                    if licenseInfo.removeAccess and licenseInfo.removeAccess[xPlayer.job.name] then
                        hasAccess = true
                    end
                end
                if hasAccess then
                    local label = licenseInfo.label
                    TriggerEvent('esx_license:checkLicense', target.source, licenseType, function(hasLicense)
                        if action == "add" then
                            if hasLicense then
                                TriggerClientEvent('chatMessage', source, "[LICENSE]", { 255, 0, 0 },
                                    "^2" .. target.fullname .. " ^0Dar Hale Hazer License " .. label .. " Darad")
                            else
                                TriggerEvent('esx_license:addLicense', target.source, licenseType)
                                TriggerClientEvent('chatMessage', source, "[LICENSE]", { 255, 0, 0 },
                                    " ^0Shoma Be ^2" .. target.fullname .. "^0 License " .. label .. " Ra Dadid")
                                TriggerClientEvent('chatMessage', target.source, "[LICENSE]", { 255, 0, 0 },
                                    " ^0Shoma License " .. label .. " Daryaft Kardid")
                            end
                        elseif action == "remove" then
                            if not hasLicense then
                                TriggerClientEvent('chatMessage', source, "[LICENSE]", { 255, 0, 0 },
                                    "^2" .. target.fullname .. "^0 License " .. label .. " Nadard")
                            else
                                TriggerEvent('esx_license:removeLicense', target.source, licenseType)
                                TriggerClientEvent('chatMessage', source, "[LICENSE]", { 255, 0, 0 },
                                    " ^0Shoma License ^2" ..
                                    label .. "^0 Ra Az ^1" .. target.fullname .. " ^0Delete Kardid")
                                TriggerClientEvent('chatMessage', target.source, "[LICENSE]", { 255, 0, 0 },
                                    " ^0 License " .. label .. " Shoma ^1Delete ^0Shod")
                            end
                        end
                    end)
                else
                    TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
                        "Shoma Dastresi Kafi Braye Add In License Ra Nadarid")
                end
            else
                TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Type License Vojud Nadard")
            end
        else
            TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 }, "Player Mored Nazar Vojud Nadard")
        end
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/license [add/remove] id type)" } })
    end
end, false)
