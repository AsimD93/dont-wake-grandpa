# Step 1g: Light and mood

![The house at night with a big moon](images/night-gate.jpg)

## What we built and why

The house had too many lamps on, so it did not feel like night. In this
step we made it dark, quiet and a little spooky, but still easy to walk
through. We also furnished the living room, because it was still empty and
the fireplace belongs there.

| Part | What we did |
|---|---|
| Sky | A big moon above the roof, stars, soft clouds and light fog |
| Windows | Blue moonlight that falls on the floor |
| Lamps | One small warm light in some rooms, the rest is off |
| Only moonlight | Dining room, landing, hobby room and bathroom |
| Movement | Fire, dust, clock pendulums, curtains, falling leaves, fireflies |
| Living room | Fireplace, sofa, armchair, old television, sleeping cat |

![The hall before and after](images/hall-before-after.jpg)

![The living room with the fireplace](images/night-living-room.jpg)

![The guest room](images/night-guest-room.jpg)

![The hobby room in the moonlight](images/night-hobby-room.jpg)

## How the most important code works

The lighting style is **Realistic**. It gives the lamps and window bars
real shadows. The moonlight in the rooms is a small trick: outside each
window hangs an invisible blue spotlight that shines in.

The clock pendulum moves with `sin`, the same function as in p5.js:

```lua
local angle = math.rad(degrees) * math.sin(now / seconds * 2 * math.pi + start)
part.CFrame = hinge * CFrame.Angles(0, 0, angle) * offset
```

`sin` goes smoothly from -1 to 1 and back. We multiply it by the number of
degrees, so the pendulum swings a little to the left and to the right. The
`hinge` is the point where it hangs. This is like `translate()` and then
`rotate()` in p5.js.

The fire uses `math.noise`, which is like `noise()` in p5.js. It is random
but smooth, so the light goes up and down like a real fire.

The scripts find their parts with a **tag**. Everything with the tag
`Swinging` swings. For a new curtain we only add the tag and say where it
hangs. We don't have to change the code.

## Server and player's device

The two new scripts, `SwingThings` and `FlickerFire`, are LocalScripts.
They run on the player's own device, because they are only for looks. If
the server moved every curtain, it would have to send all those movements
to all players. That is slow, and it changes nothing in the game.

The numbers are in `GameConfig`, in the group `Mood`.

## A problem we fixed

The map looked good but was too heavy. Studio had to draw 7 to 10 million
triangles for one picture. Almost all of them were shadows. Every book,
flower and stone had a shadow, and so did every blade of grass, even
behind the house where nobody can see it.

Now only big things have a shadow, and the tall grass grows only in the
front garden. That made it about 4 times lighter, and it looks almost the
same.

The lesson: measure first. We thought the furniture was the problem, but
it was the grass.

## How to test it

1. Press **Play** and look at the moon from the gate.
2. Walk into the hall and go left to the fireplace. The light flickers.
3. Go upstairs. The pendulum of the clock on the landing swings.
4. Visit grandpa's bedroom. It is the darkest room.
5. Walk through all rooms. You should always see where you can walk.

## What is still missing

The creaky floorboards come later, together with the noise meter. The map
has 5,663 parts now, and our limit is 6,000. We tested it at phone size in
Studio, but not on a real phone yet.
