Config = {}
Config.TestCommand = true
Config.DefaultNotificationPosition =
"bottom-left"                                      -- top-left, top-center, top-right, bottom-left, bottom-center, bottom-right
Config.SoundVolume = 0.17
Config.SettingCommand = "notifsettings"

Config.Translation = {
    ["SETTINGS_TEXT"] = 'Please select a position to adjust notification position.',
    ["HIDE_NOTIFY"] = 'Hide Notify',
    ["SHOW_NOTIFY"] = 'Show Notify',
    ["ENABLE_SOUND"] = 'Enable Sound',
    ["DISABLE_SOUND"] = 'Disable Sound',
}

Config.Themes = {
    ["server"] = {
        background = {
            color = 'linear-gradient(180deg, #1B1B1B 0%, rgba(27, 27, 27, 0) 524.5%)',
        },
        title = {
            color = '#E0E0E0',
            textShadow = 'rgba(224, 224, 224, 0.45)',
        },
        iconBox = {
            overlayColor = '#E0E0E0',
            shadow = 'rgba(224, 224, 224, 0.21)',
        },
        timerBar = {
            trailColor = '#E0E0E029',
            color = '#E0E0E0',
            shadow = '0px 0px 27px #E0E0E0',
        },
        defaultHeader = 'SERVER',
        icon = 'server',
    },
    ["system"] = {
        background = {
            color = 'linear-gradient(180deg, #222222 0%, rgba(34, 34, 34, 0) 524.5%)',
        },
        title = {
            color = '#CFCFCF',
            textShadow = 'rgba(207, 207, 207, 0.45)',
        },
        iconBox = {
            overlayColor = '#CFCFCF',
            shadow = 'rgba(207, 207, 207, 0.21)',
        },
        timerBar = {
            trailColor = '#CFCFCF29',
            color = '#CFCFCF',
            shadow = '0px 0px 27px #CFCFCF',
        },
        defaultHeader = 'SYSTEM',
        icon = 'server',
    },
    ["announcement"] = {
        background = {
            color = 'linear-gradient(180deg, #331A00 0%, rgba(51, 26, 0, 0) 524.5%)',
        },
        title = {
            color = '#FFA500',
            textShadow = 'rgba(255, 165, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FFA500',
            shadow = 'rgba(255, 165, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FFA50029',
            color = '#FFA500',
            shadow = '0px 0px 27px #FFA500',
        },
        defaultHeader = 'ANNOUNCEMENT',
        icon = 'announcement',
    },
    ["info"] = {
        background = {
            color = 'linear-gradient(180deg, #0F0F1F 0%, rgba(15, 15, 31, 0) 524.5%)',
        },
        title = {
            color = '#FFFF00',
            textShadow = 'rgba(255, 255, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FFFF00',
            shadow = 'rgba(255, 255, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FFFF0029',
            color = '#FFFF00',
            shadow = '0px 0px 27px #FFFF00',
        },
        defaultHeader = 'INFO',
        icon = 'info',
    },
    ["twitter"] = {
        background = {
            color = 'linear-gradient(180deg, #001F33 0%, rgba(0, 31, 51, 0) 524.5%)',
        },
        title = {
            color = '#1DA1F2',
            textShadow = 'rgba(29, 161, 242, 0.45)',
        },
        iconBox = {
            overlayColor = '#1DA1F2',
            shadow = 'rgba(29, 161, 242, 0.21)',
        },
        timerBar = {
            trailColor = '#1DA1F229',
            color = '#1DA1F2',
            shadow = '0px 0px 27px #1DA1F2',
        },
        defaultHeader = 'TWITTER',
        icon = 'twitter',
    },
    ["phone"] = {
        background = {
            color = 'linear-gradient(180deg, #002200 0%, rgba(0, 34, 0, 0) 524.5%)',
        },
        title = {
            color = '#00FF00',
            textShadow = 'rgba(0, 255, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#00FF00',
            shadow = 'rgba(0, 255, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#00FF0029',
            color = '#00FF00',
            shadow = '0px 0px 27px #00FF00',
        },
        defaultHeader = 'PHONE',
        icon = 'phone',
    },
    ["saved"] = {
        background = {
            color = 'linear-gradient(180deg, #111111 0%, rgba(17, 17, 17, 0) 524.5%)',
        },
        title = {
            color = '#FFFFFF',
            textShadow = 'rgba(255, 255, 255, 0.45)',
        },
        iconBox = {
            overlayColor = '#FFFFFF',
            shadow = 'rgba(255, 255, 255, 0.21)',
        },
        timerBar = {
            trailColor = '#FFFFFF29',
            color = '#FFFFFF',
            shadow = '0px 0px 27px #FFFFFF',
        },
        defaultHeader = 'SAVED',
        icon = 'saved',
    },
    ["error"] = {
        background = {
            color = 'linear-gradient(180deg, #2B0000 0%, rgba(43, 0, 0, 0) 524.5%)',
        },
        title = {
            color = '#FF0000',
            textShadow = 'rgba(255, 0, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FF0000',
            shadow = 'rgba(255, 0, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FF000029',
            color = '#FF0000',
            shadow = '0px 0px 27px #FF0000',
        },
        defaultHeader = 'ERROR',
        icon = 'error',
    },
    ["sms"] = {
        background = {
            color = 'linear-gradient(180deg, #333300 0%, rgba(51, 51, 0, 0) 524.5%)',
        },
        title = {
            color = '#FFD700',
            textShadow = 'rgba(255, 215, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FFD700',
            shadow = 'rgba(255, 215, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FFD70029',
            color = '#FFD700',
            shadow = '0px 0px 27px #FFD700',
        },
        defaultHeader = 'NEW SMS',
        icon = 'sms',
    },
    ["bank"] = {
        background = {
            color = 'linear-gradient(180deg, #001F2F 0%, rgba(0, 31, 47, 0) 524.5%)',
        },
        title = {
            color = '#00BFFF',
            textShadow = 'rgba(0, 191, 255, 0.45)',
        },
        iconBox = {
            overlayColor = '#00BFFF',
            shadow = 'rgba(0, 191, 255, 0.21)',
        },
        timerBar = {
            trailColor = '#00BFFF29',
            color = '#00BFFF',
            shadow = '0px 0px 27px #00BFFF',
        },
        defaultHeader = 'BANK',
        icon = 'bank',
    },
    ["success"] = {
        background = {
            color = 'linear-gradient(180deg, #002F13 0%, rgba(0, 47, 19, 0) 524.5%)',
        },
        title = {
            color = '#00FF66',
            textShadow = 'rgba(0, 255, 102, 0.45)',
        },
        iconBox = {
            overlayColor = '#00FF66',
            shadow = 'rgba(0, 255, 102, 0.21)',
        },
        timerBar = {
            trailColor = '#00FF6629',
            color = '#00FF66',
            shadow = '0px 0px 27px #00FF66',
        },
        defaultHeader = 'SUCCESS',
        icon = 'success',
    },
    ["status"] = {
        background = {
            color = 'linear-gradient(180deg, #020309 0%, rgba(2, 3, 9, 0) 524.5%)',
        },
        title = {
            color = '#FFFFFF',
            textShadow = 'rgba(255, 255, 255, 0.45)',
        },
        iconBox = {
            overlayColor = '#FFFFFF',
            shadow = 'rgba(255, 255, 255, 0.21)',
        },
        timerBar = {
            trailColor = '#FFFFFF29',
            color = '#FFFFFF',
            shadow = '0px 0px 27px #FFFFFF',
        },
        defaultHeader = "STATUS",
        icon = 'status',
    },
    ["police"] = {
        background = {
            color = 'linear-gradient(180deg, #00011A 0%, rgba(0, 1, 26, 0) 524.5%)',
        },
        title = {
            color = '#001AFF',
            textShadow = 'rgba(0, 26, 255, 0.45)',
        },
        iconBox = {
            overlayColor = '#001AFF',
            shadow = 'rgba(0, 26, 255, 0.21)',
        },
        timerBar = {
            trailColor = '#001AFF29',
            color = '#001AFF',
            shadow = '0px 0px 27px #001AFF',
        },
        defaultHeader = 'POLICE',
        icon = 'lspd',
    },
    ["ambulance"] = {
        background = {
            color = 'linear-gradient(180deg, #2C000A 0%, rgba(44, 0, 10, 0) 524.5%)',
        },
        title = {
            color = '#FF003D',
            textShadow = 'rgba(255, 0, 61, 0.45)',
        },
        iconBox = {
            overlayColor = '#FF003D',
            shadow = 'rgba(255, 0, 61, 0.21)',
        },
        timerBar = {
            trailColor = '#FF003D29',
            color = '#FF003D',
            shadow = '0px 0px 27px #FF003D',
        },
        defaultHeader = 'EMS',
        icon = 'ems',
    },
    ["mechanic"] = {
        background = {
            color = 'linear-gradient(180deg, #140021 0%, rgba(20, 0, 33, 0) 524.5%)',
        },
        title = {
            color = '#8F00FF',
            textShadow = 'rgba(143, 0, 255, 0.45)',
        },
        iconBox = {
            overlayColor = '#8F00FF',
            shadow = 'rgba(143, 0, 255, 0.21)',
        },
        timerBar = {
            trailColor = '#8F00FF29',
            color = '#8F00FF',
            shadow = '0px 0px 27px #8F00FF',
        },
        defaultHeader = 'MECHANIC',
        icon = 'lscustom',
    },
    ["taxi"] = {
        background = {
            color = 'linear-gradient(180deg, #000000 0%, rgba(0, 0, 0, 0) 524.5%)',
        },
        title = {
            color = '#FFD700',
            textShadow = 'rgba(255, 215, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FFD700',
            shadow = 'rgba(255, 215, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FFD70029',
            color = '#FFD700',
            shadow = '0px 0px 27px #FFD700',
        },
        defaultHeader = "TAXI",
        icon = 'taxi',
    },
    ["weazel"] = {
        background = {
            color = 'linear-gradient(180deg, #0F0400 0%, rgba(15, 4, 0, 0) 524.5%)',
        },
        title = {
            color = '#FF4500',
            textShadow = 'rgba(255, 69, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FF4500',
            shadow = 'rgba(255, 69, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FF450029',
            color = '#FF4500',
            shadow = '0px 0px 27px #FF4500',
        },
        defaultHeader = "WEAZEL",
        icon = 'weazel',
    },
    ["fbi"] = {
        background = {
            color = 'linear-gradient(180deg, #0F0400 0%, rgba(15, 4, 0, 0) 524.5%)',
        },
        title = {
            color = '#FF4500',
            textShadow = 'rgba(255, 69, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FF4500',
            shadow = 'rgba(255, 69, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FF450029',
            color = '#FF4500',
            shadow = '0px 0px 27px #FF4500',
        },
        defaultHeader = "FBI",
        icon = 'fbi',
    },
    ["government"] = {
        background = {
            color = 'linear-gradient(180deg, #0F0400 0%, rgba(15, 4, 0, 0) 524.5%)',
        },
        title = {
            color = '#FF4500',
            textShadow = 'rgba(255, 69, 0, 0.45)',
        },
        iconBox = {
            overlayColor = '#FF4500',
            shadow = 'rgba(255, 69, 0, 0.21)',
        },
        timerBar = {
            trailColor = '#FF450029',
            color = '#FF4500',
            shadow = '0px 0px 27px #FF4500',
        },
        defaultHeader = "GOVERNMENT",
        icon = 'government',
    },
}
