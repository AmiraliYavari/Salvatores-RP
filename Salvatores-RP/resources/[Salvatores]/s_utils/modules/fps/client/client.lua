RegisterCommand("fps", function()
    local element = {
        { label = "Halat Fps Boost", value = "fps" },
        { label = "Halat Default",   value = "fps2" }
    }
    ESX.UI.Menu.CloseAll()
    ESX.UI.Menu.Open("default", GetCurrentResourceName(), "headbagging",
        {
            title = "Boost FPS Menu",
            align = "top-left",
            elements = element
        },
        function(A, B)
            if A.current.value == "fps" then
                SetTimecycleModifier("yell_tunnel_nodirect")
            elseif A.current.value == "fps2" then
                SetTimecycleModifier()
                ClearTimecycleModifier()
                ClearExtraTimecycleModifier()
            end
        end,
        function(A, B)
            B.close()
        end)
end)
