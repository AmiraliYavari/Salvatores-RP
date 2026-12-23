if Config.Dispatch ~= 'origen_police' then
    return
end

function DispatchAlertClient(property, type)
    local coords = nil
    if property.type == 'mlo' then
        coords = vector3(property.metadata.menu.x, property.metadata.menu.y, property.metadata.menu.z)
    else
        coords = vector3(property.metadata.enter.x, property.metadata.enter.y, property.metadata.enter.z)
    end

    if not coords then
        return
    end

    -- Get alert message based on type
    local message = TRANSLATE('notify.lockpick:alarm_' .. type)
    local title = "459 - Burglary"
    local code = "10-31"
    
    -- Determine alert type and details
    if type == "triggered" then
        title = "🚨 Burglary Alarm"
        code = "10-31"
    elseif type == "stopped" then
        title = "✅ Alarm Stopped"
        code = "10-22"
    end

    -- Send alert to origen_police dispatch
    TriggerEvent('origen_police:client:AddDispatchAlert', {
        type = 'burglary',
        code = code,
        title = title,
        message = message,
        coords = coords,
        street = property.address or "Unknown Location",
        sprite = 480,
        color = 1,
        scale = 1.0,
        flash = type == "triggered",
        blipTime = 5 * 60 * 1000, -- 5 minutes
        priority = 2,
        jobs = Config.Alarm.AlarmJobs or {'police'},
        data = {
            property_id = property.id,
            property_address = property.address,
            property_type = property.type,
            alarm_type = type
        }
    })
end
