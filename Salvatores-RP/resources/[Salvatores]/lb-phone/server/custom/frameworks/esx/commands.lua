if Config.Framework ~= "esx" then
    return
end

while not ESX do
    Wait(500)
    debugprint("Commands: Waiting for ESX to load")
end

-- if not ESX.RegisterCommand then
--     infoprint("warning", "ESX.RegisterCommand not found, admin commands not registered. If you wish to use commands, update your ESX. The phone will still work. Do not ask us for help about this.")
--     return
-- end

TriggerEvent('es:addAdminCommand', 'toggleverified', 17, function(source, args)
    local app = args[1] and args[1]:lower()
    local username = args[2]
    local verified = tonumber(args[3])


    local allowedApps = {
        ["twitter"] = true,
        ["instagram"] = true,
        ["tiktok"] = true,
        ["birdy"] = true,
        ["trendy"] = true,
        ["instapic"] = true
    }

    if not allowedApps[app] then
        return showError("No such app " .. tostring(app))
    end

    if not username then
        return showError("No username provided")
    end

    if verified ~= 1 and verified ~= 0 then
        return showError("Verified must be 1 or 0")
    end

    ToggleVerified(app, username, verified == 1)
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, {
    help = "Toggle verified for a user profile",
    params = {
        { name = "app",      help = "The app: trendy, instapic, twitter, instagram, tiktok or birdy" },
        { name = "username", help = "The profile username" },
        { name = "verified", help = "The verified state, 1 or 0" },
    }
})

TriggerEvent('es:addAdminCommand', 'changepassword', 10, function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    local app = args[1] and args[1]:lower()
    local username = args[2]
    local password = args[3]


    local allowedApps = {
        -- old app names
        ["twitter"] = true,
        ["instagram"] = true,
        ["tiktok"] = true,

        ["birdy"] = true,
        ["trendy"] = true,
        ["instapic"] = true,
        ["mail"] = true,
        ["darkchat"] = true
    }

    if not allowedApps[app] then
        return TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', "No such app " .. tostring(app) } })
    elseif not username then
        return TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'No username provided' } })
    elseif not password then
        return TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'No password provided' } })
    end

    if not ChangePassword(app, username, password) then
        return TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Failed to change password' } })
    end

    TriggerClientEvent("chat:addMessage", xPlayer.source, {
        color = { 0, 255, 0 },
        args = { "Success", "Password changed for " .. username }
    })
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, {
    help = "Change a user's password",
    params = {
        { name = "app",      help = "Trendy, instapic, birdy, mail or darkchat" },
        { name = "username", help = "The username/address" },
        { name = "password", help = "The new password" },
    }
})

TriggerEvent('es:addAdminCommand', 'resetphonesecurity', 10, function(source, args)
    local id = args[1] and tonumber(args[1])
    local phoneNumber = exports['lb-phone']:GetEquippedPhoneNumber(id)
    if phoneNumber then
        ResetSecurity(phoneNumber)
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', "No phone number found for player " .. id } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, {
    help = "Reset a user's phone security (pin code, face unlock)",
    params = {
        { name = "id", help = "The player id (source)" },
    }
})

TriggerEvent('es:addAdminCommand', 'getpin', 1, function(source, args)
    local id = args[1] and tonumber(args[1])
    local phoneNumber = exports['lb-phone']:GetEquippedPhoneNumber(id)
    if phoneNumber then
        local pin = GetPin(phoneNumber)
        if pin then
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', "Pin Player Morod Nazar : " .. pin } })
        else
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', "Pin Player Morod Nazar Peyda Nashod"  } })
        end
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', "No phone number found for player " .. id } })
    end
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
end, {
    help = "GetPin Player",
    params = {
        { name = "id", help = "The player id (source)" },
    }
})
