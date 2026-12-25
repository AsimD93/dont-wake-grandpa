# Don't Wake Grandpa

A Roblox game for 1 to 4 players. Sneak into grandpa's house, steal
snacks and escape through the front door. Be quiet: too much noise wakes
grandpa up, and then he chases you!

I'm a beginner in Roblox and I built this game with
[Claude Code](https://claude.com/claude-code). Every step has its own
page in simple English, so other beginners can follow along.

## Current status

**The game is not playable yet.** Step 1, the setup, is done. The house,
the snacks and grandpa come in later steps.

## Screenshots

*Coming soon, when there is a house to show.*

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
| 1 | [Setup: GameConfig and folders](docs/step-1-setup.md) | Done |

New steps are added here when they work.

## How the project is organized

| Place | What is in it |
|---|---|
| `src/` | Copies of the scripts, in the same folders as in Roblox Studio |
| `docs/` | One explanation page for each step |
| `CLAUDE.md` | The game plan and the rules Claude Code follows |

The real version of the game is in Roblox Studio. The scripts here are
copies, so you can read them without opening Studio.

## Try the code yourself

1. Open Roblox Studio and make a new Baseplate.
2. Open a script in `src/`. Its folder tells you where it belongs. For
   example, `src/ReplicatedStorage/GameConfig.luau` is a ModuleScript
   called `GameConfig` in ReplicatedStorage.
3. Make that script in Studio and paste the code into it.
4. Follow the step's page in `docs/` to add the folders and test it.
