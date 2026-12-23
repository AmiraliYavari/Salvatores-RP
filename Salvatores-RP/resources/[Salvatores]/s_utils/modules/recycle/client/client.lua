local recycle = false

local function openRecycleMenu()
	if recycle then return end
	local options = {}
	for k, v in pairs(configrecycle.recycle) do
		if ESX.DoesHaveItem(k, 1) then
			table.insert(options, { label = ('%s x%s'):format((ESX.GetItem(k).label or ''), ESX.GetItemCount(k)), args = k })
		end
	end
	if #options == 0 then
		table.insert(options, { label = 'Item Baraye Recycle Vojud Nadard' })
	end
	lib.registerMenu({
		id = 'RecycleMenu1',
		title = 'Recycle',
		options = options,
	}, function(selected, scrollIndex, args)
		if args then
			lib.hideMenu()
			recycle = true
            local success = lib.progressCircle({
                duration = 15000,
                label = 'DarHale Recycle...',
                position = 'bottom',
                useWhileDead = false,
                canCancel = false,
                disable = {
                    move = true,
                    car = true,
                    combat = true
                },
                anim = {
					dict = 'mini@repair',
					clip = 'fixing_a_ped'
				}
            })
            if success then
                recycle = false
				TriggerServerEvent('recycle:server:progress', args)
            else
                recycle = false
            end
		end
	end)
	lib.showMenu('RecycleMenu1')
end

Citizen.CreateThread(function()
	waitForLoad()
	for k, v in pairs(configrecycle.coords) do
		ESX.AddBlipForCoord(v, 0.7, 467, 27, 'Recycle')
		ESX.RegisterPoint(v, 20, 2, 'e', {
				type = 1,
				size = 1.5,
				color = { 42, 255, 0, 255 },
				up = false,
				rotate = false,
				camera = false,
			},
			{
				type = 3,
				text = 'Dokme ~INPUT_CONTEXT~ Jahat Recycle Kardan',
			},
			{
				Enter = function()
					openRecycleMenu()
				end,
				In = nil,
				Out = function()
					lib.hideMenu()
					if recycle then
						recycle = false
						lib.cancelProgress()
					end
				end
			}
        )
	end
end)