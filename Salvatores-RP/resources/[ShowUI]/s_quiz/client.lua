ESX = exports['essentialmode']:getSharedObject()
local isShowMenu = false


---@param Profile table
---@param Questions table
function OpenMenu(Profile, Questions)
    if not Profile then return end
    SendNUIMessage({
        app = 's_quiz',
        method = 'open',
        data = {
            profile = Profile,
            quiz = Questions
        }
    })
    SetNuiFocus(true, true)
end

function CloseMenu()
    SendNUIMessage({
        app = 's_quiz',
        method = 'close'
    })
    SetNuiFocus(false, false)
end

RegisterNUICallback('close', function(data, cb)
    SetNuiFocus(false, false)
    cb()
end)


RegisterNUICallback('onFinish', function(data, cb)
    SetNuiFocus(false, false)
    isShowMenu = false
    TriggerServerEvent("s_quiz:finishQuiz", data)

    cb()
end)

RegisterNetEvent("s_quiz:showMenu")
AddEventHandler("s_quiz:showMenu", function(p, q)
    OpenMenu(p, q)
    isShowMenu = true
end)

RegisterNetEvent("s_quiz:hideMenu")
AddEventHandler("s_quiz:hideMenu", function()
    CloseMenu()
    isShowMenu = false
end)
