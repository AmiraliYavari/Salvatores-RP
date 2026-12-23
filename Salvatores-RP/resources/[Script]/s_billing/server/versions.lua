CreateThread(function()
    if not Config.CheckForUpdates then
        return
    end

    local resourceName = GetCurrentResourceName()

    local currentVersion = GetResourceMetadata(resourceName, "version", 0)

    local downloadUrl = "https://keymaster.fivem.net/asset-grants"

    local versionUrl = "https://raw.githubusercontent.com/TeamsGG-Development/tgg-versions/main/" ..
    resourceName .. ".txt"

    PerformHttpRequest(versionUrl, function(errorCode, resultData, resultHeaders)
        if not resultData then
            print("^1Version check disabled because github is having issues.^0")

            return
        end

        local versionData = json.decode(resultData:sub(1, -2))

        local function isNewerVersion(newVersionTable, currentVersionTable)
            for i = 1, #newVersionTable, 1 do
                local newNum = tonumber(newVersionTable[i])

                local currentNum = tonumber(currentVersionTable[i])

                if newNum > currentNum then
                    return true
                elseif newNum < currentNum then
                    return false
                end
            end

            return false
        end

        local versions = {}

        versions.current_table = { string.match(currentVersion, "(%d+)%.(%d+)%.(%d+)") }

        versions.new_table = { string.match(versionData.version, "(%d+)%.(%d+)%.(%d+)") }

        if isNewerVersion(versions.new_table, versions.current_table) then
            local currentVersionStr = ""

            local newVersionStr = ""

            for index, currentPart in ipairs(versions.current_table) do
                local newPart = versions.new_table[index]

                if currentPart == newPart then
                    currentVersionStr = currentVersionStr .. "^5" .. currentPart .. ".^0"

                    newVersionStr = newVersionStr .. "^5" .. newPart .. ".^0"
                else
                    currentVersionStr = currentVersionStr .. "^1" .. currentPart .. ".^0"

                    newVersionStr = newVersionStr .. "^2" .. newPart .. ".^0"
                end
            end

            currentVersionStr = currentVersionStr:sub(1, -4)

            newVersionStr = newVersionStr:sub(1, -4)

            print(string.format([[

^0[^3WARNING^0] ^0%s is ^1OUTDATED^0!

^0[^3WARNING^0] Your Version: %s^0

^0[^3WARNING^0] Latest Version: %s^0

^0[^3WARNING^0] Notes: ^5%s^0.

^0[^3WARNING^0] Download: ^3%s^0

^0[^3WARNING^0] Changelog: ^3%s^0]],

                resourceName,

                currentVersionStr,

                newVersionStr,

                versionData.notes,

                downloadUrl,

                versionData.discordLink

            ))
        end
    end, "GET")
end)
