Config = {
    Framework = "oldesx", -- qb / esx / olqb/ oldesx
    Identifier = "steam", -- steam / discord / license
    MySQL = "oxmysql", -- oxmysql / ghmattimysql / mysql-async

    Command = "giveaway",

    JoinMoneyType = "bank", -- cash / bank

    Notify = function(msg, type, length)
        Framework.ShowNotification(msg, type, length or 5000);
    end
}

Translations = {
    ["CanNotBeNull"] = "هدیه نباید خالی باشد",
    ["CantJoin"] = "Shoma Nmitavanid Dar In Giveaway Sherkat Konid",
    ["InvalidInput"] = "Jahay Khali Ra Por Konid",
    ["NotAdmin"] = "Shoma Dastresi Kafi Nadarid",
    ["AlreadyStarted"] = "Giveaway Dar Hal Anjam Ast Az Ghabl",
    ["GameFull"] = "Giveaway Por Shod",
    ["NoMoney"] = "Poul Kafi Nadarid",
    ["AlreadyJoined"] = "Shoma Ghablan Dar Giveaway Sherkat Kardid",
    ["Success"] = "Giveaway Anjam Shod", 
}