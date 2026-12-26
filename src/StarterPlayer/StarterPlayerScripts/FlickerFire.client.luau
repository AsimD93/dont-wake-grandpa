-- FlickerFire: makes the light of the fireplace go up and down a little.
-- This runs on the player's own device, because it is only for looks.
-- Every light with the tag "FireLight" flickers.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Mood = require(ReplicatedStorage:WaitForChild("GameConfig")).Mood

local fires = {} -- [light] = its normal brightness

local function add(light)
	fires[light] = light.Brightness
end

local function remove(light)
	fires[light] = nil
end

CollectionService:GetInstanceAddedSignal("FireLight"):Connect(add)
CollectionService:GetInstanceRemovedSignal("FireLight"):Connect(remove)
for _, light in CollectionService:GetTagged("FireLight") do
	add(light)
end

RunService.PreRender:Connect(function()
	-- noise is random but smooth, the same as noise() in p5.js.
	local wave = math.noise(os.clock() * Mood.FireSpeed, 0.5)
	for light, brightness in fires do
		light.Brightness = brightness * (1 + wave * Mood.FireFlicker)
	end
end)
