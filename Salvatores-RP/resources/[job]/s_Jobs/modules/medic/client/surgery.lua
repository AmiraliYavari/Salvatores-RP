local menuOpen = false
local function OpenMenuSkin()
    TriggerEvent('esx_skin:openRestrictedMenu', function(data, menu)
		menu.close()
        TriggerEvent('skinchanger:getSkin', function(skin)
            TriggerServerEvent('esx_skin:save', skin)
            menuOpen = false
        end)
    end, function(data, menu)
        menu.close()
        menuOpen = false
    end, {
        'mom',
        'dad',
        'face_md_weight',
        'skin_md_weight',
        'eye_color',
        'eye_squint',
        'sun_1',
        'sun_2',
        'moles_1',
        'moles_2',
        'nose_1',
        'nose_2',
        'nose_3',
        'nose_4',
        'nose_5',
        'nose_6',
        'eyebrows_1',
        'eyebrows_2',
        'eyebrows_3',
        'eyebrows_4',
        'eyebrows_5',
        'eyebrows_6',
        'makeup_1',
        'makeup_2',
        'makeup_3',
        'makeup_4',
        'lipstick_1',
        'lipstick_2',
        'lipstick_3',
        'lipstick_4',
        'bodyb_1',
        'bodyb_2',
        'bodyb_3',
        'bodyb_4',
        'age_1',
        'age_2',
        'blemishes_1',
        'blemishes_2',
        'blush_1',
        'blush_2',
        'blush_3',
        'complexion_1',
        'complexion_2',
        'cheeks_1',
        'cheeks_2',
        'cheeks_3',
        'lip_thickness',
        'jaw_1',
        'jaw_2',
        'chin_1',
        'chin_2',
        'chin_3',
        'chin_4',
        'neck_thickness',
        'chest_1',
        'chest_2',
        'chest_3',
    })
end

CreateThread(function()
    while true do
        local cooldown = 1500
        local coords = GetEntityCoords(PlayerPedId())
        for _, v in pairs(Shared.ambulance.Surgery.coords) do
            local dist = #(coords - v)
            if dist < 3.0 and not menuOpen then
                cooldown = 0
                DrawMarker(0, v, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.6, 0.6, 0.6, 255, 0, 0, 255, false, false, 0, true, false, false, false)
                ESX.ShowHelpNotification('Press [E] To Open Surgery')
                if IsControlJustPressed(0, 38) then
					menuOpen = true
                    OpenMenuSkin()
                end
            end
        end
        Wait(cooldown)
    end
end)