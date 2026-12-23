ConfigAnchor = {}

-- Anchor Settings
ConfigAnchor.Anchor = {
    TooFast = {
        Enabled = true, -- Enable/Disable "Too fast" (true/false)
        MaxSpeed = 5 -- The speed in mph for the boat to anchor
    },

    Audio = {
        AnchorOn = "BODY_FALL_DIVE_WATER_MASTER", -- The audio for when the anchor is dropped
        AnchorOff = "UNDER_WATER_COME_UP", -- The audio for when the anchor is picked up
    },

    -- Vehicles that can use the anchor. Boats are already included. (Add the spawncode)
    AllowedVehicles = {} -- Note: Using vehicles that are not boats might not work properly.


}