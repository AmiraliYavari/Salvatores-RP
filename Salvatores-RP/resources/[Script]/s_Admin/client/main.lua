local PlayersCache = {}
searchText = nil
lastspec = 0

aduty = false
fastrun = false
invisibility = false
superjump = false
IsNoclipActive = false;
blipdool = false

RegisterNetEvent('s_Admin:ChangeMenuStatus', function(boolean)
  WarMenu.CloseMenu()
  aduty = boolean
  if not aduty then
    blipdool = false
    superjump = false
    invisibility = false
    fastrun = false
    IsNoclipActive = false
    LocalPlayer.state:set('vanish', false, false)
  end
end)

AddEventHandler("onKeyDown", function(key)
  if key == "f4" and aduty then
    WarMenu.CloseMenu()
    Wait(100)
    WarMenu.OpenMenu('main')
    AdminMenu()
  end
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
        if aperm >= 1 then
            ESX.TriggerServerCallback('s_Admin:GetActivePlayers', function(players)
                PlayersCache = players
                AdminMenu()
            end)
        end
        ESX.SetPlayerData('permission_level', aperm)
    end)
end)

RegisterCommand('checksp',function()
    ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
        if aperm >= 1 then
            ESX.TriggerServerCallback('s_Admin:GetActivePlayers', function(players)
                PlayersCache = players
                AdminMenu()
            end)
        end
        ESX.SetPlayerData('permission_level', aperm)
    end)
end)

RegisterNetEvent('s_Admin:PlayerJoined')
AddEventHandler('s_Admin:PlayerJoined', function(source, name)
    PlayersCache[source] = name
end)

RegisterNetEvent('s_Admin:PlayerLeft')
AddEventHandler('s_Admin:PlayerLeft', function(source)
    PlayersCache[source] = nil
end)

Citizen.CreateThread(function()
   WarMenu.CreateMenu('main', 'Salvatores Admin')
   WarMenu.CreateSubMenu('spectate', 'main', 'Spectate Players')
   WarMenu.CreateSubMenu('search', 'main', 'Spectate Players')
   WarMenu.CreateSubMenu('teleport_player', 'main', 'Teleport To Players')
   WarMenu.CreateSubMenu('admin_menu', 'main', 'Admin Menu')
end)

function AdminMenu()
  local mOpen = false

  if WarMenu.IsMenuOpened('main') then
    mOpen = true
    WarMenu.MenuButton('Spectate Menu', 'spectate')
    WarMenu.MenuButton('Spectate Menu Search', 'search')
    WarMenu.MenuButton('Teleport To Player', 'teleport_player')
    WarMenu.MenuButton('Admin Menu', 'admin_menu')
    WarMenu.Display()
  elseif WarMenu.IsMenuOpened('admin_menu') then
    mOpen = true
    if WarMenu.CheckBox("Player Blip", blipdool, function(checked) blipdool = checked end) then
      if blipdool then
        BlipThread()
      end
    elseif WarMenu.CheckBox("Fast Run", fastrun, function(checked)
          if ESX.GetPlayerData().permission_level >= 14 then
            fastrun = checked
          end
        end)
    then
      if fastrun and ESX.GetPlayerData().permission_level >= 14 then
        FastRunThread()
      end
    elseif WarMenu.CheckBox("Super Jump", superjump, function(checked)
          if ESX.GetPlayerData().permission_level >= 14 then
            superjump = checked
          end
        end)
    then
      if superjump and ESX.GetPlayerData().permission_level >= 14 then
        SuperJumpThread()
      end
    elseif WarMenu.CheckBox("Invisibility", invisibility, function(checked)
          if ESX.GetPlayerData().permission_level >= 1 then
            CreatePlayerModePtfxLoop(PlayerPedId(), true)
            invisibility = checked
            LocalPlayer.state:set('vanish', invisibility, false)
            TriggerServerEvent('s_Admin:Tag', not invisibility)
          end
        end)
    then
      if invisibility and ESX.GetPlayerData().permission_level >= 1 then
        Invisibility()
      end
    elseif WarMenu.CheckBox("Noclip", IsNoclipActive, function(checked) IsNoclipActive = checked end) then
      NoClipThread()
    end
    WarMenu.Display()
  elseif WarMenu.IsMenuOpened('spectate') then
    mOpen = true
    for i = 1, GetLast(PlayersCache) do
      if PlayersCache[i] then
        if WarMenu.CheckBox("[" .. i .. "] | " .. PlayersCache[i], spec[i], function(checked) spec[i] = checked end) then
          if i ~= GetPlayerServerId(PlayerId()) then
            if spec[i] then
              spec[lastspec] = false
              lastspec = i
              spectate(lastspec)
            else
              lastspec = 0
              resetNormalCamera()
            end
          end
        end
      end
    end
    WarMenu.Display()
  elseif WarMenu.IsMenuOpened('search') then
    if not searchText then
      searchText = GetKeyboardInput('SEARCH_PLAYER', 'Esm Mored Nazar Ra Vared Konid', '', 20)
      searchText = (searchText or ''):lower()
    end
    mOpen = true
    for i = 1, GetLast(PlayersCache) do
      if PlayersCache[i] and (PlayersCache[i]:lower():find(searchText) or (tonumber(searchText) and tonumber(searchText) == i)) then
        if WarMenu.CheckBox("[" .. i .. "] | " .. PlayersCache[i], spec[i], function(checked) spec[i] = checked end) then
          if i ~= GetPlayerServerId(PlayerId()) then
            if spec[i] then
              spec[lastspec] = false
              lastspec = i
              spectate(lastspec)
            else
              lastspec = 0
              resetNormalCamera()
            end
          end
        end
      end
    end
    WarMenu.Display()
  elseif WarMenu.IsMenuOpened('teleport_player') then
    mOpen = true
    if TargetSpectate then
      WarMenu.CloseMenu()
      TeleportToPlayer(TargetSpectate)
      spec[TargetSpectate] = false
      InSpectatorMode = false
      lastspec = 0
      TargetSpectate = nil
      if not invisibility then
        TriggerServerEvent('s_Admin:Tag', true)
      end
    else
      WarMenu.OpenMenu('main')
    end
    WarMenu.Display()
  end
  if mOpen then
    SetTimeout(0, AdminMenu)
  end
end
