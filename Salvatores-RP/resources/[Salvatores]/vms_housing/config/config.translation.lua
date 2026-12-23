Config = Config or {}

-- ▀█▀ █▀▄ ▄▀▄ █▄ █ ▄▀▀ █   ▄▀▄ ▀█▀ ██▀
--  █  █▀▄ █▀█ █ ▀█ ▄██ █▄▄ █▀█  █  █▄▄
Config.Language = 'EN' -- 'EN' / 'DE' / 'FR' / 'ES' / 'PT' / 'PL' / 'IT' / 'CZ' / 'SV'

Config.Translate = {
    ['EN'] = {
        ['control.gizmo:select'] = "Gizmo Select",
        ['control.gizmo:translation'] = "Gizmo Translation",
        ['control.gizmo:rotation'] = "Gizmo Rotation",
        
        -- Blips:
        ['blip.motel'] = "Motel",
        ['blip.building'] = "Apartment",
        ['blip.house_owner'] = "Owned Property",
        ['blip.house_renter'] = "Rented Property",
        ['blip.house_key_holder'] = "Owned Property",
        ['blip.house_for_sale'] = "Property For Sale",
        ['blip.marketplace'] = "Property Marketplace",
        ['blip.alarm'] = "House Alarm",

        -- Target Main:
        ['target.marketplace'] = "House Marketplace",
        ['target.view_house'] = "View Offer",
        ['target.enter'] = "Enter",
        ['target.exit'] = "Exit",
        ['target.garage'] = "Garage",
        ['target.wardrobe'] = "Wardrobe",
        ['target.storage'] = "Storage",
        ['target.manage'] = "Manage",
        ['target.furniture'] = "Furniture",
        ['target.toggle_light'] = "Toggle Light",
        ['target.toggle_lock'] = "Toggle Lock",
        ['target.toggle_lock_door'] = "Toggle Lock",
        ['target.doorbell'] = "Ring the Doorbell",
        ['target.door_peephole'] = "Peephole",
        ['target.lockpick'] = "Lockpick",
        ['target.lockdown'] = "Lockdown",
        ['target.removeseal'] = "Remove Police Seal",
        ['target.raid'] = "Raid",
        ['target.complete_raid'] = "Close Doors",
        ['target.enter_underground_parking'] = "Enter parking (Floor -%s)",
        ['target.emergency_exit'] = "Emergency Exit",

        -- Furniture Interactable:
        ['target.interactable:delivery'] = 'Unpack',
        ['target.interactable:wardrobe'] = 'Wardrobe',
        ['target.interactable:storage'] = 'Storage',
        ['target.interactable:safe'] = 'Safe',
        ['target.interactable:device'] = 'Laptop',

        -- Static Interactable:
        ['target.interactable:sink'] = 'شستن دست',
        ['target.interactable:sink_drink'] = 'خوردن اب',
        ['target.interactable:shower'] = 'دوش گرفتن',

        -- General:
        ['notify.wait'] = "Try again in a while...",
        ['notify.not_allowed'] = "You are not allowed to do that!",
        ['notify.not_enough_money'] = "You don't have enough money!",
        ['notify.reached_properties_limit'] = "You have reached properties limit!",
        
        -- Property:
        ['notify.property:purchased'] = "You've bought this property for $%s.",
        ['notify.property:rented_monthly'] = "You're now renting this property for $%s per month.",
        ['notify.property:rented_weekly'] = "You're now renting this property for $%s per week.",
        ['notify.property:already_owned'] = "You already own this property.",
        ['notify.property:marketplace_blocked_by_renter'] = "You cannot access the marketplace while this property is rented out.",
        ['notify.property:cannot_sell_with_renter'] = "You cannot sell the property while it's rented.",
        ['notify.property:sold_property'] = "You have successfully sold the property for $%s.",
        ['notify.property:purchased_theme'] = "You purchased theme %s for $%s.",
        ['notify.property:purchased_furniture'] = "You purchased furniture %s for $%s.",
        ['notify.property:ordered_furniture'] = "You have ordered furniture %s for $%s.",
        ['notify.property:reached_furniture_limit'] = "You have reached furniture limit!<br>Sell your current furniture or upgrade Furniture Limit.",
        ['notify.property:no_electricity'] = "You cannot turn on the lights - there's no electricity. Please pay your bills!",
        ['notify.property:purchased_upgrade'] = "You purchased the upgrade: %s for $%s.",
        ['notify.property:purchased_upgrade_free'] = "You received the upgrade: %s for free.",
        ['notify.property:marketplace_offer_added'] = "The property has been listed on the marketplace.",
        ['notify.property:marketplace_offer_updated'] = "The property offer has been updated.",
        ['notify.property:marketplace_offer_removed'] = "The property has been removed from the marketplace.",
        ['notify.property:marketplace_photomode_on'] = "Photo mode enabled.",
        ['notify.property:marketplace_photomode_off'] = "Photo mode disabled.",
        ['notify.property:paid_services'] = "You paid $%s for utility bills from period %s.",
        ['notify.property:paid_rent'] = "You paid $%s for the rent of period %s.",
        ['notify.property:rent_terminated_now'] = "The rental contract has been terminated immediately.",
        ['notify.property:rent_termination_scheduled'] = "The rental contract will end at the end of current month.",
        ['notify.property:rent_termination_cancelled'] = "The rental termination has been cancelled.",
        ['notify.property:wardrobe_moved'] = "You have updated the wardrobe location.",
        ['notify.property:storage_moved'] = "You have updated the storage location.",
        ['notify.property:already_have_keys'] = "This player already holds the keys to this property.",
        ['notify.property:added_keys'] = "You have passed on the key for %s.",
        ['notify.property:player_dont_have_keys'] = "This player does not hold the keys to the property.",
        ['notify.property:removed_keys'] = "You took the keys from the %s.",
        ['notify.property:reached_keys_limit'] = "You have reached keys limit!",
        ['notify.property:reached_permissions_limit'] = "You have reached players with permissions limit!",
        ['notify.property:moved_out'] = "You have successfully moved out. The rental has been terminated.",

        -- Cameras:
        ['notify.cameras:no_cameras_installed'] = "You don't have any cameras installed.",

        -- Furniture:
        ['notify.furniture:removed'] = "Furniture #%s removed.",
        ['notify.furniture:sold'] = "Furniture #%s sold for $%s",
        ['notify.furniture:cannot_sold'] = "This furniture cannot be sold.",
        ['notify.furniture:you_are_in_furniture_mode'] = "You cannot do this because you are in furniture mode.",
        ['notify.furniture:cannot_place_inside'] = "You cannot place this furniture inside the property.",
        ['notify.furniture:inside_disabled'] = "This property does not allow furniture inside.",
        ['notify.furniture:cannot_place_outside'] = "You cannot place this furniture outside the property.",
        ['notify.furniture:outside_disabled'] = "This property does not allow outdoor furniture.",
        ['notify.furniture:no_outdoor_area'] = "This property does not have an outdoor area.",
        ['notify.furniture:outside_zone'] = "You cannot place furniture outside of the property zone.",
        ['notify.furniture:mode_cooldown'] = "You need to wait before changing mode again.",

        -- Doors:
        ['notify.doors:wait'] = "You can't open and close the door so often.",

        -- Contract:
        ['notify.contract:player_too_far'] = "The target player is too far away to sign the contract.",
        ['notify.contract:sent'] = "You have sent a property contract to %s.",
        ['notify.contract:canceled'] = "The player has not signed a contract.",
        ['notify.contract:seller_too_far'] = "The other player is too far away to finalize the contract.",
        ['notify.contract:purchased_from_player'] = "You have purchased the property from %s.",
        ['notify.contract:sold_to_player'] = "You have successfully sold the property to %s.",
        ['notify.contract:rented_to_player'] = "You have successfully rented the property to %s.",
        ['notify.contract:started_rent_from_player'] = "You have rented the property from %s.",
        ['notify.contract:already_rented'] = "This property is already rented by another player.",

        -- Marketplace:
        ['notify.marketplace:started_rent'] = "You have started renting the property from the marketplace.",
        ['notify.marketplace:purchased'] = "You have purchased the property from the marketplace.",
        ['notify.marketplace:rented'] = "Your property has been rented through the marketplace. It was rented by %s.",
        ['notify.marketplace:sold'] = "Your property has been sold through the marketplace. It was purchased by %s.",
        ['notify.marketplace:marked_on_gps'] = "Marked property on GPS.",

        -- Raid:
        ['notify.raid:anti_burglary_doors'] = "You can't raid this property. It is protected by anti-burglary doors.",
        ['notify.raid:missing_job'] = "You don't have the required job to raid this property.",
        ['notify.raid:missing_item'] = "You are missing a required item to perform the raid.",
        ['notify.raid:failed_due_to_anti_burglary'] = "Your attempt to break in has failed. The anti-burglary doors resisted the intrusion.",

        -- Safe:
        ['notify.safe:cannot_set_same_pin'] = "You cannot set the same PIN as the current one.",
        ['notify.safe:wrong_old_pin_was_entered'] = "The old PIN you entered is incorrect.",
        ['notify.safe:changed_pin'] = "PIN changed from %s to %s.",

        -- Lockpick:
        ['notify.lockpick:alarm_start'] = "Alarm triggered! Lockpicking attempt detected.",
        ['notify.lockpick:alarm_success'] = "Alarm triggered! The lock has been picked.",
        ['notify.lockpick:alarm_failed'] = "Alarm triggered! Lockpicking attempt failed.",
        ['notify.lockpick:missing_item'] = "You don't have a lockpick in your inventory!",

        -- Lockdown:
        ['notify.lockdown:missing_item'] = "You don't have the required item in your inventory!",

        -- Permissions:
        ['notify.permissions:cannot_remove_owner'] = "You cannot remove the owner's permissions.",
        ['notify.permissions:cannot_remove_self'] = "You cannot remove your own permissions.",
        ['notify.permissions:error'] = "An error has occurred.",

        -- Creator:
        ['notify.creator:out_of_zone'] = "You can't set it outside the yard zone!",
    },
}

TRANSLATE = function(name, ...)
    if Config.Translate[Config.Language] then
        if ... then
            return Config.Translate[Config.Language][name]:format(...)
        else
            return Config.Translate[Config.Language][name]
        end
    else
        if ... then
            return Config.Translate['EN'][name]:format(...)
        else
            return Config.Translate['EN'][name]
        end
    end
end
