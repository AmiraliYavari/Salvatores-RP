-- ==================== Initialize Webhooks Table ====================
local webhooksTable, addEventFunc, resourceStartEvent

webhooksTable = Webhooks
if not webhooksTable then
    webhooksTable = {}
end
Webhooks = webhooksTable

-- ==================== Function: Send Webhook ====================
-- Sends a formatted message to a Discord webhook
-- @param webhookUrl: The Discord webhook URL
-- @param title: Title of the embed message
-- @param color: Color code for the embed (decimal format)
-- @param description: Main content/description of the message
function sendWebhookMessage(webhookUrl, title, color, description)
    local webhookLink, warningFunc, warningMessage, embedData, osLib
    local dateFunc, dateFormat, currentDateTime, embedsArray, embedObject
    local embedColor, embedTitle, descriptionText, descriptionContent
    local descriptionSuffix, fullDescription, footerObject, footerDateTime
    local footerSuffix, footerText, performHttpFunc, requestUrl, callbackFunc
    local httpMethod, jsonLib, encodeFunc, requestBody, jsonData, headersTable

    -- Check if webhook link is configured
    webhookLink = Webhooks.Link
    if "" == webhookLink then
        warningFunc = Warning
        warningMessage = "No webhook found please enable them in server/custom/misc/*.lua."
        return warningFunc(warningMessage)
    end

    -- Initialize embed data structure
    embedData = {}

    -- Get current server date/time
    osLib = os
    dateFunc = osLib.date
    dateFormat = "%c"
    currentDateTime = dateFunc(dateFormat)

    -- Create embeds array
    embedsArray = {}

    -- Create embed object
    embedObject = {}
    embedObject.color = color
    embedObject.title = title

    -- Build description
    descriptionText = ""
    descriptionContent = description
    descriptionSuffix = ""
    fullDescription = descriptionText .. descriptionContent .. descriptionSuffix
    embedObject.description = fullDescription

    -- Create footer with timestamp
    footerObject = {}
    footerDateTime = currentDateTime
    footerSuffix = " (Server Time)."
    footerText = footerDateTime .. footerSuffix
    footerObject.text = footerText
    embedObject.footer = footerObject

    -- Add embed to embeds array
    embedsArray[1] = embedObject

    -- Perform HTTP request to Discord webhook
    performHttpFunc = PerformHttpRequest
    requestUrl = webhookUrl

    -- Empty callback function (we don't need to process the response)
    function callbackFunc(statusCode, responseBody, responseHeaders)
    end

    httpMethod = "POST"

    -- Encode request body as JSON
    jsonLib = json
    encodeFunc = jsonLib.encode
    requestBody = {}
    requestBody.embeds = embedsArray
    jsonData = encodeFunc(requestBody)

    -- Set headers
    headersTable = {}
    headersTable["Content-Type"] = "application/json"

    -- Execute HTTP request
    performHttpFunc(requestUrl, callbackFunc, httpMethod, jsonData, headersTable)
end

-- Assign function to global
SendWebhook = sendWebhookMessage

-- ==================== Event Handler: Resource Start ====================
addEventFunc = AddEventHandler
resourceStartEvent = "onResourceStart"

function resourceStartHandler(resourceName)
    local getCurrentResourceFunc, currentResourceName, missingWebhooks
    local pairsFunc, webhooksConfig, iterator, state, control
    local webhookKey, webhookValue, tableLib, insertFunc, missingList
    local webhookName, missingCount, warningMessage, tableConcatFunc
    local missingWebhooksList, separator, concatenatedList, messageSuffix
    local warningFunc, printFunc, infoPrefix, resourceNameStr, successSuffix, successMessage

    -- Get current resource name
    getCurrentResourceFunc = GetCurrentResourceName
    currentResourceName = getCurrentResourceFunc()

    -- Only proceed if this is our resource starting
    if resourceName ~= currentResourceName then
        return
    end

    -- Initialize list for missing webhooks
    missingWebhooks = {}

    -- Check all webhooks for missing configurations
    pairsFunc = pairs
    webhooksConfig = Webhooks
    iterator, state, control = pairsFunc(webhooksConfig)

    for webhookKey, webhookValue in iterator, state, control do
        if "" == webhookValue then
            tableLib = table
            insertFunc = tableLib.insert
            missingList = missingWebhooks
            webhookName = webhookKey
            insertFunc(missingList, webhookName)
        end
    end

    -- Check if any webhooks are missing
    missingCount = #missingWebhooks
    if missingCount > 0 then
        -- Build warning message with list of missing webhooks
        warningMessage = "Missing webhooks: "
        tableConcatFunc = table.concat
        missingWebhooksList = missingWebhooks
        separator = ", "
        concatenatedList = tableConcatFunc(missingWebhooksList, separator)
        messageSuffix = ". Please enable them in server/custom/misc/*.lua."
        warningMessage = warningMessage .. concatenatedList .. messageSuffix

        warningFunc = Warning
        warningFunc(warningMessage)
        return
    end

    -- Print success message if resource started successfully
    if resourceName == currentResourceName then
        printFunc = print
        infoPrefix = "^7[^2INFO^7]: "
        resourceNameStr = currentResourceName
        successSuffix = " initiated successfully."
        successMessage = infoPrefix .. resourceNameStr .. successSuffix
        printFunc(successMessage)
    end
end

addEventFunc(resourceStartEvent, resourceStartHandler)
