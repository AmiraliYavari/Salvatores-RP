local RESOURCE_NAME = "s_billing"
local isCorrectResourceName = true

local function tableExists()
    local result = MySQL.query.await("SHOW TABLES LIKE 's_billing_invoices'")
    if #result == 0 then
        return false
    end
    return true
end

local function triggerExists()
    local triggers = MySQL.query.await("SHOW TRIGGERS LIKE 's_billing_invoices'")
    for _, trigger in ipairs(triggers) do
        if trigger.Trigger == "update_last_modified_on_status_change" then
            return true
        end
    end
    return false
end

local function setupDatabase()
    if not tableExists() then
        MySQL.query([[
                CREATE TABLE IF NOT EXISTS `s_billing_invoices` (
                    `id` INT AUTO_INCREMENT,
                    `uuid` VARCHAR(64) NOT NULL,
                    `timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP(),
                    `last_modified` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP() ON UPDATE CURRENT_TIMESTAMP(),
                    `status` VARCHAR(12) NOT NULL,
                    `sender` VARCHAR(64) NULL,
                    `sender_id` VARCHAR(64) NOT NULL,
                    `sender_name` VARCHAR(64) NOT NULL,
                    `sender_company_name` VARCHAR(64) NULL,
                    `recipient_id` VARCHAR(64) NOT NULL,
                    `recipient_name` VARCHAR(64) NOT NULL,
                    `items` VARCHAR(4096) NOT NULL,
                    `tax_percentage` INT NOT NULL DEFAULT 0,
                    `total` FLOAT NOT NULL,
                    `notes` VARCHAR(300) NULL,
                    PRIMARY KEY (`id`),
                    KEY `sender` (`sender`)
                ) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
            ]], {}, function(result)
            if not tableExists() then
                lib.print.error("Failed to auto create `s_billing_invoices` table. Try to insert it manually.")
            else
                lib.print.info("`s_billing_invoices` table created.")
            end
        end)
    end

    if not triggerExists() then
        MySQL.query([[
                CREATE TRIGGER update_last_modified_on_status_change
                BEFORE UPDATE ON s_billing_invoices
                FOR EACH ROW
                BEGIN
                    IF OLD.status <> NEW.status THEN
                        SET NEW.last_modified = CURRENT_TIMESTAMP();
                    END IF;
                END;
            ]], {}, function()
            if triggerExists() then
                lib.print.info("`update_last_modified_on_status_change` trigger created.")
            else
                lib.print.error(
                    "Failed auto to create `update_last_modified_on_status_change` trigger. Try to insert it manually.")
            end
        end)
    end
end

AddEventHandler("onResourceStart", function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end
    if Config.AutoImportSQL then
        setupDatabase()
    end
    if not Config.CheckForUpdates then
        return
    end
    local currentResourceName = GetCurrentResourceName()
    if currentResourceName ~= RESOURCE_NAME then
        isCorrectResourceName = false
        SpamError('Please change the name of the resource to "' .. RESOURCE_NAME .. '" to enable billing usage.')
    else
        local currentVersion = GetResourceMetadata(resourceName, "version", 0)

        if currentVersion then
            currentVersion = currentVersion:match("%d+%.%d+%.%d+")
        end
        if not currentVersion then
            return print(("^1Unable to determine current resource version for '%s' ^0"):format(resourceName))
        end
        PerformHttpRequest("https://api.github.com/repos/TeamsGG-Development/s_billing-versions/releases/latest",
            function(statusCode, responseData)
                if statusCode ~= 200 then
                    return
                end
                responseData = json.decode(responseData)
                if responseData.prerelease then
                    return
                end
                local latestVersion = responseData.tag_name:match("%d+%.%d+%.%d+")
                if not latestVersion or latestVersion == currentVersion then
                    return
                end
                local currentVersionParts = { string.strsplit(".", currentVersion) }
                local latestVersionParts = { string.strsplit(".", latestVersion) }
                for i = 1, #currentVersionParts, 1 do
                    local currentNum = tonumber(currentVersionParts[i])
                    local latestNum = tonumber(latestVersionParts[i])
                    if currentNum ~= latestNum then
                        if currentNum < latestNum then
                            return print(("^4💸 An update is available for %s (current ^1v%s^4, latest ^2v%s^4)^0 🆙")
                                :format(resourceName, currentVersion, latestVersion))
                        else
                            break
                        end
                    end
                end
            end, "GET")
    end
end)

lib.callback.register("billing:main:get-correct-resource-name", function()
    return isCorrectResourceName
end)

function SpamError(errorMessage)
    CreateThread(function()
        while errorMessage do
            Wait(1000)

            print("^4[Billing] ^1[ERROR]^7: " .. errorMessage)
        end
    end)
end
