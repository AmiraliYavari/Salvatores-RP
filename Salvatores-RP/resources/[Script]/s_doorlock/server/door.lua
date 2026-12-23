local Doors = {}

Door = {
    id = nil,
    data = {}
}

function Door:new(data)
    data = data or {}
    local obj = setmetatable({}, { __index = self })
    obj.id = data.id
    obj.data = data
    return obj
end

function Door.Get(id)
    local door = Doors[id]
    if not door then
        debugger("Door not found", id)
        return
    end
    return door
end

function Door:Register()
    if not self.id then
        self.id = MySQL.insert.await("INSERT INTO origen_doorlock (name, data) VALUES (?, ?)", {
            self.data.name,
            json.encode(self.data)
        })
        debugger("Door inserted with id " .. self.id)
    end

    if self.data.doors then
        for i, doorData in pairs(self.data.doors) do
            doorData.hash = joaat(string.format("org-door-%s-%s", self.id, i))
            doorData.coords = vector3(doorData.coords.x, doorData.coords.y, doorData.coords.z)
        end
        if not self.data.coords then
            local coords1 = self.data.doors[1].coords
            local coords2 = self.data.doors[2].coords
            self.data.coords = coords1 - (coords1 - coords2) / 2
        end
    else
        self.data.hash = joaat(string.format("org-door-%s", self.id))
    end

    self.data.coords = vector3(self.data.coords.x, self.data.coords.y, self.data.coords.z)
    self.data.locked = (self.data.locked and self.data.locked == 1) and 1 or 0
    self.data.rate = tonumber(self.data.rate) or 10.0
    self.name = self.data.name

    Doors[self.id] = self
end

function Door:DeleteDoor()
    MySQL.update("DELETE FROM origen_doorlock WHERE id = ?", { self.id }, function()
        debugger("Door deleted with id " .. self.id)
    end)
    TriggerClientEvent("s_doorlock:client:DeleteDoor", -1, self.id)
    Doors[self.id] = nil
    return true
end

function Door:AddGroup(group)
    if not self.data.groups then
        self.data.groups = {}
    end
    self.data.groups[group] = true
    MySQL.update("UPDATE origen_doorlock SET data = ? WHERE id = ?", {
        json.encode(self.data),
        self.id
    }, function()
        debugger("Group added to door with id " .. self.id)
    end)
    TriggerClientEvent("s_doorlock:server:AddGroup", -1, self.id, group)
end

function Door:RemoveGroup(group)
    if not self.data.groups or not self.data.groups[group] then
        return
    end
    self.data.groups[group] = nil
    MySQL.update("UPDATE origen_doorlock SET data = ? WHERE id = ?", {
        json.encode(self.data),
        self.id
    }, function()
        debugger("Group removed from door with id " .. self.id)
    end)
    TriggerClientEvent("s_doorlock:server:RemoveGroup", -1, self.id, group)
end

function Door:UpdateState(state)
    self.data.locked = (self.data.locked == 1) and 0 or 1
    TriggerClientEvent("s_doorlock:client:UseDoor", -1, self.id, self.data.locked)
end

function Door:CheckDoorPermissions(player, action)
    -- Empty in original code
end

lib.callback.register("s_doorlock:server:GetAllDoors", function(source)
    return Doors
end)

lib.callback.register("s_doorlock:server:CreateDoor", function(source, data)
    if not Custom.hasPermission(source) then
        return false
    end
    local door = Door:new(data)
    door:Register()
    Custom.DiscordLog(Translations.logs.createDoor, string.format(Translations.logs.createDoorDesc, GetPlayerName(source), door.id), source, Config.Logs.CreateDoor)
    TriggerClientEvent("s_doorlock:client:CreateDoor", -1, door)
    return door.id
end)

lib.callback.register("s_doorlock:server:deleteDoor", function(source, data)
    if not Custom.hasPermission(source) then
        return false
    end
    local doorID = data.doorID
    local door = Door.Get(doorID)
    if not door then
        return false
    end
    local success = door:DeleteDoor()
    if success then
        Custom.DiscordLog(Translations.logs.deleteDoor, string.format(Translations.logs.doorsDeletedDesc, GetPlayerName(source), doorID), source, Config.Logs.DeleteDoor)
    end
    return success
end)

RegisterNetEvent("s_doorlock:server:UseDoor", function(doorID, state)
    local source = source
    local door = Door.Get(doorID)
    if not door then
        return
    end
    door:UpdateState(state)
    local action = (state == 1) and Translations.logs.unlocked or Translations.logs.loked
    -- Custom.DiscordLog(Translations.logs.doorsUsage, string.format(Translations.logs.doorsUsageDesc, GetPlayerName(source), action, door.name), Config.Logs.DoorsUsage)
end)

exports("toggleDoor", function(doorID, state)
    local door = Door.Get(doorID)
    if not door then
        return
    end
    if state == nil then
        state = not door.data.locked
    end
    door:UpdateState(state)
    local action = (state == 1) and Translations.logs.unlocked or Translations.logs.loked
    Custom.DiscordLog(Translations.logs.doorsUsage, string.format("The door %s was %s", door.name, action), Config.Logs.DoorsUsage)
end)

exports("getAllDoors", function()
    return Doors
end)