local successCb
local failCb
local resultReceived = false
local isRunning = false



RegisterNUICallback('callback', function(data, cb)
    SetNuiFocus(false, false)
    resultReceived = true
    isRunning = false
    if data.success then
        -- print('success')
        successCb()
    else
        -- print('fail')
        failCb()
    end
    cb('ok')
end)







exports('priorminigame', function(time, rounds, color, text, success, fail)
    -- time = Time in seconds (whatever, smaller numbers makes it faster)

    -- rounds = How much rounds for win. (between 1-9)

    -- color = Progerssbar color

    -- text = Text to show. (Please keep it 2 words , 4 max)

    if not isRunning then
        resultReceived = false

        isRunning = true

        successCb = success
        
        failCb = fail
        SetNuiFocus(true, false)
        SendNUIMessage({
            action = "startGame",
            time = time,
            rounds = rounds,
            color = color,
            text = text,
        })
    end
end)
