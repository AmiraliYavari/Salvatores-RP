local function checkAlphanumeric(str)
    return (string.match(str, "%W"))
end

local function checkForNumbers(str)
    return (string.match(str, "%d"))
end

local function checkNameFormat(name)
    if not checkAlphanumeric(name) then
        if not checkForNumbers(name) then
            local stringLength = string.len(name)
            if stringLength > 0 and stringLength < 20 then
                return true
            else
                return false
            end
        else
            return false
        end
    else
        return false
    end
end

local function formatName(name)
    local loweredName = string.lower(name)
    local formattedName = loweredName:gsub("^%l", string.upper)
    return formattedName
end

RegisterNetEvent('justice:ChangeName')
AddEventHandler('justice:ChangeName', function(token, firstName, lastName)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        if xPlayer.money >= Shared.justice.Bot.NamePrice then
            firstName = formatName(firstName)
            lastName = formatName(lastName)
            if not checkNameFormat(firstName) then
                return TriggerClientEvent('esx:showNotification', source, 'Invalid Format Of First Name')
            end
            if not checkNameFormat(lastName) then
                return TriggerClientEvent('esx:showNotification', source, 'Invalid Format Of Last Name')
            end
            xPlayer.removeMoney(Shared.justice.Bot.NamePrice)
            MySQL.update('UPDATE users SET firstname = ?, lastname = ? WHERE identifier = ?',
                { firstName, lastName, xPlayer.identifier }, function(rows)
                    if rows > 0 then
                        xPlayer.set("firstName", firstName)
                        xPlayer.set("lastName", lastName)
                        xPlayer.set("fullname", firstName .. ' ' .. lastName)
                        TriggerClientEvent('esx:newName', source, firstName, lastName)
                        TriggerClientEvent('esx:showNotification', source, 'Name Shoma Ba Movafaghiyat Change Shod')
                    else
                        xPlayer.addMoney(Shared.justice.Bot.NamePrice)
                        TriggerClientEvent('esx:showNotification', source, 'Error To Change Name')
                    end
                end)
        else
            TriggerClientEvent('esx:showNotification', source, 'Shoma Poul Kafi Nadarid')
        end
    end
end)

RegisterNetEvent('justice:ChangeName2')
AddEventHandler('justice:ChangeName2', function(token, target, firstName, lastName)
    if not ESX.isValidToken(token) then return end
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(target)
    if xPlayer and xTarget then
        if xPlayer.job.name == 'justice' and xPlayer.job.grade >= 5 then
            firstName = formatName(firstName)
            lastName = formatName(lastName)
            if not checkNameFormat(firstName) then
                return TriggerClientEvent('esx:showNotification', src, 'Invalid Format Of First Name')
            end
            if not checkNameFormat(lastName) then
                return TriggerClientEvent('esx:showNotification', src, 'Invalid Format Of Last Name')
            end
            local newName = firstName .. ' ' .. lastName
            ESX.TriggerClientCallback(target, "justice:askcahngename", function(is)
                if is then
                    MySQL.update('UPDATE users SET firstname = ?, lastname = ? WHERE identifier = ?',
                        { firstName, lastName, xTarget.identifier }, function(rows)
                            if rows > 0 then
                                xTarget.set("firstName", firstName)
                                xTarget.set("lastName", lastName)
                                xTarget.set("fullname", newName)
                                TriggerClientEvent('esx:newName', target, firstName, lastName)
                                TriggerClientEvent('esx:showNotification', src, 'Name Ba Movafaghiyat Change Shod')
                            else
                                TriggerClientEvent('esx:showNotification', src, 'Error To Change Name')
                            end
                        end)
                else
                    TriggerClientEvent('esx:showNotification', src, 'Dakhast Chnage Name Rad Shod')
                end
            end, newName)
        end
    end
end)

RegisterNetEvent('justice:BuyLicense')
AddEventHandler('justice:BuyLicense', function(token, licenseType)
    if not ESX.isValidToken(token) then return end
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        if xPlayer.money >= Shared.justice.Bot.NamePrice then
            if licenseType == 'id_card' then
                xPlayer.addInventoryItem('id_card', 1)
                TriggerClientEvent('esx:showNotification', source, 'ID Card Daryaft Kardid')
                xPlayer.removeMoney(Shared.justice.Bot.NamePrice)
            end
        else
            TriggerClientEvent('esx:showNotification', source, 'Shoma Poul Kafi Nadarid')
        end
    end
end)
