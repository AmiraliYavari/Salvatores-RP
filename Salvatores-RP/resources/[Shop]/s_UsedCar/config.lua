Config = {}


Config.Mysql = "oxmysql"   --- oxmysql, ghmattimysql, mysql-async

Config.ESX_1_9_0 = false    
Config.GetSharedObject = 'esx:getSharedObject'  


Config.BuyWithBank = false  
Config.Commission_Percentage = 10 ---The default amount is 10%, that is, the money that is credited to the car owner's account is reduced by 10%

Config.UsedMarket = {
    pedcoords = vector4(-56.834819793701, -1098.7476806641, 25.422330856323, 25.567827224731),
    pedModel = 'a_m_y_business_01',
    markercoord = vector3(-57.235652923584, -1097.29296875, 25.422338485718),
    markerConfig = {
        Type = 1,
        rgb = { r = 255, g = 255, b = 0 }
    },
    blip = {
        enabled = false,
        color = 48,
        name = 'Used Car Market',
        scale = 1.0,
        sprite = 524
    }
}

Config.Coordinates = {
    SpawnVehicleBUY = {
        coord = vector3(-10.687877655029, -1098.7456054688, 26.672069549561),
        heading = 156.90705871582
    },
    SpawnTestVehicle = {
        coord = vec3(-844.724121, -3370.814453, 13.944473),
        heading = 332.188232
    },
    SpawnPreviewVehicle = {
        coord = vector3(-43.035690307617, -1098.615234375, 26.422353744507),
        heading = 69.159294128418
    },
}

Config.Ui = {
    ['روز یعنی چه؟'] = {
        'وقت شما برای تبلیغ است. اگر ماشین شما فروخته نشود، در طول روزی که انتخاب کرده اید به گاراژ شما باز می گردد'
    },
    ['کمیسیون فروش؟'] = {
        'پورسانت فروش پس از فروش 10 درصد است، یعنی مبلغی که وارد می کنید 10 درصد کاهش می یابد و پس از فروش به حساب شما واریز می شود.'
    },
    ['حتما بخوانید'] = {
        'پس از درج آگهی خودروی شما از شهر خارج شده و به گاراژ نمایندگی خودرو منتقل می شود و پس از پایان دوره فروش به گاراژ شما باز می گردد. همچنین تبلیغ شما قابل ویرایش یا حذف نیست بنابراین حتما در گذاشتن اگهی دقت کنید'
    },

}

Config.Local = {
    ['1'] = 'Mashin Shoma Toye Car Shop Forekhte Shod Be Ghaymat $',
    ['2'] = 'Press ~INPUT_CONTEXT~ To Open ~y~Seller Car',
}

function helptext(str)
	SetTextComponentFormat("STRING")
	AddTextComponentString(str)
	DisplayHelpTextFromStringLabel(0, 0, 1, -1)
end