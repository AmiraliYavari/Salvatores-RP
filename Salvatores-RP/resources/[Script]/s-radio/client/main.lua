local radioList = {
    [0] = { label = 'Radio Metal', volume = 0.1, src = 'http://212.80.8.200/listen/metal/radio.mp3' },
    [1] = { label = 'Radio Phonk', volume = 0.1, src = 'http://212.80.8.200/listen/phonk/radio.mp3' },
    [2] = { label = 'Radio Sad', volume = 0.1, src = 'http://212.80.8.200/listen/sad/radio.mp3' },
    [3] = { label = 'Radio Lo-Fi', volume = 0.1, src = 'http://212.80.8.200/listen/lofi/radio.mp3' },
    [4] = { label = 'Radio Popular', volume = 0.1, src = 'http://212.80.8.200/listen/popular/radio.mp3' },
    [5] = { label = 'Radio HipHop', volume = 0.1, src = 'http://212.80.8.200/listen/hiphop/radio.mp3' },
    [6] = { label = 'Radio Russian', volume = 0.1, src = 'http://212.80.8.200/listen/russian/radio.mp3' },
    [7] = { label = 'Radio Pop', volume = 0.1, src = 'http://212.80.8.200/listen/pop/radio.mp3' },
}

local defaultVol = 0.1
local mainThread = false
local currentRadio = nil

CreateThread(function()
    Wait(5000)
    for i = 0, 24 do
        if radioList[i] then
            AddTextEntry(GetRadioStationName(i), radioList[i].label)
        else
            LockRadioStation(GetRadioStationName(i), true)
        end
    end

    SetRadioToStationName("OFF")
    SetFrontendRadioActive(false)
end)

AddEventHandler('enterVehicle', function(vehicle, isDriver)
    if not mainThread then
        mainThread = true
        SetRadioToStationName("OFF")
        SetFrontendRadioActive(false)

        CreateThread(function()
            while mainThread do
                local ped = PlayerPedId()
                local veh = GetVehiclePedIsIn(ped, false)

                -- if GetPedInVehicleSeat(veh, -1) == ped then
                    local gtaIndex = GetPlayerRadioStationIndex()
                    local data = radioList[gtaIndex]

                    if data then
                        if gtaIndex ~= currentRadio then
                            currentRadio = gtaIndex
                            SendNUIMessage({
                                action = 'play',
                                src = data.src,
                                volume = data.volume or defaultVol
                            })
                        end
                    else
                        if currentRadio ~= nil then
                            stop()
                        end
                    end
                -- elseif currentRadio ~= nil then
                --     stop()
                -- end

                Wait(500)
            end
        end)
    end
end)

AddEventHandler('exitVehicle', function()
    if mainThread then
        mainThread = false
        stop()
    end
end)

function stop()
    currentRadio = nil
    SendNUIMessage({ action = 'stop' })
end
