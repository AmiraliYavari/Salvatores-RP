local wasProximityDisabledFromOverride = false
disableProximityCycle = false
RegisterCommand('setvoiceintent', function(source, args)
	if GetConvarInt('voice_allowSetIntent', 1) == 1 then
		local intent = args[1]
		if intent == 'speech' then
			MumbleSetAudioInputIntent(`speech`)
		elseif intent == 'music' then
			MumbleSetAudioInputIntent(`music`)
		end
		LocalPlayer.state:set('voiceIntent', intent, true)
	end
end)
TriggerEvent('chat:addSuggestion', '/setvoiceintent', 'Sets the players voice intent', {
	{
		name = "intent",
		help = "speech is default and enables noise suppression & high pass filter, music disables both of these."
	},
})

-- TODO: Better implementation of this?
RegisterCommand('vol', function(_, args)
	if not args[1] then return end
	setVolume(tonumber(args[1]))
end)
TriggerEvent('chat:addSuggestion', '/vol', 'Sets the radio/phone volume', {
	{ name = "volume", help = "A range between 1-100 on how loud you want them to be" },
})

exports('setAllowProximityCycleState', function(state)
	type_check({ state, "boolean" })
	disableProximityCycle = state
end)

function setProximityState(proximityRange, isCustom)
	local voiceModeData = Cfg.voiceModes[mode]
	MumbleSetTalkerProximity(proximityRange + 0.0)
	LocalPlayer.state:set('proximity', {
		index = mode,
		distance = proximityRange,
		mode = isCustom and "Custom" or voiceModeData[2],
	}, true)
	sendUIMessage({
		-- JS expects this value to be - 1, "custom" voice is on the last index
		voiceMode = isCustom and #Cfg.voiceModes or mode - 1
	})
end

exports("overrideProximityRange", function(range, disableCycle)
	type_check({ range, "number" })
	setProximityState(range, true)
	if disableCycle then
		disableProximityCycle = true
		wasProximityDisabledFromOverride = true
	end
end)

exports("clearProximityOverride", function()
	local voiceModeData = Cfg.voiceModes[mode]
	setProximityState(voiceModeData[1], false)
	if wasProximityDisabledFromOverride then
		disableProximityCycle = false
	end
end)

RegisterCommand('cycleproximity', function()
	-- Proximity is either disabled, or manually overwritten.
	if GetConvarInt('voice_enableProximityCycle', 1) ~= 1 or disableProximityCycle then return end
	local newMode = mode + 1

	-- If we're within the range of our voice modes, allow the increase, otherwise reset to the first state
	if newMode <= #Cfg.voiceModes then
		mode = newMode
	else
		mode = 1
	end

	setProximityState(Cfg.voiceModes[mode][1], false)
	TriggerEvent('pma-voice:setTalkingMode', mode)
end, false)
if gameVersion == 'fivem' then
	RegisterKeyMapping('cycleproximity', 'Cycle Proximity', 'keyboard', GetConvar('voice_defaultCycle', 'F11'))
end

-- local speaker_active = false
-- AddEventHandler('onKeyDown', function(key)
-- 	if key ~= "CAPITAL" then return end
-- 	if not ESX.checkCooldown('slspeaker', 5000) then return end
-- 	local veh = GetVehiclePedIsIn(PlayerPedId())
-- 	if veh ~= 0 then
-- 		if ESX.militaryJobs2[ESX.GetPlayerData().job.name] then
-- 			if not speaker_active then
-- 				TriggerServerEvent('JobSpeaker', true, ESX.Game.GetPlayersToSend(150))
-- 				ESX.ShowNotification('Speaker Active Shod')
-- 				speaker_active = true
-- 				exports["pma-voice"]:overrideProximityRange(50.0, true)
-- 				Citizen.CreateThread(function()
-- 					while speaker_active do
-- 						Citizen.Wait(0)
-- 						local veh = GetVehiclePedIsIn(PlayerPedId())
-- 						if veh == 0 then
-- 							speaker_active = false
-- 							TriggerServerEvent('JobSpeaker', false)
-- 							exports["pma-voice"]:clearProximityOverride()
-- 							ESX.ShowNotification('Speaker Disable Shod')
-- 						end
-- 					end
-- 				end)
-- 			else
-- 				speaker_active = false
-- 				TriggerServerEvent('JobSpeaker', false)
-- 				exports["pma-voice"]:clearProximityOverride()
-- 				ESX.ShowNotification('Speaker Disable Shod')
-- 			end
-- 		end
-- 	end
-- end)

-- function Speak(bool, src)
-- 	if bool then
-- 		TriggerEvent('pname:changePlayerSetting', src, 'nameTag', 'Speaker')
-- 		TriggerEvent('pname:changePlayerSetting', src, 'distance', 150)
-- 		toggleVoice(src, true, 'speaker')
-- 	else
-- 		TriggerEvent('pname:changePlayerSetting', src, 'nameTag', nil)
-- 		TriggerEvent('pname:changePlayerSetting', src, 'distance', nil)
-- 		toggleVoice(src, false, 'speaker')
-- 	end
-- end

-- RegisterNetEvent("esx_speaker:Broadcast")
-- AddEventHandler("esx_speaker:Broadcast", function(bool, src)
-- 	Speak(bool, src)
-- end)