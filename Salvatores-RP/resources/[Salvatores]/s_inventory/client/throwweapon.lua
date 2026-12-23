if not Config.ThrowablesSystem then
  return
end
throwingWeapon = nil
function GetDirectionFromRotation(rotation)
  local piOver180 = math.pi / 180
  return vector3(
    -math.sin(rotation.z * piOver180) * math.abs(math.cos(rotation.x * piOver180)),
    math.cos(rotation.z * piOver180) * math.abs(math.cos(rotation.x * piOver180)),
    math.sin(rotation.x * piOver180)
  )
end

function PerformPhysics(entity)
  local velocityMultiplier = 25
  FreezeEntityPosition(entity, false)
  local playerPed = PlayerPedId()
  local camRot = GetGameplayCamRot(2)
  local direction = GetDirectionFromRotation(camRot)
  SetEntityHeading(entity, camRot.z + 90.0)
  SetEntityVelocity(entity,
    direction.x * velocityMultiplier,
    direction.y * velocityMultiplier,
    direction.z * velocityMultiplier
  )
end

function GetWeaponString(weaponHash)
  for i = 1, #Config.WeaponsThrow do
    if GetHashKey(Config.WeaponsThrow[i]) == weaponHash then
      return Config.WeaponsThrow[i]
    end
  end
end

function ThrowCurrentWeapon()
  if throwingWeapon then
    return
  end
  local playerPed = PlayerPedId()
  local hasWeapon, weaponHash = GetCurrentPedWeapon(playerPed, 1)
  local weaponString = GetWeaponString(weaponHash)
  if not hasWeapon or not weaponString then
    return
  end
  throwingWeapon = true
  CreateThread(function()
    PlayAnim(playerPed, "weapons@projectile@grenade_str", "throw_h_fb_backward", 8.0, -8.0, -1, 0)
    Wait(600)
    ClearPedTasks(playerPed)
  end)
  Wait(550)
  local offsetCoords = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 0.0, 1.0)
  local weaponObject = GetWeaponObjectFromPed(playerPed, true)
  local model = GetEntityModel(weaponObject)
  RemoveWeaponFromPed(playerPed, weaponHash)
  SetCurrentPedWeapon(playerPed, -1569615261, true)
  DeleteEntity(weaponObject)
  weaponObject = CreateProp(model, offsetCoords.x, offsetCoords.y, offsetCoords.z, true, false, true)
  SetEntityCoords(weaponObject, offsetCoords.x, offsetCoords.y, offsetCoords.z)
  SetEntityHeading(weaponObject, GetEntityHeading(playerPed) + 90.0)
  PerformPhysics(weaponObject)
  local weaponData = ClientWeaponData
  TriggerServerEvent("codem-inventory:removeWeaponItem", weaponData)
  ClientWeaponData = nil
  Citizen.Wait(4000)
  local coords = GetEntityCoords(weaponObject)
  TriggerServerEvent("codem-inventory:server:throwweapon", weaponData, coords, weaponObject)
  throwingWeapon = nil
end

Citizen.CreateThread(function()
  RegisterKeyMapping("throwweapon", "Throw Weapon", "keyboard", Config.KeyBinds.ThrowWeapon)
  RegisterCommand("throwweapon", function()
    local playerPed = PlayerPedId()
    local hasWeapon, weaponHash = GetCurrentPedWeapon(playerPed, 1)
    local weaponString = GetWeaponString(weaponHash)
    if not hasWeapon or not weaponString then
      return
    end
    ThrowCurrentWeapon()
  end)
end)

function CreateProp(model, ...)
  RequestModel(model)
  while not HasModelLoaded(model) do
    Wait(0)
  end
  local object = CreateObject(model, ...)
  SetModelAsNoLongerNeeded(model)
  return object
end

function PlayAnim(entity, dict, ...)
  RequestAnimDict(dict)
  while not HasAnimDictLoaded(dict) do
    Wait(0)
  end
  TaskPlayAnim(entity, dict, ...)
end
