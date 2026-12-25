# Step 1: The house

![The house at night, seen from the front](images/house-shell.jpg)

## What we built and why

First we made a simple house with one floor. It worked, but it looked too
plain. So we made a [house plan](house-plan.md) and started again with a
storybook house with two floors.

This step is only the shell: the floors, walls, doorways, windows, both
stairs, the railings and the roof. The rooms are still empty. We test the
size and the routes first, because they are hard to change when there is
furniture in the way.

- **Ground floor:** hall, living room, kitchen with a pantry, dining room
  and library.
- **Upper floor:** landing, back corridor, grandpa's bedroom, hobby room,
  guest room, sewing room and bathroom.
- **Loops:** there are two stairs, and only the pantry has just one door.
  So players can almost always escape a chase.

## How the building works

There are no scripts in the house. We used code once in Studio to place
the parts at the right X, Y and Z. It is a bit like drawing boxes in
p5.js, but in Roblox the boxes stay in the world.

This is a short example of how one part is made:

```lua
local floor = Instance.new("Part")
floor.Size = Vector3.new(18, 1, 61)
floor.Position = Vector3.new(0, 0.5, 0)
floor.Anchored = true -- without this, the part falls down
floor.Parent = workspace
```

Three ideas were important:

- **Anchored:** all 1,668 parts are anchored, so nothing can fall.
- **Doorways:** a wall with a door is not one part with a hole. It is made
  of several parts around the opening.
- **Collisions:** small trim has `CanCollide` off, so players don't get
  stuck on it.

In Explorer, the house is in `Workspace > Map > House`, with a group for
each room.

## Server and player's device

There is no game logic in this step. The house is part of the world. The
server has it, and Roblox sends it to every player's device.

## A problem we fixed

The first plan had only 2.5 studs of floor in front of the back stairs.
Players would get stuck there during a chase. We found it by checking the
numbers before building. We made the stairs shorter and a little steeper,
so now there are about 6 studs at the bottom and at the top.

## How to test it

1. Press **Play** and walk in through the front door.
2. Go through the living room to the kitchen and look in the pantry.
3. Take the back stairs up and visit all the rooms.
4. Come down the main stairs and walk out of the front door.
5. You should never get stuck, and Output should show no red errors.

## What is still missing

Furniture, wallpaper, real lamps, the porch, the garden and the start
point outside the gate. The lights in the house are only for testing.
