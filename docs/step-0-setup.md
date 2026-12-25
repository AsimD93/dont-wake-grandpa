# Step 0: Setup

## What we built and why

We prepared an empty Roblox place so the next steps have a clear home.

- **GameConfig** (in ReplicatedStorage): one script with all the numbers
  of the game, such as speeds, noise and times. To change the balance of
  the game, we only have to look in one place.
- **Remotes** (in ReplicatedStorage): an empty folder. Later it holds the
  messages between the server and the players.
- **Map** (in Workspace): empty folders for the Garden, the House and the
  Snacks.

The speeds, noise values and catch distance are first guesses. We will
change them when we can play the game.

## How the most important code works

GameConfig is a ModuleScript. It does nothing by itself. Other scripts
load it with `require` and then read a number:

```lua
local GameConfig = require(game.ReplicatedStorage.GameConfig)
print(GameConfig.Round.SnacksToWin) -- 5
```

At the end, `table.freeze` locks the numbers. If a script tries to change
one by accident, Roblox gives an error.

The code is in [GameConfig.luau](../src/ReplicatedStorage/GameConfig.luau).

## Server and player's device

Both can read GameConfig, because everything in ReplicatedStorage is
shared. There is no game logic yet. Later, the server uses its own copy
of these numbers to decide about snacks, noise, catching and winning.

## A problem we fixed

There were no errors in the code. Saving did not work automatically at
first, because a new place must be saved once by hand. We used
**File > Save to Roblox** and gave the game its name.

## How to test it

1. Open the place in Roblox Studio.
2. Look in Explorer for GameConfig, Remotes and the Map folders.
3. Press **Play**. Your character appears and Output shows no red errors.
4. Press **Stop** and run this in the Command Bar:

   ```lua
   print(require(game.ReplicatedStorage.GameConfig).Round.SnacksToWin)
   ```

   Output shows `5`.
