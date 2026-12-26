# Step 1d: Furnishing the ground floor

![The hall with the main stairs](images/hall.jpg)

## What we built and why

The house was empty, so it felt cold and there was nowhere to hide. In
this step we furnished four rooms: the hall, the kitchen with its pantry,
the dining room and the library. The living room is still empty.

We did one room at a time. After each room we looked at screenshots,
fixed the weakest things and tested it before starting the next one.

| Room | What is in it | Hiding places |
|---|---|---|
| Hall | Grandfather clock, coat rack, console table with a phone, family pictures, long rug | Closet under the stairs, behind the folding screen |
| Kitchen | Counter with a sink, stove, mint green fridge, island with 3 stools | Pantry, behind the tall jar shelf |
| Dining room | Table for 6, china cabinet, piano, chandelier | Behind the piano, behind the window curtains |
| Library | Bookcases up to the ceiling, ladder, desk, chess table, globe, telescope | Reading nook behind a bookcase, behind the corner curtains |

![The kitchen with the island](images/kitchen.jpg)

![The dining room with the piano](images/dining-room.jpg)

![The library with the bookcases](images/library.jpg)

## How the building works

We used two ways to make things:

- **Parts:** walls, counters, shelves, rugs and striped wallpaper are made
  of simple blocks. We need exact sizes there.
- **Meshes:** chairs, the piano, the stove and other round shapes are 3D
  models. We made them with the 3D model generator in Roblox Studio.

Each model is made once and then copied. The originals are in
`ServerStorage > FurnitureLibrary`. This is the idea:

```lua
local library = game:GetService("ServerStorage").FurnitureLibrary

local chair = library.DiningChair:Clone() -- make a copy
local mesh = chair:FindFirstChildWhichIsA("MeshPart", true)

local position = Vector3.new(23.7, 3.45, 12.4)
local lookTarget = position + Vector3.new(0, 0, 1)
mesh.CFrame = CFrame.lookAt(position, lookTarget) -- place it and turn it
mesh.Anchored = true
chair.Parent = workspace
```

A `CFrame` is a position and a rotation together. In p5.js you would use
`translate()` and `rotate()` for this.

All the books in the bookcases are copies of one small row of books with
different sizes and tints. Reusing the same mesh keeps the game faster,
which is important on phones.

Small things like cups and papers have `CanCollide` off, so players don't
bump into them.

## Server and player's device

There are still no scripts in the house. The furniture is part of the
world: the server has it, and Roblox sends it to every player's device.
Snacks and noise come later, and the server will decide those.

## A problem we fixed

Our test character could not get behind the dining room curtains. The
space was too small, but you could not see that in the pictures.

We moved the curtains forward and turned off `CanCollide`. Now players
can walk straight through the cloth and hide behind it. We also made the
curtains wider, because an arm was still sticking out.

The lesson: a hiding place is only finished when a character has really
walked into it.

## How to test it

1. Press **Play** and go in through the front door.
2. Visit the hall, kitchen, dining room and library.
3. Try all eight hiding places from the table above.
4. Run this loop: hall, library, dining room and back to the hall.
5. You should never get stuck, and Output should show no red errors.

Doors, drawers and the ladder are only decoration for now.

## What is still missing

The living room, the upper floor, the porch and the garden. The house has
3,033 parts now. Our limit for the whole map is 6,000.
