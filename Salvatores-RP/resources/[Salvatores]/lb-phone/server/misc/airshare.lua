local ActiveAlbumShares = {}


local ValidShareTypes = {
  image = true,
  contact = true,
  location = true,
  note = true,
  voicememo = true
}


local function GetSenderName(playerId, phoneNumber)
  local player = Player(playerId)
  return (player.state.phoneName or phoneNumber)
end


BaseCallback("airShare:share", function(senderSource, senderPhoneNumber, targetSource, deviceType, dataPayload)
  local senderName = GetSenderName(senderSource, senderPhoneNumber)


  local senderInfo = {
    name = senderName,
    source = senderSource,
    device = "phone"
  }
  dataPayload.sender = senderInfo

  if deviceType == "tablet" then
    if GetResourceState("lb-tablet") == "started" then
      local targetPlayer = Player(targetSource)
      if not targetPlayer.state.lbTabletOpen then
        return false
      end
    else
      return false
    end

    TriggerClientEvent("tablet:airShare:received", targetSource, dataPayload)
  elseif deviceType == "phone" then
    local targetPlayer = Player(targetSource)
    if not targetPlayer.state.phoneOpen then
      debugprint("sendToSource's phone is not open")
      return false
    end

    TriggerClientEvent("phone:airShare:received", targetSource, dataPayload)
  end

  if dataPayload.type == "album" then
    if not ActiveAlbumShares[targetSource] then
      ActiveAlbumShares[targetSource] = {}
    end

    ActiveAlbumShares[targetSource][senderSource] = dataPayload.album.id
  end

  return true
end, false)

RegisterNetEvent("phone:airShare:interacted", function(senderSource, senderDevice, interactionData)
  local targetSource = source

  if type(senderSource) ~= "number" or type(senderDevice) ~= "string" then
    debugprint("AirShare:interacted: Invalid senderSource or senderDevice", senderSource, senderDevice)
    return
  end

  if senderDevice == "tablet" then
    TriggerClientEvent("tablet:airShare:interacted", senderSource, targetSource, interactionData)
  elseif senderDevice == "phone" then
    TriggerClientEvent("phone:airShare:interacted", senderSource, targetSource, interactionData)
  end

  local targetAlbums = ActiveAlbumShares[targetSource]
  if targetAlbums then
    local albumId = targetAlbums[senderSource]
    if albumId then
      targetAlbums[senderSource] = nil

      if not next(targetAlbums) then
        ActiveAlbumShares[targetSource] = nil
      end

      if not interactionData then
        debugprint("AirShare: denied album share", albumId)
        return
      end

      debugprint("AirShare: accepted album share", albumId)
      HandleAcceptAirShareAlbum(targetSource, senderSource, albumId)
    end
  end
end)

exports("AirShare", function(senderSource, targetSource, shareType, data)
  assert(type(senderSource) == "number", "Invalid sender")
  assert(type(targetSource) == "number", "Invalid target")
  assert(ValidShareTypes[shareType], "Invalid shareType")
  assert(type(data) == "table", "Invalid data")

  local senderPhoneNumber = GetEquippedPhoneNumber(senderSource)
  if not senderPhoneNumber then
    return false
  end

  local payload = {
    type = shareType,
    sender = {
      name = GetSenderName(senderSource, senderPhoneNumber),
      source = senderSource,
      device = "phone"
    }
  }

  if shareType == "image" then
    payload.attachment = data
    assert(data.src, "Invalid image data (missing src)")

    if not payload.attachment.timestamp then
      payload.attachment.timestamp = os.time() * 1000
    end
  elseif shareType == "contact" then
    payload.contact = data
    assert(type(payload.contact.number) == "string", "Invalid/missing contact data (contact.number)")
    assert(type(payload.contact.firstname) == "string", "Invalid/missing contact data (contact.firstname)")
  elseif shareType == "location" then
    assert(data.location, "Invalid location data (missing location)")
    assert(type(data.name) == "string", "Invalid/missing location data (location.name)")

    payload.location = data.location
    payload.name = data.name
  elseif shareType == "note" then
    payload.note = data
    assert(type(payload.note.title) == "string", "Invalid/missing note data (note.title)")
    assert(type(payload.note.content) == "string", "Invalid/missing note data (note.content)")
  elseif shareType == "voicememo" then
    payload.voicememo = data
    assert(type(payload.voicememo.title) == "string", "Invalid/missing voicememo data (voicememo.title)")
    assert(type(payload.voicememo.src) == "string", "Invalid/missing voicememo data (voicememo.src)")
    assert(type(payload.voicememo.duration) == "number", "Invalid/missing voicememo data (voicememo.duration)")
  end

  TriggerClientEvent("phone:airShare:received", targetSource, payload)
end)


AddEventHandler("playerDropped", function()
  local playerSource = source
  ActiveAlbumShares[playerSource] = nil
end)