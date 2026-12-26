# Step 1e: Furnishing the upper floor

![The hobby room with the model train](images/hobby-room.jpg)

## What we built and why

The ground floor was cozy, but upstairs was still empty. In this step we
furnished every room on the upper floor. Now there are many more places to
explore and to hide from grandpa.

| Room | What is in it | Hiding places |
|---|---|---|
| Grandpa's bedroom | Big bed, nightstand with false teeth, mirror dresser, rocking chair, travel trunk | Open wardrobe, behind the folding screen |
| Landing and back corridor | Reading nook, linen cabinet, grandfather clock, pictures, long rugs | Cupboard with the red curtain, behind the linen cabinet |
| Guest room | Two beds, toys, rocking horse, kite, puppet theatre, stars on the ceiling | Blanket fort, behind the puppet theatre |
| Hobby room | Train table with hills and tiny houses, workbench, tools, hanging model planes | Big wooden crate, behind the box shelf |
| Sewing room | Old sewing machine, dress form, fabric and yarn shelf, button jar, half-finished quilt | Fitting booth, behind the quilt |
| Bathroom | Bathtub on feet, shower curtain, sink, toilet, laundry basket, rubber duck | In the bathtub foam, behind the big towel |

![Grandpa's bedroom](images/bedroom.jpg)

![The reading nook on the landing](images/landing.jpg)

![The guest room](images/guest-room.jpg)

![The sewing room](images/sewing-room.jpg)

![The bathroom with the bathtub](images/bathroom.jpg)

## How the building works

We used the same way of working as on the
[ground floor](step-1d-ground-floor.md): exact shapes are made of parts,
and round shapes are 3D models from the generator in Roblox Studio.

The quilt is a good example of building with a loop. It is a grid of
small squares, just like a grid in p5.js. This is the idea:

```lua
local colors = {
	Color3.fromRGB(126, 46, 38), -- brick red
	Color3.fromRGB(190, 140, 54), -- mustard yellow
	Color3.fromRGB(62, 80, 54), -- moss green
	Color3.fromRGB(208, 190, 152), -- cream
	Color3.fromRGB(84, 104, 128), -- blue
}

for row = 0, 4 do
	for column = 0, 3 do
		local patch = Instance.new("Part")
		patch.Size = Vector3.new(0.9, 0.9, 0.1)
		patch.Position = Vector3.new(column, 6 - row, 0)
		patch.Color = colors[(row * 2 + column * 3) % 5 + 1]
		patch.Anchored = true -- without this it falls down
		patch.Parent = workspace
	end
end
```

`%` gives the rest after dividing, so the number always stays between 0
and 4. We add 1 because lists in Luau start at 1, not at 0 like in
JavaScript. The numbers 2 and 3 make sure that two patches next to each
other never get the same color.

Curtains and the bathtub have `CanCollide` off. Players can walk straight
through them, so hiding is quick.

## Server and player's device

There are still no scripts in the house. The furniture is part of the
world: the server has it, and Roblox sends it to every player's device.
Hiding is only standing out of sight for now. Grandpa comes in a later
step.

## A problem we fixed

The lamps give warm orange light. In the bathroom that light made the
white bathtub and toilet look orange. We made the lamps weaker and less
orange, and we made the color of the models brighter.

The lesson: the color you see is the color of the object together with the
color of the light. Always check colors with the lamps on.

## How to test it

1. Press **Play**, go in through the front door and walk up the stairs.
2. Visit all the rooms. Many rooms have two doorways, so try both.
3. Try all twelve hiding places from the table above.
4. You should never get stuck, and Output should show no red errors.

## What is still missing

The living room, the porch and the garden. The house has 4,637 parts now.
Our limit for the whole map is 6,000, so we have to be careful with the
rest.
