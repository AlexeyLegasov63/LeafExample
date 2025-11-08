-- Animate the coin on the client side

local CoinComponent = {
    Tag = "CoinComponent",
    Predicate = function(instance)
        return instance:IsA("BasePart")
    end
}

function CoinComponent:onRender(dt)
    self.Instance:PivotTo(self.Instance:GetPivot() * CFrame.Angles(0, math.pi / (dt * 250), 0))
end

return CoinComponent