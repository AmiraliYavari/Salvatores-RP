-- -- ==================== Initialize Variables ====================
-- local currentVersion, resourceName, stringLib, stringSplitFunc, versionApiUrl
-- local performHttpFunc, httpCallbackFunc, httpMethod, httpData, httpHeaders, httpOptions

-- local getMetadataFunc = GetResourceMetadata
-- local getResourceNameFunc = GetCurrentResourceName
-- resourceName = getResourceNameFunc()
-- local metadataKey = "version"
-- local metadataIndex = 0
-- currentVersion = getMetadataFunc(resourceName, metadataKey, metadataIndex)

-- getResourceNameFunc = GetCurrentResourceName
-- resourceName = getResourceNameFunc()

-- stringLib = string

-- -- ==================== Function: String Split ====================
-- -- Splits a string into parts based on a delimiter
-- -- @param inputString: The string to split
-- -- @param delimiter: The character(s) to split on (default: ":")
-- -- @return: Table of string parts
-- function stringSplitFunc(inputString, delimiter)
--     local delimiterChar, resultTable, formatFunc, pattern, delimiterPattern
--     local gsubFunc, inputStr, patternStr, insertFunc, matchedPart
--     local currentLength, nextIndex

--     delimiterChar = delimiter or nil
--     if not delimiter then
--         delimiterChar = ":"
--     end

--     resultTable = {}

--     formatFunc = string.format
--     pattern = "([^%s]+)"
--     delimiterPattern = delimiterChar
--     patternStr = formatFunc(pattern, delimiterPattern)

--     inputStr = inputString
--     gsubFunc = inputString.gsub

--     function insertFunc(matchedPart)
--         local tableRef, currentLength, nextIndex
--         tableRef = resultTable
--         currentLength = #tableRef
--         nextIndex = currentLength + 1
--         tableRef = resultTable
--         tableRef[nextIndex] = matchedPart
--     end

--     gsubFunc(inputStr, patternStr, insertFunc)

--     return resultTable
-- end

-- stringLib.split = stringSplitFunc

-- -- ==================== Function: Parse Version String ====================
-- -- Converts version string (e.g., "1.2.3") to a numeric value
-- -- @param versionString: Version string with dots (e.g., "1.2.3")
-- -- @return: Numeric representation of version (e.g., 123)
-- function parseVersionString(versionString)
--     local splitFunc, inputStr, delimiter, versionParts, concatenatedVersion
--     local startIndex, endIndex, step, loopIndex, currentPart, partValue
--     local partString, toNumberFunc, numericVersion

--     inputStr = versionString
--     splitFunc = versionString.split
--     delimiter = "."
--     versionParts = splitFunc(inputStr, delimiter)

--     concatenatedVersion = ""
--     startIndex = 1
--     endIndex = #versionParts
--     step = 1

--     for loopIndex = startIndex, endIndex, step do
--         currentPart = concatenatedVersion
--         partValue = versionParts[loopIndex]
--         partString = currentPart .. partValue
--         concatenatedVersion = partString
--     end

--     toNumberFunc = tonumber
--     numericVersion = toNumberFunc(concatenatedVersion)

--     return numericVersion
-- end

-- -- ==================== Function: Compare Versions ====================
-- -- Compares current version with latest version from GitHub
-- -- @param latestVersion: Version string from GitHub
-- -- @param descriptions: Update descriptions
-- -- @return: Version difference (positive if update available, 0 if same, negative if ahead)
-- -- @return: descriptions
-- function compareVersions(latestVersion, descriptions)
--     local parseFunc, currentVersionStr, currentVersionNum
--     local latestVersionStr, latestVersionNum, versionDiff, desc

--     parseFunc = parseVersionString
--     currentVersionStr = currentVersion
--     currentVersionNum = parseFunc(currentVersionStr)

--     parseFunc = parseVersionString
--     latestVersionStr = latestVersion
--     latestVersionNum = parseFunc(latestVersionStr)

--     versionDiff = latestVersionNum - currentVersionNum
--     desc = descriptions

--     return versionDiff, desc
-- end

-- -- ==================== Main Version Check Logic ====================
-- if currentVersion then
--     versionApiUrl = "https://raw.githubusercontent.com/quasar-scripts/version/main/"
--     local urlPart1 = resourceName
--     local urlPart2 = ".json"
--     versionApiUrl = versionApiUrl .. urlPart1 .. urlPart2

--     performHttpFunc = PerformHttpRequest
--     local requestUrl = versionApiUrl

--     function httpCallbackFunc(statusCode, responseBody, responseHeaders)
--         local printFunc, errorMessage, jsonLib, jsonDecodeFunc, responseData
--         local latestVersion, updateDescriptions, compareFunc, versionDiff, descriptions
--         local messageText, resourceNameStr, messageSuffix, fullMessage
--         local pairsFunc, descriptionsList, iterator, state, control
--         local key, description, descText, descPrefix, descSuffix, descMessage
--         local currentVersionStr, upgradeText, newVersionStr, upgradeMessage
--         local newerVersionText, newerVersionSuffix, newerMessage

--         if 404 == statusCode then
--             printFunc = print
--             errorMessage = "^1API is not available. Unable to check the version.^0"
--             printFunc(errorMessage)
--             return
--         end

--         if 200 == statusCode then
--             jsonLib = json
--             jsonDecodeFunc = jsonLib.decode
--             responseData = jsonDecodeFunc(responseBody)

--             latestVersion = responseData.version
--             updateDescriptions = responseData.descriptions

--             compareFunc = compareVersions
--             versionDiff, descriptions = compareFunc(latestVersion, updateDescriptions)
--             if 0 == versionDiff then
--                 printFunc = print
--                 messageText = "^2You are using the latest version of "
--                 resourceNameStr = resourceName
--                 messageSuffix = "!^0"
--                 fullMessage = messageText .. resourceNameStr .. messageSuffix
--                 printFunc(fullMessage)
--             elseif versionDiff > 0 then
--                 printFunc = print
--                 messageText = "^3New version available for "
--                 resourceNameStr = resourceName
--                 messageSuffix = "!^0"
--                 fullMessage = messageText .. resourceNameStr .. messageSuffix
--                 printFunc(fullMessage)
--                 pairsFunc = pairs
--                 descriptionsList = descriptions
--                 iterator, state, control = pairsFunc(descriptionsList)

--                 for key, description in iterator, state, control do
--                     printFunc = print
--                     descPrefix = "^3- "
--                     descText = description
--                     descSuffix = "^0"
--                     descMessage = descPrefix .. descText .. descSuffix
--                     printFunc(descMessage)
--                 end
--                 printFunc = print
--                 messageText = "^3You have version "
--                 currentVersionStr = currentVersion
--                 upgradeText = ", upgrade to version "
--                 newVersionStr = latestVersion
--                 messageSuffix = "!^0"
--                 upgradeMessage = messageText .. currentVersionStr .. upgradeText .. newVersionStr .. messageSuffix
--                 printFunc(upgradeMessage)
--             else
--                 printFunc = print
--                 newerVersionText = "^1You are using a newer version of "
--                 resourceNameStr = resourceName
--                 newerVersionSuffix = " than the one available on GitHub.^0"
--                 newerMessage = newerVersionText .. resourceNameStr .. newerVersionSuffix
--                 printFunc(newerMessage)
--             end
--         end
--     end

--     httpMethod = "GET"
--     httpData = ""
--     httpHeaders = {}
--     httpOptions = {}
--     performHttpFunc(requestUrl, httpCallbackFunc, httpMethod, httpData, httpHeaders, httpOptions)
-- else
--     local printFunc = print
--     local errorMessage = "Unable to obtain the version of "
--     local resourceNameStr = resourceName
--     local errorSuffix = ". Make sure it is defined in your fxmanifest.lua."
--     local fullErrorMessage = errorMessage .. resourceNameStr .. errorSuffix
--     printFunc(fullErrorMessage)
-- end