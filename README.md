# Don't Wake Grandpa

A Roblox game for 1 to 4 players. Sneak into grandpa's house, steal
snacks and escape through the front door. Be quiet: too much noise wakes
grandpa up, and then he chases you!

I'm a beginner in Roblox and I built this game with
[Claude Code](https://claude.com/claude-code). Every step has its own
page in simple English, so other beginners can follow along.

## Current status

**The game is not playable yet.** You start on the street, walk through
the garden and explore the dark house on both floors. The map is finished.
The snacks, the noise meter and grandpa come in later steps.

## Screenshots

![The house at night, seen from the gate](docs/images/night-gate.jpg)

![The dark hall with one warm lamp](docs/images/night-hall.jpg)

![The living room with the fireplace](docs/images/night-living-room.jpg)

![The library with the desk lamp](docs/images/night-library.jpg)

![The hobby room in the moonlight](docs/images/night-hobby-room.jpg)

## How to play

This is the plan for the finished game:

1. You start in the garden with your team.
2. Sneak into the house and pick up snacks.
3. Watch the noise meter. The whole team shares it. When it is full,
   grandpa wakes up and chases you.
4. Escape through the front door with your snacks.
5. The team wins when 5 snacks have escaped. You have 5 minutes.

If grandpa catches you, you go back to the garden and lose the snacks you
are carrying.

## Steps

| Step | What we build | Status |
|---|---|---|
| 0 | [Setup: GameConfig and folders](docs/step-0-setup.md) | Done |
| 1 | [House: floors, walls, stairs and roof](docs/step-1-house.md) | Done |
| 1d | [Furniture on the ground floor](docs/step-1d-ground-floor.md) | Done (living room in 1g) |
| 1e | [Furniture on the upper floor](docs/step-1e-upper-floor.md) | Done |
| 1f | [Front garden and street](docs/step-1f-garden.md) | Done |
| 1g | [Light, mood and living room](docs/step-1g-light-and-mood.md) | Done |

New steps are added here when they work.

## How the project is organized

| Place | What is in it |
|---|---|
| `src/` | Copies of the scripts, in the same folders as in Roblox Studio |
| `docs/` | One explanation page for each step, and the [house plan](docs/house-plan.md) |
| `CLAUDE.md` | The game plan and the rules Claude Code follows |

The real version of the game is in Roblox Studio. The scripts here are
copies, so you can read them without opening Studio.

## Try the code yourself

1. Open Roblox Studio and make a new Baseplate.
2. Open a script in `src/`. Its folder tells you where it belongs. For
   example, `src/ReplicatedStorage/GameConfig.luau` is a ModuleScript
   called `GameConfig` in ReplicatedStorage. A name that ends in
   `.client.luau` is a LocalScript.
3. Make that script in Studio and paste the code into it.
4. Follow the step's page in `docs/` to add the folders and test it.
