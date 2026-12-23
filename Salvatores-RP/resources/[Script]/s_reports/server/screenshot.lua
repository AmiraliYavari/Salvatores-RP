local webhookRequestCache = {}

lib.callback.register("s_reports:getWebhook", function(source)
    if webhookRequestCache[source] then
        return
    end
    webhookRequestCache[source] = true
    local webhook = SvConfig.screenshotWebhook
    if not webhook or webhook == "WEBHOOK_HERE" then
        warn("Missing screenshot webhook.")
    end

    return webhook
end)


function GetScreenshot(playerId)
    return lib.callback.await("s_reports:screenshot", playerId)
end
