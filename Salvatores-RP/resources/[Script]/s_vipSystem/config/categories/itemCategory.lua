local preCategory =  {
    label = "Item",
    pageValue = "item-menu",
    categoryType = "item",
    items = {
        {
            id = 1, -- should be unique
            label = "Acid", -- item label 
            itemName = "acid", -- item name (used for giving item)
            itemType = "item", -- item type (item, weapon, etc)
            itemCount = 1, -- how many items should be given
            price = 100, -- item price (without discount)
            filter = "Drug", -- item filter (used for filtering items)
            description = "Acid is a powerful drug that is known for its hallucinogenic effects. It is commonly used recreationally for its mind-altering properties. Use with caution and always follow safety guidelines.",
            discount = { -- discount state and new price
                state = true, -- discount state
                newPrice = 95, -- new price (will be calculated with discount percentage if discount is active)
            },
            itemImg = "./itemImages/acid.png", -- item image path
        },
    },
},


Citizen.Wait(10)

if Settings.Debug then
    Settings.DebugPrint("Item Category Preloaded", json.encode(preCategory))
end

table.insert(AK4Y.Categories, preCategory)


