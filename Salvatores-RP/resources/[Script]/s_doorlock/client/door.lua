Doors = {}
currentDoorID = false


local DoorStates = {
  [0] = Translations?.drawtext?.lock or "Lock ",
  [1] = Translations?.drawtext?.unlock or "Unlock "
}


Door = {}
Door.__index = Door

function Door:new(data)
  if not data then
    debugger("Door:new called with nil data")
    return nil
  end

  local self        = setmetatable({}, Door)
  self.name         = data.name
  self.id           = data.id
  self.data         = data.data
  self.point        = nil
  self.lastUsed     = 0
  self.previewsUsed = false
  return self
end

function Door.Get(id)
  local door = Doors[id]
  if not door then
    debugger("Door not found", id)
    return nil
  end
  return door
end

local function registerDoorToSystem(hash, model, x, y, z, locked, rate)
  AddDoorToSystem(hash, model, x, y, z, false, false, false)
  DoorSystemSetDoorState(hash, 4, false, false)
  DoorSystemSetDoorState(hash, locked, false, false)
  DoorSystemSetAutomaticRate(hash, rate or 1.0, false, false)
end

function Door:RegisterDoor()
  local data = self.data
  self.type  = data.type
  self.state = data.state
  local function onNearby(point)
    if point.currentDistance >= point.distance then return end
    if self.cantInteract then
      if not point.noty then
        currentDoorID = self.id
        Custom.DrawText(point.text, "E")
        point.noty = true
      end
      if IsDisabledControlJustReleased(0, 38) then -- E key
        self:UseDoor()
      end
    end
  end

  local function onExit(point)
    debugger("Exit", point.doorID)
    if point.noty then
      Custom.HideText()
      point.noty = false
    end
    currentDoorID = false
    self.cantInteract = false
  end

  local function onEnter(point)
    local cfg = point.config
    local registeredHashes = {}
    if data.doors then
      for _, door in pairs(data.doors) do
        if not IsDoorRegisteredWithSystem(door.hash) then
          registerDoorToSystem(
            door.hash, door.model,
            door.coords.x, door.coords.y, door.coords.z,
            data.locked, data.rate
          )
        end
        table.insert(registeredHashes, door.hash)
      end
    else
      if not IsDoorRegisteredWithSystem(data.hash) then
        registerDoorToSystem(
          data.hash, data.model,
          data.coords.x, data.coords.y, data.coords.z,
          data.locked, data.rate
        )
      end
      table.insert(registeredHashes, data.hash)
    end
    self.cantInteract = false
    Framework.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
      if Framework.IsPlayerAdmin() and isAduty then
        self.cantInteract = true
      elseif cfg.players and next(cfg.players) then
        local playerId = LocalPlayer.state.orgPlayerIdentifier
        if playerId and cfg.players[playerId] then
          self.cantInteract = true
        end
      elseif cfg.groups and next(cfg.groups) then
        local job, jobGrade   = Framework.GetPlayerJob(), Framework.GetPlayerJobGrade()
        local gang, gangGrade = Framework.GetPlayerGang(), Framework.GetPlayerGangGrade()

        local jobgrade        = cfg.groups[job]
        if jobgrade and tonumber(jobGrade) >= tonumber(jobgrade) then
          self.cantInteract = true
        else
          local ganggrade = cfg.groups[gang]
          if ganggrade and tonumber(gangGrade) >= tonumber(ganggrade) then
            self.cantInteract = true
          end
        end
      end
      if not self.cantInteract then
        if cfg.passcode and cfg.passcode ~= "" then
          self.cantInteract = "passcode"
        end
      end
    end)
    point.hashes = registeredHashes
  end
  local point = lib.points.new({
    coords       = vector3(data.coords.x, data.coords.y, data.coords.z),
    distance     = tonumber(data.maxDistance) or 2.0,
    onExit       = onExit,
    nearby       = onNearby,
    onEnter      = onEnter,
    text         = DoorStates[data.locked]..'('..self.id..')',
    cantInteract = false,
    noty         = false,
    doorID       = self.id,
    config       = data,
    hashes       = {}
  })
  self.point = point
  Doors[self.id] = self
  debugger("Registered door with id " .. self.id)
end

function Door:DeleteDoor()
  local id = self.id
  if self.data.doors then
    DoorSystemSetDoorState(self.data.doors[1].hash, 0, false, false)
    DoorSystemSetDoorState(self.data.doors[2].hash, 0, false, false)
  else
    DoorSystemSetDoorState(self.data.hash, 0, false, false)
  end
  if self.point then
    self.point:remove()
  end
  Doors[id] = nil
  for k in pairs(self) do
    self[k] = nil
  end
  debugger("Deleted door with id " .. id)
end

function Door:UseDoor()
  if self.cantInteract == "passcode" then
    debugger("Open passcode")
    local input = lib.inputDialog(Translations.general.enterPasscode, {
      { type = "input", label = Translations.general.passcode, password = true }
    })
    if not input or input[1] ~= self.data.passcode then
      return
    end
  end

  local now = GetGameTimer()
  if now - self.lastUsed < 500 then return end
  self.lastUsed = now
  Utils.PlayAnim(cache.ped, "anim@heists@humane_labs@finale@keycards", "ped_a_fail_d", 500)
  TriggerServerEvent("s_doorlock:server:UseDoor", self.id, self.data.locked)
  local autolock = tonumber(self.data.autolock) or 0
  if autolock > 0 and self.data.locked == 1 then
    SetTimeout(autolock * 1000, function()
      if self.data.locked ~= 1 then
        self.data.locked = 1
        debugger("Door with id", self.id, "Auto locked")
        TriggerServerEvent("s_doorlock:server:UseDoor", self.id, self.data.locked)
      end
    end)
  end
end

function Door:UpdateState(locked)
  self.data.locked = locked
  self.state = locked
  if self.data.doors then
    DoorSystemSetDoorState(self.data.doors[1].hash, locked, false, false)
    DoorSystemSetDoorState(self.data.doors[2].hash, locked, false, false)
    if self.data.hold then
      DoorSystemSetHoldOpen(self.data.doors[1].hash, locked == 0)
      DoorSystemSetHoldOpen(self.data.doors[2].hash, locked == 0)
    end
    while locked == 1 do
      if IsDoorClosed(self.data.doors[1].hash) and IsDoorClosed(self.data.doors[2].hash) then
        break
      end
      Wait(0)
    end
  else
    DoorSystemSetDoorState(self.data.hash, locked, false, false)
    if self.data.hold then
      DoorSystemSetHoldOpen(self.data.hash, locked == 0)
    end
    while locked == 1 do
      if IsDoorClosed(self.data.hash) then
        break
      end
      Wait(0)
    end
  end
  if self.point then
    self.point.text = DoorStates[locked]..'('..self.id..')'
    if self.point.noty then
      Custom.DrawText(self.point.text, "E")
      self.point.noty = false
    end
  end
  local playerCoords = GetEntityCoords(cache.ped)
  local doorCoords = vector3(self.data.coords.x, self.data.coords.y, self.data.coords.z)
  local dist = #(playerCoords - doorCoords)
  if dist < 20 then
    local volume = math.max(0, math.min(0.8, 0.01 / (dist / 5)))
    Utils.PlaySound(locked == 0 and "unlock" or "lock", volume)
  end
end

function Door:EditDoor()
end

RegisterNetEvent("s_doorlock:client:DeleteDoor", function(id)
  local door = Door.Get(id)
  if door then
    door:DeleteDoor()
  end
end)

RegisterNetEvent("s_doorlock:client:UseDoor", function(id, locked)
  local door = Door.Get(id)
  if door then
    door:UpdateState(locked)
  end
end)
