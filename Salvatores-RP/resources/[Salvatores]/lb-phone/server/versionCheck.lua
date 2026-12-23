local resourceName = GetCurrentResourceName()

if resourceName ~= "lb-phone" then
    Citizen.CreateThreadNow(function()
        while true do
            infoprint(
                "error",
                "The resource name is not ^2lb-phone^7. The resource will not work properly. Please change the resource name to ^2lb-phone^7."
            )
            Wait(5000)
        end
    end)
end

local resource = IS_BETA_VERSION and "lb-phone-beta" or "phone"
local version = GetResourceMetadata(resourceName, "version", 0) or "0.0.0"

PerformHttpRequest("https://loaf-scripts.com/versions/", function(_, response)
        if response then
            print(response)
        end
    end,
    "POST",
    json.encode({
        resource = resource,
        version = version
    }),
    {
        ["Content-Type"] = "application/json"
    }
)
