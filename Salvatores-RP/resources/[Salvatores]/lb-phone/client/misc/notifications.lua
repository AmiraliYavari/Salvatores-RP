local notifications = {}

local function getNotifications()
    local list = AwaitCallback("getNotifications")

    for i = 1, #list do
        local notif = list[i]

        if notif.content == nil then
            notif.content = notif.title
            notif.title = nil
        end

        if notif.custom_data then
            local data = json.decode(notif.custom_data)

            if data.buttons then
                notif.actions = data.buttons
                notifications[notif.id] = notif
            end

            notif.custom_data = nil
        end
    end

    return list
end

local function deleteNotification(id)
    if not id then
        return true
    end

    notifications[id] = nil

    if type(id) == "string" and id:find("client%-notification%-") then
        return true
    end

    if type(id) ~= "number" then
        return true
    end

    return AwaitCallback("deleteNotification", id)
end

local function clearNotifications(app)
    local success = AwaitCallback("clearNotifications", app)
    if not success then
        return false
    end

    for id, notif in pairs(notifications) do
        if notif.app == app then
            notifications[id] = nil
        end
    end

    return true
end

local function handleButton(notificationId, buttonIndex)
    local notif = notifications[notificationId]
    local actions = notif and notif.actions

    if not actions then
        debugprint("No buttons found for notification", notificationId, notifications)
        return false
    end

    local button = actions[buttonIndex]
    if not button then
        debugprint("Button not found for notification", notificationId, buttonIndex)
        return false
    end

    if button.event then
        if button.server then
            TriggerServerEvent(button.event, button.data)
        else
            TriggerEvent(button.event, button.data)
        end
    end

    if button.remove then
        SendReactMessage("removeNotification", notificationId)
        notifications[notificationId] = nil
    end

    if type(notificationId) == "number" then
        AwaitCallback("deleteNotification", notificationId)
    end

    return true
end

RegisterNUICallback("Notifications", function(data, cb)
    local action = data.action or ""
    debugprint("Notifications:" .. action)

    if action == "getNotifications" then
        return cb(getNotifications())
    end

    if action == "deleteNotification" and data.id ~= nil then
        return cb(deleteNotification(data.id))
    end

    if action == "clearNotifications" then
        return cb(clearNotifications(data.app))
    end

    if action == "button" then
        local index = (data.buttonId or 0) + 1
        return cb(handleButton(data.id, index))
    end
end)

RegisterNetEvent("phone:sendNotification", function(data)
    if not HasPhoneItem(currentPhone) or phoneDisabled then
        debugprint("no phone, not showing notification")
        return
    end

    if not data.id then
        data.id = "client-notification-" .. math.random()
    end

    if data.content == nil then
        data.content = data.title
        data.title = nil
    end

    if data.customData and data.customData.buttons then
        data.actions = data.customData.buttons
        notifications[data.id] = data
        data.customData = nil
    end

    SendReactMessage("newNotification", data)

    if not phoneOpen and Config.NotificationsUpdateZIndex and SetNuiZindex then
        SetNuiZindex(99)
    end
end)

exports("SendNotification", function(data)
    data.id = "client-notification-" .. math.random()
    TriggerEvent("phone:sendNotification", data)
end)

exports("DeleteNotification", deleteNotification)
