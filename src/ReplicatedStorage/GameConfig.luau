-- GameConfig: all the numbers of the game in one place.
-- Speeds are in studs per second (a stud is Roblox's unit of length).
-- Times are in seconds.

local GameConfig = {
	Round = {
		MaxPlayers = 4,
		LengthSeconds = 5 * 60,
		SnacksToWin = 5,
	},

	Player = {
		SneakSpeed = 8,
		WalkSpeed = 16, -- 16 is the normal Roblox speed
	},

	Noise = {
		Max = 100, -- grandpa wakes up when the meter reaches this
		SneakPerSecond = 0,
		WalkPerSecond = 4,
		SnackPickup = 10, -- added once for each snack
		FadePerSecond = 2, -- the meter drops this much when it is quiet
	},

	Grandpa = {
		ChaseSpeed = 14,
		CatchDistance = 4, -- in studs
	},
}

-- Lock every group, so no script can change a number by accident.
for _, group in GameConfig do
	table.freeze(group)
end

return table.freeze(GameConfig)
