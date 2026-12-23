local preCategory = {
    label = "Ped",
    pageValue = "ped-menu",
    categoryType = "item",
    items = {
        {
            id = 1,
            label = "Genfat 1", -- label
            itemName = "a_m_m_genfat_01",
            itemCount = 1,
            itemType = "ped", -- Dont change this
            price = 1000, -- This is the price
            filter = "Male", -- This is the filter
            description = "You are the officer now!", -- This is the description
            discount = {
                state = true,
                newPrice = 900,
            },
            itemImg = "./itemImages/policeImage.png",
        },
        {
            id = 2,
            label = "Genfat 2", -- label
            itemName = "a_m_m_genfat_02",
            itemCount = 1, 
            itemType = "ped", -- Dont change this
            price = 2500, -- This is the price
            filter = "Male", -- This is the filter
            description = "You are the Commander now!", -- This is the description
            discount = {
                state = true,
                newPrice = 2300,
            },
            itemImg = "./itemImages/policeImage.png",
        },
    },
},

Citizen.Wait(10)

if Settings.Debug then
    Settings.DebugPrint("Ped Category Preloaded", json.encode(preCategory))
end

table.insert(AK4Y.Categories, preCategory)



