local screenshotWebhook = nil

lib.callback("s_reports:getWebhook", false, function(webhook)
    screenshotWebhook = webhook
end)

lib.callback.register("s_reports:screenshot", function()
    local resultUrl = nil

    exports["screenshot-basic"]:requestScreenshotUpload(
        screenshotWebhook,
        "files[]",
        function(response)
            local data = json.decode(response)

            if data and data.attachments and data.attachments[1] then
                resultUrl = data.attachments[1].proxy_url
            end
        end
    )

    local elapsed = 0
    while not resultUrl and elapsed < 10000 do
        Wait(50)
        elapsed += 50
    end

    return resultUrl
end)
