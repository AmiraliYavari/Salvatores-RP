BillingOpen = false
BillingDisabled = false
AcceptInvoiceOpen = false
Mugshot = nil
local billingData = {
    visible = false,
    jobInfo = {
        name = "",
        label = "",
        isboss = false,
        grade = {
            level = -1,
            name = ""
        },
        payment = 0
    },
    playerData = {
        fullName = "",
        identifier = "",
        money = -1,
        taxPercentage = 0
    },
    companyConfig = {
        name = "",
        jobIdentifier = "",
        create = {},
        cancel = {},
        acceptFirst = false,
        taxPercentage = 0,
        comission = {},
        interest = {
            enabled = false,
            rate = -1,
            maxDays = -1
        }
    }
}

local function getCompanyConfig()
    local companyConfig = Config.Companies[PlayerData.job.name]
    if not companyConfig then
        companyConfig = Config.Companies.other
    end
    return companyConfig
end

function GetPlayerData()
    local playerData = {}
    playerData.fullName = PlayerData.characterName
    playerData.identifier = PlayerData.identifier
    playerData.money = PlayerData.money
    playerData.taxPercentage = Config.PersonalTaxPercentage
    return playerData
end

function OpenBillingMenu()
    if BillingDisabled or IsDead or IsHandcuffed then
        return
    end
    if not lib.callback.await("billing:main:get-correct-resource-name") then
        return
    end
    UpdateData()
    billingData.companyConfig = getCompanyConfig()
    billingData.jobInfo = GetJobInfo()
    billingData.playerData = GetPlayerData()
    billingData.visible = true
    billingData.mugshot = Mugshot
    SendUIAction("billing:set-visible", billingData)
    SetNuiFocus(true, true)
    TriggerScreenblurFadeIn(1000)
    PlayAnimation()
    BillingOpen = true
end

function CloseBillingMenu()
    SendUIAction("billing:set-visible", { visible = false })
    BillingOpen = false
    TriggerScreenblurFadeOut(1000)
    SetNuiFocus(false, false)
    StopAnimation()
end

RegisterNuiCallback("billing:close", function(data, cb)
    cb("ok")
    CloseBillingMenu()
end)

AddEventHandler("onResourceStop", function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end
    if not BillingOpen then
        return
    end
    CloseBillingMenu()
end)
