Config = {}

Config.BlacklistItems = {
    "cash",
    "carkey",
}

Config.Config_General = {
    -- Examples percentage: 0.1 = 10%, 0.2 = 20%, 1.0 = 100%
    -- Extra percentage fee at time of purchase
    application_fee = 0.1,
}

Config.Config_NPC = {
    Enabled = true,
    Model = "s_m_o_busker_01",
    Animation = true,

    Coords = {
        { coords = vec3(501.775085, 5604.109863, 797.909424), heading = 354.344666 },
    },

    Enabled_Blip = true,
    blip = 383,
    blip_color = 5,
    blip_name = "Black Market",
}

WEBHOOK = {
    DISCORD_URL        = "",
    DISCORD_TITLE      = "Log MarketPlace",
    COLOR              = 3066993,

    DISCORD_NAME       = "Legendary Team",
    DISCORD_AVATAR     = "https://imgur.com/m9NNHQV.png",

    SIMBOL_IMG         = 'https://cdn.pixabay.com/photo/2018/08/25/09/27/shop-3629607_1280.png',
    HEIGHT_SIMBOL      = '10',
    WIDTH_SIMBOL       = '10',

    DISCORD_IMAGE      = "https://imgur.com/m9NNHQV.png",
    DISCORD_FOOTER     = "Legendary Team",
    DISCORD_FOOTER_IMG = "https://imgur.com/m9NNHQV.png",
}

Translate = {
    TR_TITLE_WHITE = "MARKET",
    TR_TITLE_YELLOW = "PLACE",
    TR_PRODUCTS = "PRODUCTS",
    TR_MYADS = "MY ADS",
    TR_NEWAD = "NEW AD",
    TR_SOLD = "SOLD",
    TR_SORTBY = "SORT BY",
    TR_SEARCH = "Search for a product",
    TR_NAME = "Name",
    TR_LOWEST = "Lowest Price",
    TR_BIGGEST = "Biggest Price",
    TR_WHITE_BUY = "BUY",
    TR_YELLOW_BUY = "NOW",
    TR_BY = "By",
    TR_SIMBOL_MONEY = "$",
    TR_BACK = "Back",
    TR_TOTAL_AMOUNT = "Total Amount",
    TR_WEIGHT = "Weight",
    TR_PRICE_PRODUCT = "Price of Product",
    TR_APPLICATION_FEE = "Applcation Fee",
    TR_FINAL_PRICE = "Final Price Per Unit",
    TR_CONFIRM_BUY = "Confirm Buy",
    TR_REMOVE = "REMOVE",
    TR_CONFIRM_REMOVE = "Confirm Remove",
    TR_COLLECT = "RECEIVE",
    TR_ANNOUNCE = "ANNOUNCE",
    TR_CONFIRM_ANNOUNCE = "Confirm Announce",
    TR_MESSAGE_REMOVE = "You will not pay anything when you remove this item.",
    TR_PRICE_PER_UNIT = "What will the price per unit be?",
    TR_ANONYMOUS = "Anonymous",
    TR_PRICE_FEE = "To advertise this item, you will pay a fee of",
    TR_VALUE_RECEIVE = "When you sell the advertised amount, you will receive",
    TR_LOADING_PRODUCTS = "Loading Products...",
    TR_LOADING_MYADS = "Loading Your Ads...",
    TR_LOADING_NEWAD = "Loading Your Inventory...",
    TR_LOADING_SOLD = "Loading Your Solds...",
    TR_TRANSACTION = "Performing Transaction...",

    TR_DONT_HAVE_ITEM = "You don't have this amount",
    TR_DONT_HAVE_MONEY = "You don't have money",
    TR_CANT_CARRY_ITEM = "You don't have that much space in your inventory",
    TR_NO_SALE = "This product is no longer for sale",
    TR_NO_EXIST = "This product no exist",
    TR_CANT_OWNER = "You cannot buy the item itself.",
    TR_CANT_ITEM = "In Item Ra Nmishe Dakhel Market Gozasht",
    TR_NOT_OWNER = "This item does not belong to you",
    TR_NOT_AMOUNT = "This amount exceeds advertised item",
    TR_CANT_SAME = "You cannot advertise the same item twice",
    TR_BUY_SUCCESSFULL = "Purchase Successfully",
    TR_ADVERTISE_SUCCESSFULL = "Successfully Advertised",
    TR_REMOVE_SUCCESSFULL = "Item removed Successfully",
    TR_RECEIVED_SUCCESSFULL = "Successfully Received",
    TR_SELL_SUCCESSFULL = "was successfully sold",

    TR_PROXIMITY_NPC = "To open Marketplace, press",

    TR_DISCORD_PLAYER = "Player",
    TR_DISCORD_OWNER = "Owner",
    TR_DISCORD_IDENTIFIER = "Identifier",
    TR_DISCORD_ITEM = "Item",
    TR_DISCORD_AMOUNT = "Amount",
    TR_DISCORD_VALUE = "Price",
    TR_DISCORD_REMOVE_ITEM = "Item removed from market by player",
    TR_DISCORD_RECEIVE_ITEM = "Player received the item value",
    TR_DISCORD_BUY_ITEM = "Player has purchased an item from the market",
    TR_DISCORD_AD_ITEM = "Player announced an item on the market",
}
