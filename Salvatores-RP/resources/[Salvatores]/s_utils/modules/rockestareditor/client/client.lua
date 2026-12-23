RegisterCommand('record', function()
    local elements = {
        { label = '<b><span style="color:lightblue; text-shadow: 0 0 5px #000;">🎬 Record Video</span></b>', value = 'RecordVideo' },
        { label = '<b><span style="color:lightblue; text-shadow: 0 0 5px #000;">🎬 Save Video</span></b>', value = 'SaveVideo' },
        { label = '<b><span style="color:lightblue; text-shadow: 0 0 5px #000;">🎬 Delete Video</span></b>', value = 'DeleteVideo' },
        { label = '<b><span style="color:lightblue; text-shadow: 0 0 5px #000;">🎬 Edite Video </span></b>', value = 'EditVideo' },

    }
    ESX.UI.Menu.CloseAll()
    ESX.UI.Menu.Open(
        'default', GetCurrentResourceName(), 'Rockestar_Menu',
        {
            title    = 'Rockestar Editor Menu',
            align    = 'right',
            elements = elements
        },
        function(data, menu)
            if data.current.value == 'RecordVideo' then
                StartRecording(1)
            elseif data.current.value == 'SaveVideo' then
                StartRecording(0)
                StopRecordingAndSaveClip()
                menu.close()
            elseif data.current.value == 'DeleteVideo' then
                StopRecordingAndDiscardClip()
                menu.close()
            elseif data.current.value == 'EditVideo' then
                NetworkSessionLeaveSinglePlayer()
                ActivateRockstarEditor()
                menu.close()
            end
        end,
        function(data2, menu2)
            menu2.close()
        end
    )
end)
