local Players = game:GetService("Players")

local CoinService = {}

function CoinService:onInit()
    self._coins = {}
end

function CoinService:onStart()
    Players.PlayerAdded:Connect(function(player)
        local leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player

        local coins = Instance.new("IntValue")
        coins.Name = "Coins"
        coins.Parent = leaderstats

        self._coins[player] = coins
    end)
    
    Players.PlayerRemoving:Connect(function(player)
        self._coins[player] = nil
    end)
end

function CoinService:addCoins(player, amount)
    self._coins[player].Value += amount
end

return CoinService