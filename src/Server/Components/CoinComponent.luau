local Players = game:GetService("Players")
local CoinComponent = {
    Tag = "CoinComponent",
    Predicate = function(instance)
        return instance:IsA("BasePart")
    end,
    Depends = {
        CoinService = {}
    },
}

function CoinComponent:onSpawn()
    local removed = false
    -- Safe connect
    self.Cleaner:Add(self.Instance.Touched:Connect(function(other)
        if removed then
            return
        end
        local player = Players:GetPlayerFromCharacter(other.Parent)

        if not player then
            return
        end
        self.Depends.CoinService:addCoins(player, 1)

        self:destroy()
    end))
end

return CoinComponent