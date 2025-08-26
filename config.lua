Config = {}

-- Fishing Shops (third-eye only, no ped)
Config.Shops = {
    {
        name = "Fishing Shop #1",
        coords = vector3(-757.41, -1361.28, 43.73),  
        size = vector3(1.0, 1.0, 2.0),
        rotation = 0.0,
        blip = {
            sprite = 68,       -- fishing hook icon
            color = 3,         -- blip color
            scale = 0.8,
            text = "Fishing Shop #1"
        }
    },
    {
        name = "Fishing Shop #2",
        coords = vector3(-1500.23, 1250.12, 80.34),
        size = vector3(1.0, 1.0, 2.0),
        rotation = 0.0,
        blip = {
            sprite = 68,
            color = 3,
            scale = 0.8,
            text = "Fishing Shop #2"
        }
    },
    {
        name = "Fishing Shop #3",
        coords = vector3(700.54, -1200.65, 42.12),
        size = vector3(1.0, 1.0, 2.0),
        rotation = 0.0,
        blip = {
            sprite = 68,
            color = 3,
            scale = 0.8,
            text = "Fishing Shop #3"
        }
    },
    {
        name = "Fishing Shop #4",
        coords = vector3(1200.12, 1600.34, 90.55),
        size = vector3(1.0, 1.0, 2.0),
        rotation = 0.0,
        blip = {
            sprite = 68,
            color = 3,
            scale = 0.8,
            text = "Fishing Shop #4"
        }
    }
}

-- Items you can BUY
Config.BuyItems = {
    {name = "fishingrod", label = "Fishing Rod", price = 50},
    {name = "bait", label = "Fishing Bait", price = 2},
    {name = "worm", label = "Worm", price = 5}
}

-- Items you can SELL
Config.SellItems = {
    {name = "bluegill", label = "Bluegill", price = 6},
    {name = "perch", label = "Perch", price = 8},
    {name = "salmon", label = "Salmon", price = 15},
    {name = "trout", label = "Trout", price = 12}
}
