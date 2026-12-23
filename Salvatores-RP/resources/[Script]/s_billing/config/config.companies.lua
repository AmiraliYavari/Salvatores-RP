Config = Config or {}

Config.Government = {}

Config.Government.CollectTax = true
Config.Government.Account = 'government'
Config.Companies = {
    ["other"] = {
        name = 'other',
        jobIdentifier = 'other',
        create = { '__personal' },
        cancel = {},
        acceptFirst = true,
        comission = {},
        taxPercentage = 10,
        forcePay = false,
        interest = {
            enabled = false,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = false,
        defaultInvoiceItems = {},
    },
    ["police"] = {
        name = 'Police Department',
        jobIdentifier = 'police',
        create = { -1, },
        cancel = { 9, 10, 11, 12, 13, 14, 15, 16 },
        acceptFirst = true,
        taxPercentage = 10,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = false,
        defaultInvoiceItems = {
            {
                key = "speeding",
                label = "Speeding",
                price = 100,
                quantity = 1,
                priceChange = false,
                quantityChange = false
            },
        }
    },
    ["mechanic"] = {
        name = 'Mechanic Department',
        jobIdentifier = 'mechanic',
        create = { -1, },
        cancel = { 9, 10, 11, 12, 13, 14, 15, 16 },
        acceptFirst = true,
        taxPercentage = 10,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {
        }
    },
    ["ambulance"] = {
        name = 'Medical Department',
        jobIdentifier = 'ambulance',
        create = { -1, },
        cancel = { 9, 10, 11, 12, 13, 14, 15, 16 },
        acceptFirst = true,
        taxPercentage = 10,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["taxi"] = {
        name = 'Taxi Department',
        jobIdentifier = 'taxi',
        create = { -1, },
        cancel = { 9, 10, 11, 12, 13, 14, 15, 16 },
        acceptFirst = true,
        taxPercentage = 10,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    -- Basic
    ["oclub"] = {
        name = 'Ocean Club',
        jobIdentifier = 'oclub',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["catcafe"] = {
        name = 'Cat Cafe',
        jobIdentifier = 'catcafe',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["bahamas"] = {
        name = 'Bahamas',
        jobIdentifier = 'bahamas',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["bmachine"] = {
        name = 'Bean Machine',
        jobIdentifier = 'bmachine',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["casino"] = {
        name = 'Casino',
        jobIdentifier = 'casino',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["hookah"] = {
        name = 'Hookah',
        jobIdentifier = 'hookah',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["lost"] = {
        name = 'Lost',
        jobIdentifier = 'lost',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["tequilala"] = {
        name = 'Tequilala',
        jobIdentifier = 'tequilala',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["vanilla"] = {
        name = 'Vanilla',
        jobIdentifier = 'vanilla',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["secret"] = {
        name = 'Secret Club',
        jobIdentifier = 'secret',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
    ["mexico"] = {
        name = 'Mexico Club',
        jobIdentifier = 'mexico',
        create = { -1, },
        cancel = { 4 },
        acceptFirst = true,
        taxPercentage = 15,
        companyReceiveTax = false,
        comission = {
            {
                grade = -1,
                percentage = 50
            }
        },
        forcePay = true,
        interest = {
            enabled = true,
            rate = 10,
            maxDays = 30,
        },
        allowCustomItems = true,
        defaultInvoiceItems = {},
    },
}



--[[
    name               : نام نمایش داده شده شرکت یا شغل

    jobIdentifier      : شناسه شغل برای فیلتر و پردازش فاکتورها

    create             : لیست سطوح کارمندی که اجازه ساخت فاکتور دارند
                         -1 یعنی همه'__personal' یعنی فاکتور شخصی

    cancel             : لیست سطوح کارمندی که اجازه لغو فاکتور دارند
                         -1 یعنی همه

    acceptFirst        : نیاز به تایید قبل از ثبت فاکتور
                         TRUE  -> فاکتور قبل از unpaid شدن باید توسط دریافت‌کننده تایید شود
                         FALSE -> فاکتور مستقیم unpaid ثبت می‌شود

    comission          : جدول کمیسیون کارمندان بر اساس سطح شغلی
                         مثال: { { grade = 4 or -1, percentage = 50 } }
                         یعنی سطح ۴ کارمند ۵۰٪ کمیسیون دریافت می‌کند و بقیه به شرکت می‌رود

    taxPercentage      : درصد مالیات روی فاکتور

    companyReceiveTax  : دریافت مالیات توسط شرکت
                         TRUE  -> شرکت خودش مالیات را دریافت می‌کند
                         FALSE -> مالیات به حساب دولتی یا حساب مشخص شده می‌رود

    forcePay           : پرداخت اجباری توسط مامور اجرایی
                         TRUE  -> مامور اجرایی می‌تواند فاکتور معوقه را اجباری پرداخت کند
                         FALSE -> فقط دریافت‌کننده می‌تواند پرداخت کند

    interest           : تنظیمات بهره برای فاکتورهای معوقه
        enabled        : فعال بودن بهره
        rate           : درصد بهره
        maxDays        : حداکثر روز قبل از اعمال بهره

    allowCustomItems   : اجازه اضافه کردن آیتم دلخواه
                         TRUE  -> کارمند می‌تواند آیتم دلخواه اضافه کند
                         FALSE -> فقط آیتم‌های پیشفرض قابل استفاده هستند

    defaultInvoiceItems: آیتم‌های پیشفرض فاکتور
                         مثال:
                         defaultInvoiceItems = {
                                    {
                                     key = "speeding", -- Item key
                                     label = "Speeding", -- Display label
                                     price = 100,     -- Item price
                                     quantity = 1,    -- Quantity
                                     priceChange = false, -- Whether price can be changed (from config)
                                     quantityChange = false
                                    },
                                 }
                         نکته: اگر allowCustomItems = TRUE باشد، کارمند می‌تواند آیتم‌های دلخواه خود را علاوه بر آیتم‌های پیشفرض اضافه کند
]]
