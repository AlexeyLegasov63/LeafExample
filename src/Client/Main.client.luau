local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Leaf = require(ReplicatedStorage.Packages.Leaf)

Leaf.addComponents(script.Parent:WaitForChild("Components"))

Leaf.run():catch(warn)