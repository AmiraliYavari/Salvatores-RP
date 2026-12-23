ESX = nil

Citizen.CreateThread(function()
  while ESX == nil do
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
    Wait(0)
  end
end)

-- ================ Function ================ --
IsNoclipActive = false;
local MovingSpeed = 0;
local Scale = -1;
local FollowCamMode = false;
local speeds = {
  [0] = "Very Slow",
  [1] = "Slow",
  [2] = "Normal",
  [3] = "Fast",
  [4] = "Very Fast",
  [5] = "Extremely Fast",
  [6] = "Extremely Fast v2.0",
  [7] = "Max Speed"
}

function NoClipThread()
  local function NoClipFunc()
    if (IsNoclipActive) then
      Scale = RequestScaleformMovie("INSTRUCTIONAL_BUTTONS");
      while (not HasScaleformMovieLoaded(Scale)) do
        Wait(0)
      end
    end

    while IsNoclipActive do
      local playerPed = GetPlayerPed(-1)
      if (not IsHudHidden()) then
        BeginScaleformMovieMethod(Scale, "CLEAR_ALL")
        EndScaleformMovieMethod()

        BeginScaleformMovieMethod(Scale, "SET_DATA_SLOT")
        ScaleformMovieMethodAddParamInt(0)
        PushScaleformMovieMethodParameterString("~INPUT_SPRINT~")
        PushScaleformMovieMethodParameterString("Change Speed (" .. speeds[MovingSpeed] .. ")")
        EndScaleformMovieMethod()

        BeginScaleformMovieMethod(Scale, "SET_DATA_SLOT")
        ScaleformMovieMethodAddParamInt(1)
        PushScaleformMovieMethodParameterString("~INPUT_MOVE_LR~")
        PushScaleformMovieMethodParameterString("Turn Left/Right")
        EndScaleformMovieMethod()

        BeginScaleformMovieMethod(Scale, "SET_DATA_SLOT")
        ScaleformMovieMethodAddParamInt(2)
        PushScaleformMovieMethodParameterString("~INPUT_MOVE_UD~")
        PushScaleformMovieMethodParameterString("Move")
        EndScaleformMovieMethod()

        BeginScaleformMovieMethod(Scale, "SET_DATA_SLOT")
        ScaleformMovieMethodAddParamInt(3)
        PushScaleformMovieMethodParameterString("~INPUT_MULTIPLAYER_INFO~")
        PushScaleformMovieMethodParameterString("Down")
        EndScaleformMovieMethod();

        BeginScaleformMovieMethod(Scale, "SET_DATA_SLOT")
        ScaleformMovieMethodAddParamInt(4)
        PushScaleformMovieMethodParameterString("~INPUT_COVER~")
        PushScaleformMovieMethodParameterString("Up")
        EndScaleformMovieMethod()

        BeginScaleformMovieMethod(Scale, "SET_DATA_SLOT")
        ScaleformMovieMethodAddParamInt(5)
        PushScaleformMovieMethodParameterString("~INPUT_VEH_HEADLIGHT~")
        local CamModeText
        if FollowCamMode then
          CamModeText = 'Active'
        else
          CamModeText = 'Deactive'
        end
        PushScaleformMovieMethodParameterString("Cam Mode: " .. CamModeText)
        EndScaleformMovieMethod()

        BeginScaleformMovieMethod(Scale, "DRAW_INSTRUCTIONAL_BUTTONS")
        ScaleformMovieMethodAddParamInt(0)
        EndScaleformMovieMethod()

        DrawScaleformMovieFullscreen(Scale, 255, 255, 255, 255, 0)
      end

      local noclipEntity
      if IsPedInAnyVehicle(playerPed, true) then
        noclipEntity = GetVehiclePedIsIn(playerPed, false)
      else
        noclipEntity = playerPed
      end

      FreezeEntityPosition(noclipEntity, true);
      SetEntityInvincible(noclipEntity, true);

      DisableControlAction(0, 32)
      DisableControlAction(0, 268)
      DisableControlAction(0, 31)
      DisableControlAction(0, 269)
      DisableControlAction(0, 33)
      DisableControlAction(0, 266)
      DisableControlAction(0, 34)
      DisableControlAction(0, 30)
      DisableControlAction(0, 267)
      DisableControlAction(0, 35)
      DisableControlAction(0, 44)
      DisableControlAction(0, 20)
      DisableControlAction(0, 74)
      if (IsPedInAnyVehicle(playerPed, true)) then
        DisableControlAction(0, 85)
      end

      local yoff = 0.0;
      local zoff = 0.0;

      if (UpdateOnscreenKeyboard() ~= 0 and not IsPauseMenuActive()) then
        if (IsControlJustPressed(0, 21)) then
          MovingSpeed = MovingSpeed + 1
          if (MovingSpeed > #speeds) then
            MovingSpeed = 0;
          end
        end

        if (IsDisabledControlPressed(0, 32)) then
          yoff = 0.5
        end
        if (IsDisabledControlPressed(0, 33)) then
          yoff = -0.5
        end
        if (IsDisabledControlPressed(0, 34)) then
          SetEntityHeading(playerPed, GetEntityHeading(playerPed) + 3)
        end
        if (IsDisabledControlPressed(0, 35)) then
          SetEntityHeading(playerPed, GetEntityHeading(playerPed) - 3)
        end
        if (IsDisabledControlPressed(0, 44)) then
          zoff = 0.21
        end
        if (IsDisabledControlPressed(0, 20)) then
          zoff = -0.21
        end
        if (IsDisabledControlJustPressed(0, 74)) then
          FollowCamMode = not FollowCamMode
        end
        moveSpeed = MovingSpeed
        if (MovingSpeed > #speeds / 2) then
          moveSpeed = moveSpeed * 1.8;
        end

        newPos = GetOffsetFromEntityInWorldCoords(noclipEntity, 0, yoff * (moveSpeed + 0.3), zoff * (moveSpeed + 0.3))

        local heading = GetEntityHeading(noclipEntity)
        SetEntityVelocity(noclipEntity, 0, 0, 0)
        SetEntityRotation(noclipEntity, 0, 0, 0, 0, false)
        if FollowCamMode then
          SetEntityHeading(noclipEntity, GetGameplayCamRelativeHeading())
        else
          SetEntityHeading(noclipEntity, heading)
        end

        SetEntityCollision(noclipEntity, false, false)
        SetEntityCoordsNoOffset(noclipEntity, newPos.x, newPos.y, newPos.z, true, true, true)

        SetLocalPlayerVisibleLocally(true)
        SetEntityAlpha(noclipEntity, 255 * 0.2, 0)

        SetEveryoneIgnorePlayer(PlayerId(), true)
        SetPoliceIgnorePlayer(PlayerId(), true)

        FreezeEntityPosition(noclipEntity, false)
        SetEntityInvincible(noclipEntity, false)
        SetEntityCollision(noclipEntity, true, true)

        SetLocalPlayerVisibleLocally(true)
        ResetEntityAlpha(noclipEntity)

        SetEveryoneIgnorePlayer(PlayerId(), false)
        SetPoliceIgnorePlayer(PlayerId(), false)
      end
      Wait(0)
    end
  end
  CreateThread(NoClipFunc)
end

function FastRunThread()
  Citizen.CreateThread(function()
    while fastrun and aduty do
      Citizen.Wait(100)
      SetRunSprintMultiplierForPlayer(PlayerId(), 1.49)
      SetPedMoveRateOverride(PlayerPedId(), 5.0)
    end
    SetRunSprintMultiplierForPlayer(PlayerId(), 1.0)
    SetPedMoveRateOverride(PlayerPedId(), 0.0)
  end)
end

function SuperJumpThread()
  Citizen.CreateThread(function()
    while superjump and aduty do
      Citizen.Wait(1)
      SetSuperJumpThisFrame(PlayerId())
    end
  end)
end

local blips = {}
function BlipThread()
  Citizen.CreateThread(function()
    while blipdool do
      Citizen.Wait(100)
      for src, blip in pairs(blips) do
        if not DoesEntityExist(GetPlayerPed(src)) then
          RemoveBlip(blip)
          blips[src] = nil
        else
          local coords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(src, 0.0, 0.0, 0.0))
          local head = GetEntityHeading(GetPlayerPed(src))
          SetBlipCoords(blip, coords.x, coords.y, coords.z)
          SetBlipRotation(blip, math.ceil(head))
          SetBlipCategory(blip, 7)
          SetBlipScale(blip, 0.87)
        end
      end
      for id, src in pairs(GetActivePlayers()) do
        src = tonumber(src)
        if DoesEntityExist(GetPlayerPed(src)) and not blips[src] and src ~= PlayerId() then
          local coords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(src, 0.0, 0.0, 0.0))
          local head = GetEntityHeading(GetPlayerPed(src))
          local blip = AddBlipForCoord(coords.x, coords.y, coords.z)
          SetBlipSprite(blip, 1)
          ShowHeadingIndicatorOnBlip(blip, true)
          SetBlipRotation(blip, math.ceil(head))
          SetBlipScale(blip, 0.87)
          SetBlipCategory(blip, 7)
          BeginTextCommandSetBlipName("STRING")
          AddTextComponentSubstringPlayerName(GetPlayerName(src))
          EndTextCommandSetBlipName(blip)
          blips[src] = blip
        end
      end
    end
    for src, blip in pairs(blips) do
      RemoveBlip(blip)
      blips[src] = nil
    end
  end)
end

function Invisibility()
  Citizen.CreateThread(function()
    while invisibility do
      SetEntityVisible(PlayerPedId(), false, false)
      SetEntityLocallyVisible(PlayerPedId(), true)
      SetEntityAlpha(PlayerPedId(), 150)
      Citizen.Wait(1)
    end
    SetEntityVisible(PlayerPedId(), true, true)
    SetEntityAlpha(PlayerPedId(), 255)
  end)
end

local function playPtfxSoundFivem(index, tgtPedId, isSelf)
  PlaySoundFromEntity(-1, 'ent_amb_elec_crackle', tgtPedId, 0, false, 0)
end

function CreatePlayerModePtfxLoop(tgtPedId, isSelf)
  CreateThread(function()
    if tgtPedId <= 0 or tgtPedId == nil then return end
    RequestNamedPtfxAsset('core')

    while not HasNamedPtfxAssetLoaded('core') do
      Wait(5)
    end

    local particleTbl = {}
    for i = 0, 7 do
      UseParticleFxAsset('core')
      playPtfxSoundFivem(i, tgtPedId, isSelf)
      local partiResult = StartParticleFxLoopedOnEntity('ent_dst_elec_fire_sp', tgtPedId, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
        1.75,
        false, false, false)
      particleTbl[#particleTbl + 1] = partiResult
      Wait(75)
    end

    Wait(1500)
    for _, parti in ipairs(particleTbl) do
      StopParticleFxLooped(parti, true)
    end
    RemoveNamedPtfxAsset('core')
  end)
end

RegisterNetEvent("s_Admin:ToggleNoclip")
AddEventHandler("s_Admin:ToggleNoclip", function()
  IsNoclipActive = not IsNoclipActive
  NoClipThread()
end)
