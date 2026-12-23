-- local pedEntities = {}

-- CreateThread(function()
--     for i, v in ipairs(Config.shops) do
--         local model = joaat(v.model)
--         RequestModel(model)
--         while not HasModelLoaded(model) do
--             Wait(10)
--         end

--         local ped = CreatePed(4, model, v.coords.x, v.coords.y, v.coords.z, v.coords.w or 0.0, false, false)
--         SetEntityHeading(ped, v.coords.w or 0.0)
--         FreezeEntityPosition(ped, true)
--         SetEntityInvincible(ped, true)
--         SetBlockingOfNonTemporaryEvents(ped, true)
--         SetPedDiesWhenInjured(ped, false)
--         SetPedCanPlayAmbientAnims(ped, true)

--         if v.scenario then
--             TaskStartScenarioInPlace(ped, v.scenario, 0, true)
--         end

--         pedEntities[i] = ped

--         exports.ox_target:addLocalEntity(ped, {
--             {
--                 name = 'arcade_buytoken_' .. i,
--                 label = 'خرید توکن',
--                 icon = v.icon or 'fa-solid fa-coins',
--                 distance =1.0,
--                 onSelect = function(data)
--                     ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'buy_tokens', {
--                         title = 'Enter Token Amount $'.. Config.TokenPrice
--                     }, function(amountData, menu)
--                         local amount = tonumber(amountData.value)
--                         if amount == nil or amount <= 0 then
--                             ESX.ShowNotification('Invalid amount')
--                         else
--                             menu.close()
--                             TriggerServerEvent('s_arcade:server:buyToken', amount)
--                         end
--                     end, function(data, menu)
--                         menu.close()
--                     end)
--                 end
--             }
--         })
--     end
-- end)


-- AddEventHandler('onResourceStop', function(resourceName)
--     if resourceName == GetCurrentResourceName() then
--         for _, ped in pairs(pedEntities) do
--             if DoesEntityExist(ped) then
--                 DeleteEntity(ped)
--             end
--         end
--     end
-- end)
