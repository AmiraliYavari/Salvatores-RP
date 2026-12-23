local List = {}
local openned = false

local keyMapping = {
    up = 172,    -- Arrow Up
    down = 173,  -- Arrow Down
    enter = 191, -- ENTER (Numpad Enter)
    back = 194,  -- BACKSPACE
}

local function openne()
    CreateThread(function()
        while openned do
            if openned then
                DisableControlAction(0, keyMapping.up, true)
                DisableControlAction(0, keyMapping.down, true)

                if IsDisabledControlJustPressed(0, keyMapping.up) then
                    SendNUIMessage({ upSelected = true })
                elseif IsDisabledControlJustPressed(0, keyMapping.down) then
                    SendNUIMessage({ downSelected = true })
                elseif IsControlJustPressed(0, keyMapping.enter) then
                    SendNUIMessage({ enterSelected = true })
                elseif IsControlJustPressed(0, keyMapping.back) then
                    ForceCloseMenu()
                end

                for i = 0, 9 do
                    if IsControlJustPressed(0, 157 + i) then
                        SelectOption(i + 1)
                    end
                end
            end

            Wait(0)
        end
    end)
end

function OpenMenu(list, configs)
    local elements = {}

    for i, k in pairs(list) do
        local image = ""
        if not string.find(k.img, "http") and not string.find(k.img, 'nui://') then
            image = "./img/"
        end
        table.insert(elements, { img = image .. k.img, text = k.text, text2 = k.text2 })
    end
    List = list
    SendNUIMessage({
        elements = elements,
        configs = configs or config_default
    })
    openned = true
    openne()
end

function ForceCloseMenu()
    SendNUIMessage({
        goBack = true
    })
    openned = false
    openne()
end

function SelectOption(index)
    if List[index] then
        List[index].callBack()
        ForceCloseMenu()
    end
end

RegisterNUICallback('enterSelected', function(data, cb)
    local selected = tonumber(data.selected)
    if List[selected + 1] then
        List[selected + 1].callBack()
    end
    cb('ok')
end)

exports("OpenMenu", OpenMenu)
exports("ForceCloseMenu", ForceCloseMenu)
exports("IsOpen", function() return openned end)
