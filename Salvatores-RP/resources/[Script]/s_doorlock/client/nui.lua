Nui = {}

function Nui.OpenMenu(state)
  if state and IsNuiFocused() then
    return
  end
  SendNUIMessage({ action = "openMenu", state = state })
  SetNuiFocus(state, state)
end

local menuOpen = false
RegisterNetEvent("s_doorlock:client:OpenMenu", function()
  menuOpen = not menuOpen
  Nui.OpenMenu(menuOpen)
end)


RegisterNUICallback("getDoors", function(data, cb)
  cb(Doors)
end)


RegisterNUICallback("closeMenu", function(data, cb)
  menuOpen = false
  SetNuiFocus(false, false)
end)

RegisterNUICallback("markPosition", function(data, cb)
  local id = data.id
  local door = Doors[id]
  if not door then
    return
  end
  local coords = door.point.coords
  SetNewWaypoint(coords.x, coords.y)
  Custom.Notify("Marked Position", "success")
  cb(true)
end)


RegisterNUICallback("getTraslations", function(data, cb)
  cb({ translations = Translations.nui })
end)

RegisterNUICallback("TriggerCallback", function(data, cb)
  local trigger = data.trigger
  local result = lib.callback.await(trigger, false, data)
  cb(result)
end)
