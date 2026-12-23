Config = {}

Config.newReportSound = true

Config.messageCooldown = 3000

Config.commands = {
    sendReport = 'report',
    viewReports = 'reports'
}

---@class Category
---@field label string
---@field plural string
---@field icon string

Config.categories = {
    {
        label = 'گزارش بازیکن',
        plural = 'گزارش بازیکن',
        icon = 'user'
    },
    {
        label = 'ارتباط با بخش مدریت',
        plural = 'ارتباط با بخش مدریت',
        icon = 'user'
    },
    {
        label = 'گزارش مشکلات سرور',
        plural = 'گزارش مشکلات سرور',
        icon = 'bug'
    },
    {
        label = 'موارد دیگر',
        plural = 'موارد دیگر',
        icon = 'question-circle'
    },
}
