local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Leaf = require(ReplicatedStorage.Packages.Leaf)

Leaf.addServices(script.Parent.Services)
Leaf.addComponents(script.Parent.Components)

Leaf.run():catch(warn)