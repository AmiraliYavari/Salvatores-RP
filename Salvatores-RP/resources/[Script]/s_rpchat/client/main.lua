ESX = exports['essentialmode']:getSharedObject()
Citizen.CreateThread(function()
    while not ESX do
        Wait(5000)
    end
    PlayerData = ESX.GetPlayerData()
end)

local mainCD = false
function cdStuff()
    mainCD = true
    Citizen.SetTimeout(10000, function()
        mainCD = false
    end)
end

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    PlayerData.job = job
end)

RegisterCommand('mp', function(source, args)
    local players = ESX.Game.GetPlayersToSend(100)
    if ESX.GetPlayerData().IsDead then
        return ESX.chatMessage('Shoma Nmitavanid Vaghti Dead Hastid Az Commnad Estefade Konid')
    end
    if PlayerData.job.name == "police" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
    elseif PlayerData.job.name == "sheriff" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand2', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
    elseif PlayerData.job.name == "ambulance" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand3', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
    elseif PlayerData.job.name == "fbi" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand4', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
        -- mechanic
    elseif PlayerData.job.name == "mechanic" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand5', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
    elseif PlayerData.job.name == "mt" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand6', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
    elseif PlayerData.job.name == "justice" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand7', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
    elseif PlayerData.job.name == "army" then
        if mainCD then return ESX.ShowNotification('Spam Nakonid') end
        cdStuff()
        if args[1] then
            ESX.TriggerServerEvent('mpCommand8', table.concat(args, " "), players)
        else
            ESX.ShowNotification('Shoma Hadeaghal Bayad Yek Kalame Type Konid')
        end
    end
end, false)


RegisterNetEvent('sendProximityMessageShout')
AddEventHandler('sendProximityMessageShout', function(id, name, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template =
        '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 25, 0, 0.4); border-radius: 3px;"><i class="fas fa-globe"></i> <b>{0} Faryad Mizane:</b>  {1}</div>',
        args = { name .. '(' .. id .. ')', message }
    })
end)


RegisterNetEvent('sendProximityMessageOOC')
AddEventHandler('sendProximityMessageOOC', function(id, name, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    print(message)
    TriggerEvent('chatMessage', 'OOC | (' .. id .. ') ' .. name, { 205, 205, 205 }, message)
end)

RegisterNetEvent('sendProximityMessageMP')
AddEventHandler('sendProximityMessageMP', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(0, 25, 255, 0.6); border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu Police({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageMP2')
AddEventHandler('sendProximityMessageMP2', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(245, 217, 94, 0.6); border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu Sheriff({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageMP3')
AddEventHandler('sendProximityMessageMP3', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(0, 153, 150, 0.6); border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu Ambulance({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageMP4')
AddEventHandler('sendProximityMessageMP4', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(0, 0, 0, 0.7);color:white; border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu FBI({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageMP5')
AddEventHandler('sendProximityMessageMP5', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(220, 120, 0, 0.7);color:white; border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu Mechanic({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageMP6')
AddEventHandler('sendProximityMessageMP6', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(76, 56, 255, 0.6); border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu Metropolitan({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageMP7')
AddEventHandler('sendProximityMessageMP7', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(255, 255, 255, 0.6); border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu Justice({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageMP8')
AddEventHandler('sendProximityMessageMP8', function(id, message)
    if not ESX then return end
    if not ESX.Game.PlayerExist(id) then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(167, 245, 94, 0.6); border-radius: 3px;"><i class="fas fa-globe"></i> <b>Bolandgu Army({0}):</b> {1}</div>',
        args = { id, message }
    })
end)

RegisterNetEvent('sendProximityMessageDep')
AddEventHandler('sendProximityMessageDep', function(job, name, message)
    if not ESX then return end
    TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(0, 66, 128, 0.555); border-radius: 3px; color: white; font-weight: bold;">' ..'[ Department | {0} ] {1} :<br> {2}</div>',
        args = { job, name, message }
    })
end)

RegisterCommand('ooc', function(source, args, user)
    if mainCD then return ESX.ShowNotification('Spam Nakonid') end
    cdStuff()
    if args[1] == nil then return end
    local text = table.concat(args, " ")
    ESX.TriggerServerEvent('rpchat:ooc', text, ESX.Game.GetPlayersToSend(30))
end, false)

RegisterCommand('s', function(source, args, user)
    if ESX.GetPlayerData().IsDead then
        return ESX.chatMessage('Shoma Nmitavanid Vaghti Dead Hastid Az Commnad Estefade Konid')
    end
    if mainCD then return ESX.ShowNotification('Spam Nakonid') end
    cdStuff()
    if args[1] == nil then return end
    local text = table.concat(args, " ")
    ESX.TriggerServerEvent('rpchat:s', text, ESX.Game.GetPlayersToSend(100))
end, false)

RegisterCommand('flist', function(source)
    if not ESX.checkCooldown('cmdflist', 10000) then return ESX.ShowNotification('Spam Nakonid') end
    if ESX.jobs2[PlayerData.job.name] or ESX.BasicJobs[PlayerData.job.name] then
        ESX.TriggerServerCallback('rpchat:GetJob', function(a, info)
            if a then
                local elements = {}
                for _, v in pairs(info) do
                    if not v.job.name:find("^off") then
                        table.insert(elements, { label = v.fullname .. "(" .. v.source .. ") | On-Duty" })
                    else
                        table.insert(elements, { label = v.fullname .. "(" .. v.source .. ") | Off-Duty" })
                    end
                end
                ESX.UI.Menu.CloseAll()
                ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'flist_cmd', {
                    title    = 'Afrade Online Job',
                    align    = 'center',
                    elements = elements
                }, function(data2, menu2)
                end,
                function(data2, menu2)
                    menu2.close()
                end)
            end
        end)
    end
end)

RegisterCommand('glist', function(source)
    if not ESX.checkCooldown('cmdglist', 10000) then return ESX.ShowNotification('Spam Nakonid') end
    ESX.TriggerServerCallback('rpchat:GetGang', function(a, info)
        if a then
            local elements = {}
            for _, v in pairs(info) do
                table.insert(elements, { label = v.fullname .. "(" .. v.source .. ")" })
            end
            ESX.UI.Menu.CloseAll()
            ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'glist_cmd', {
                title    = 'Afrade Online Gang',
                align    = 'center',
                elements = elements
            }, function(data2, menu2)
            end,
            function(data2, menu2)
                menu2.close()
            end)
        end
    end)
end)

Citizen.CreateThread(function()
    TriggerEvent('chat:addSuggestion', '/ooc', 'OOC', {
        { name = "Text", help = "Text" }
    })
    TriggerEvent('chat:addSuggestion', '/s', 'Faryad zadan', {
        { name = "Text", help = "Text" }
    })
    TriggerEvent('chat:addSuggestion', '/flist', 'List a\'azaye Job')
    TriggerEvent('chat:addSuggestion', '/glist', 'List a\'azaye Gang')
end)