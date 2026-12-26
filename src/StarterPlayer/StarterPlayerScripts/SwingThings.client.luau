-- SwingThings: swings the clock pendulums and moves the curtains a little.
-- This runs on the player's own device, because it is only for looks.
--
-- Every moving part has the tag "Swinging" and two attributes:
--   Kind   "Pendulum" or "Curtain"
--   Hinge  the point it hangs from (a CFrame)

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Mood = require(ReplicatedStorage:WaitForChild("GameConfig")).Mood

local swinging = {} -- [part] = where it hangs, seen from its hinge

local function add(part)
	local hinge = part:GetAttribute("Hinge")
	if hinge then
		swinging[part] = hinge:ToObjectSpace(part.CFrame)
	end
end

local function remove(part)
	swinging[part] = nil
end

CollectionService:GetInstanceAddedSignal("Swinging"):Connect(add)
CollectionService:GetInstanceRemovedSignal("Swinging"):Connect(remove)
for _, part in CollectionService:GetTagged("Swinging") do
	add(part)
end

RunService.PreRender:Connect(function()
	local cameraPosition = workspace.CurrentCamera.CFrame.Position
	local now = os.clock()

	for part, offset in swinging do
		local hinge = part:GetAttribute("Hinge")
		if (hinge.Position - cameraPosition).Magnitude < Mood.SwingDistance then
			local kind = part:GetAttribute("Kind")
			local degrees = Mood[kind .. "Degrees"]
			local seconds = Mood[kind .. "Seconds"]

			-- sin goes smoothly from -1 to 1 and back, like in p5.js.
			-- The position is added so not everything moves at the same time.
			local start = if kind == "Curtain" then hinge.X + hinge.Z else 0
			local angle = math.rad(degrees) * math.sin(now / seconds * 2 * math.pi + start)
			part.CFrame = hinge * CFrame.Angles(0, 0, angle) * offset
		end
	end
end)
