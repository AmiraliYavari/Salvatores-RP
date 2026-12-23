Config = {}
-- For more info check https://codem.gitbook.io/codem-documentation/

Config.Theme = 'blvck'                  --
Config.Logo = ''                        -- Default or URL link
Config.BackgroundImage = 'bg_video.mp4' -- default or custom image/video
-- Backgrounds can be found in html/assets/background/
-- Config.BackgroundImage = 'background.png'


-- To display on left menu (must be an image)
-- Supports max 2 images
Config.AlbumsThumbnail = {
    {
        source =
        'https://my.uupload.ir/dl/1L0m4110',
    },
    {
        source =
        'https://my.uupload.ir/dl/kjLp7Jy6',
    },
}

Config.Albums = {
    {
        source =
        'https://my.uupload.ir/dl/1L0m4110',
    },
    {
        source =
        'https://my.uupload.ir/dl/kjLp7Jy6',
    },
    {
        source =
        'https://my.uupload.ir/dl/v9E5KOOr'
    },
    {
        source =
        'https://my.uupload.ir/dl/6E9GaWXp'
    },
    {
        source =
        'https://my.uupload.ir/dl/zby5vKDd'
    },
    {
        source =
        'https://my.uupload.ir/dl/0jOWLXLp'
    },
    {
        source =
        'https://my.uupload.ir/dl/4e0gaKd7'
    },
}


Config.EnableHintMessages = true
Config.HintMessages = {
    {
        text =
        'سلام به سرور سالواتور خوش آمدید, امید وارم لحظاتی خوبی را کنار هم داشته باشیم و یک نقش آفرینی زیبا کنار هم انجام بدیم',
        time = 8000,
    },
    {
        text = 'توجه داشته باشید حتما قبل ورود به سرور قوانین کامل سرور را بخوانید',
        time = 4000,
    },
    {
        text = 'دوستانی که قبلا با صفحه ورود داشتن و الان ندارن و اکانت ریست شده میتوانند با کامند /setuser username pass اکانت قبلی خود را ریکاوری کنید',
        time = 3000,
    }
}

Config.PlayMusicByDefault = true -- if true plays the music when loading screen is active

Config.ButtonLinks = {
    ["website"] = 'https://salvatoresrp.ir',
    ["discord"] = 'https://discord.gg/kSjvDG3FdA',
    ["instagram"] = 'https://www.instagram.com/salvatoresrp.ir',
    ["aparat"] = 'https://www.aparat.com/SalvatoresRP',
}

Config.ServerName = 'Salvatores RolePlay'

Config.Language = {
    ["WELCOME"] = 'WELCOME TO',
    ["INSIDE_CITY"] = 'Salvatores City',
    ["FOOTAGES"] = 'Album',
    ["PATCH_NOTES"] = 'Patch Notes',
    ["PATCH_NOTES_VERSION"] = 'Update Notes V1.0',
    ["LATEST_UPDATES"] = 'Akharin Updates...',
    ["FOLLOW_CITY"] = 'Social Media',


    ["CITY_LOADING"] = 'Lotfan Sabor Bashid, Server Dar Hale Bargozari Mibashad',
    ["SETTINGS"] = 'Settings',
    ["ENABLE_MUSIC"] = 'On/Off Music',
    ["SHOW_MENU"] = 'Show Left Menu',
    ["SHOW_HINT"] = 'show Hint',
    ["SHOW_ALLUI"] = 'Show All UI',



    ["KEYBINDS_INFO"] = 'To see the function of a button, click on that button.',
    ["KEYBINDS_INFO_2"] = 'Some keybindings can be changed in game settings,',
    ["GO_TO"] = 'to change',
    ["FIVEM_SETTINGS"] = 'ESC>Settings>Keybindings>FiveM',
    ["PRESS"] = 'Click',
    ["DOUBLE_PRESS"] = 'Double Click',
    ["COMBINATIONS"] = 'combinations',
    ["KEYBINDS_INFO_3"] = 'Click on a key to see its assignment.',
    ["KEYBINDS_INFO_4"] =
    'Note that these keybindings are shortcuts to commands. There are many commands that do not yet have an assignment in the game.',

    ["COMMANDS"] = 'Commands',
    ["SHOW_ALL"] = 'Show All Commands',
    ["SELECT_COMMAND"] = 'Please choose a command',
    ["DISPLAY_BINDING"] = 'show assignment',
    ["COMMANDS_INFO"] = 'To see the function of a command, click on the command',
    ["HINT"] = 'Salvatores RolePlay',

}

Config.PatchNotes = {}

Config.Keybinds = {
    ["ESC"] = {
        ["pressInfo"] = 'برای بازگشت یا بستن منو ها',
    },
    ["F1"] = {
        ["pressInfo"] = 'باز کردن گوشی',
        ["doublePressInfo"] = false,
    },
    ["F2"] = {
        ["pressInfo"] = 'باز کردن اینوتوری',
    },
    ["F3"] = {
        ["pressInfo"] = 'باز کردن منوی ایموت ها',
    },
    ["F4"] = false,
    ["F5"] = {
        ["pressInfo"] = 'باز کردن منوی گنگ',
    },
    ["F6"] = {
        ["pressInfo"] = 'باز کردن منوی جاب',
    },
    ["F7"] = {
        ["pressInfo"] = 'باز کردن منوی قبض ها',
    },
    ["F8"] = false,
    ["F9"] = false,
    ["F10"] = {
        ["pressInfo"] = 'منوی نمایش اطلاعات سرور',
    },
    ["F11"] = {
        ["pressInfo"] = 'زیاد یا کم کردن برد صدا',
    },
    ["F12"] = false,
    ["“"] = false,
    ["1"] = {
        ["pressInfo"] = 'Inventory Shortcut',
    },
    ["2"] = {
        ["pressInfo"] = 'Inventory Shortcut',
    },
    ["3"] = {
        ["pressInfo"] = 'Inventory Shortcut',
    },
    ["4"] = {
        ["pressInfo"] = 'Inventory Shortcut',
    },
    ["5"] = {
        ["pressInfo"] = 'Inventory Shortcut',
    },
    ["6"] = false,
    ["7"] = false,
    ["8"] = false,
    ["9"] = false,
    ["0"] = {
        ["pressInfo"] = 'عوض کردن خشاب یا اضافه کردن خشاب',
    },
    ["-"] = {
        ["pressInfo"] = 'زدن راهنما ماشین سمت چپ',
    },
    ["+"] = {
        ["pressInfo"] = 'زدن راهنما ماشین سمت راست',
    },
    ["BACKSPACE"] = {
        ["pressInfo"] = 'برای بازگشت یا بستن منو ها / برای روشن شدن چراخ راهنما',
    },
    ["TAB"] = {
        ["pressInfo"] = 'Shows inventory shortcuts',
    },
    ["Q"] = {
        ["pressInfo"] = 'براش روشن کردن یا خاموش کردن چراخ گردان ماشین پلیس / برای عوض کردن رادیو ماشین',
    },
    ["W"] = false,
    ["E"] = false,
    ["R"] = {
        ["pressInfo"] = 'تغییر مود صدای آژیر چراخ گردان - پر کردن تیر اسلحه',
    },
    ["T"] = {
        ["pressInfo"] = 'باز کردن چت',
    },
    ["Y"] = false,
    ["U"] = {
        ["pressInfo"] = 'قفل کردن ماشین',
    },
    ["I"] = false,
    ["O"] = false,
    ["P"] = false,
    ["["] = false,
    ["]"] = false,
    ["ENTER"] = false,
    ["CAPS"] = false,
    ["A"] = false,
    ["S"] = false,
    ["D"] = false,
    ["F"] = {
        ["pressInfo"] = 'برای سوار شدن در وسایل نقیله',
    },
    ["G"] = {
        ["pressInfo"] = 'لنگر کشتی / وقتی مرده باشید برای درخواست آمبولانس',
    },
    ["H"] = false,
    ["J"] = false,
    ["K"] = {
        ["pressInfo"] = 'با نگه داشتن دکمه میتوانید لباس های خود را بپوشید یا در بیارید',
    },
    ["L"] = {
        ["pressInfo"] = 'بستن کمربند داخل وسایل نقیله',
    },
    [";"] = false,
    ["@"] = false,
    ["LSHIFT"] = false,
    ["Z"] = false,
    ["X"] = {
        ["pressInfo"] = 'بالا بردن دست به نشانه تسلیم',
    },
    ["C"] = false,
    ["V"] = false,
    ["B"] = {
        ["pressInfo"] = 'تکون دادن دست چپ برای نشون دادن چیزی',
    },
    ["N"] = {
        ["pressInfo"] = 'در صورت پشت تالک بودن صدا میتوانید با نگه داشتن دکمه حرف بزنید',
    },
    ["M"] = {
        ["pressInfo"] = 'در صورتی که در رادیو باشید میتوانید با افراد داخل رادیو حرف بزنید',
    },
    ["<"] = false,
    [">"] = false,
    ["?"] = false,
    ["RSHIFT"] = false,
    ["LCTRL"] = {
        ["pressInfo"] = 'نشستن / تک چرخ زدن برای موتور',
    },
    ["ALT"] = {
        ["pressInfo"] =
        'منوی چشم برای باز کردن بیشتر منو ها / در صورت فعال بودن چراخ گردان ماشین پلیس میتوانید صدا آژیر فعال یا غیرفعال کنید',
    },
    ["SPACE"] = false,
    ["ALTGR"] = false,
    ["RCTRL"] = {
        ["pressInfo"] = 'دراز کشیدن',
    },
}
-- add only 2 commands here
Config.PreviewCommands = {
    ["hudsettings"] = 'تنظیمات Hud',
    ["shop"] = 'باز کردن منوی فروشگاه سرور',
}

Config.Commands = {
    ["hudsettings"] = 'تنظیمات Hud',
    ["shop"] = 'باز کردن منوی فروشگاه سرور',
    ["help"] = 'باز کردن منوی رهنما',
    ["reloadphone"] = 'ریستارت کردن گوشی',
    ["vr"] = 'ریستارت کردن ویس',
    ["radiolist"] = 'فعال کردن یا غیرفعال کردن نمایش افراد داخل رادیو',
    ["radialmenu"] = 'باز کردن منوی رادیال',
    ["record"] = 'باز کردن منوی راکستار ادیتور',
    ["report"] = 'باز کردن منوی گزارش',
    ["closereport"] = 'بستن گزارش',
    ["timeplay"] = 'نمایش تایم پلی شما',
    ["tabligh"] = 'دادن تبلیغات به ویزل نیوز',
    ["ap"] = 'فعال کردن حالت رانندگی خودکار ماشین در صورت داشتن',
    ["ooc"] = 'چت ooc',
    ["s"] = 'فریاد زدن',
    ["do"] = 'چت do',
    ["me"] = 'چت me',
    ["flist"] = 'نمایش اعضای آنلاین جاب شما',
    ["glist"] = 'نمایش اعضای آنلاین گنگ شما',
    ["fps"] = 'باز کردن منوی اف بی اس بوست',
    ["f"] = 'چت درون اورگانی',
    ["g"] = 'چت درون گنگی',
    ["gooni"] = 'باز کردن منوی گونی',
    ["getcode"] = 'گرفتن کد ورود به سایت',
    ["license"] = 'نمایش مجوز های شما',
    ["clear"] = 'پاک کردن تاریخچه چت',

}
