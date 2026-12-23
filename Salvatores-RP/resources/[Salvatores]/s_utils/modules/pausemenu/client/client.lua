function AddTextEntry(key, value)
  Citizen.InvokeNative(GetHashKey("ADD_TEXT_ENTRY"), key, value)
end

local pauseMenu = false
Citizen.CreateThread(function()
  while true do
    Wait(1000)
    AddTextEntry('FE_THDR_GTAO', '~c~Salvatores ~c~RolePlay')
    ReplaceHudColourWithRgba(117, 45, 44, 44, 200)
    -- if IsPauseMenuActive() then
    --   if not pauseMenu and GetSelectedPedWeapon(PlayerPedId()) == `WEAPON_UNARMED` and not LocalPlayer.state.vanish and not exports['s_inventory']:isOpen() then
    --     pauseMenu = true
    --     ExecuteCommand('e map')
    --   end
    -- elseif pauseMenu then
    --   pauseMenu = false
    --   exports['rpemotes']:EmoteCancel()
    -- end
  end
end)
