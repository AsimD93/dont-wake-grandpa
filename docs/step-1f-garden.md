# Step 1f: The front garden and the street

![The garden gate, seen from the street](images/garden-gate.jpg)

## What we built and why

The house was standing on an empty plate. In this step we built the world
around it. The game starts outside, so this is the first thing players
see.

| Place | What is in it |
|---|---|
| Ground | Small hills, grass, mud, leaves and a curved stone path |
| Trees | A big old oak with a tire swing, 3 birches, 2 apple trees, 2 pines |
| Plants | Hedges, rose bushes, ferns, tall grass, mushrooms, 4 kinds of flowers |
| Things | Fence, gate with roses, mailbox, vegetable patch, scarecrow, shed, wheelbarrow, bench, 2 gnomes, bicycle, lanterns |
| Porch | Swing seat, plants, doormat, hanging lamp |
| Street | Sidewalk, road, lamps, trash cans, an old car, 3 neighbor houses |

![The stone path to the porch](images/garden-path.jpg)

![The old oak with the tire swing](images/garden-oak.jpg)

![The vegetable patch with the scarecrow](images/garden-vegetables.jpg)

![The porch](images/porch.jpg)

![The street with the old car](images/street.jpg)

![Two of the neighbor houses](images/neighbor-houses.jpg)

## How the building works

The ground is **Terrain**. That is Roblox's own material for hills and
grass, so we don't need parts for it. The road, the porch floor and the
swing seat are made of parts. The trees, the plants, the fence and most
garden things are 3D models from the generator in Roblox Studio.

The path curves like a wave. We made that with `sin`, the same function
you know from p5.js. This is the idea:

```lua
-- How far the path is to the left or right at this distance (z)
local function pathX(z)
	return 7 * math.sin((z - 41) / 55 * 2 * math.pi)
end

for z = 42, 94, 4 do
	local stone = Instance.new("Part")
	stone.Size = Vector3.new(3, 0.4, 3)
	stone.Position = Vector3.new(pathX(z), 0.2, z)
	stone.Anchored = true -- without this it falls down
	stone.Parent = workspace
end
```

The 7 is how wide the curve is. The 55 is how long one full wave is, so
the path makes exactly one bend to each side between the porch and the
gate.

Players can't leave the area because of **invisible walls**. These are
normal parts with `Transparency = 1`, so you can't see them, but they are
still solid. In p5.js you would write an `if` to stop a ball at the edge
of the canvas. Here Roblox checks it for us.

The start point is a `SpawnLocation` on the sidewalk. It is invisible too,
and it is turned towards the house, so that is what players see first.

## Server and player's device

There are no scripts in this step. The garden is part of the world: the
server has it, and Roblox sends it to every player's device. The server
puts new players on the `SpawnLocation`.

## A problem we fixed

The first apple trees looked like a ball on a stick, and new models from
the generator had the same problem. So we used our oak model again. We
made it smaller, gave it a different color and put small round apples on
the leaves.

The lesson: you don't always need a new model. With another size, color
and rotation, one good model can become a different tree. It is also
faster on phones, because the same model is used more than once.

## How to test it

1. Press **Play**. You start on the sidewalk and look at the house.
2. Walk through the gate and follow the path to the front door.
3. Walk around the whole garden: the oak, the vegetable patch, the shed.
4. Try to leave at both ends of the street and over the fence. The
   invisible walls should stop you.
5. You should never get stuck, and Output should show no red errors.

## What is still missing

The living room is still empty. The whole map has 5,391 parts now, and our
limit is 6,000. We haven't tested the map on a phone yet.
