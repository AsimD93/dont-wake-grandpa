# Don't Wake Grandpa

A Roblox game built in Roblox Studio.

## THE GAME

- 1 to 4 players share one house and one noise meter.
- Players start in the garden, sneak inside, steal snacks and escape
  through the front door. The team wins at 5 escaped snacks.
- Noise fills the meter. When it is full, grandpa wakes up and chases.
- A caught player goes back to the garden and loses carried snacks.
- A round lasts 5 minutes.

## SKILLS AND PLUGINS

- Before each step, look through all the skills, plugins and connected
  tools you have. Pick the ones that really help and use them.
- Tell me in one line which ones you use and why. Skip the rest.
- If something useful is missing, tell me, but don't install anything
  without my yes.

## BUILDING RULES

- I'm a beginner in Roblox but know some programming from p5.js.
- Check that you're connected to Studio and that the right place is
  open. Look at what exists before you change anything.
- Only build what the current prompt asks for.
- The server decides snacks, noise, catching and winning. Never trust
  numbers sent by a player's own device.
- Put all numbers (speeds, noise, times) in one ModuleScript called
  GameConfig in ReplicatedStorage.
- Use small scripts with clear names and short comments.
- Don't use free models that contain scripts.
- After each step: test it in play mode, read the Output for errors,
  explain the code simply and tell me how to test it myself.
- Then stop and wait until I say it works.
- Before you build anything in the house or garden, you must read
  docs/house-plan.md.

## QUALITY RULES

Style: a cozy, slightly crooked storybook house at night. Rounded,
chunky shapes and warm colors. Not realistic and not plain blocks.

- Colors: cream walls, dark walnut wood, moss green, mustard yellow
  and brick red. Moonlight is blue, lamps are warm orange.
- Never use one plain block as furniture. Every piece needs a clear
  shape, separate parts (legs, handles, cushions, trim) and at least
  2 materials.
- Choose the best way for each object:
  a. Walls, floors, stairs, trim: build them exactly with parts.
  b. Furniture, plants and props: use generate_mesh with a detailed
     description, or find a good model with search_asset.
  c. Wallpaper, wood, tiles, fabric: use generate_material.
- Creator Store models: only free ones that fit the style. Check them
  before use and remove every script inside.
- Everything has the right size next to a player, stands on the floor
  or hangs on a wall, and never floats or sticks through something.
- Make it look lived in: small things on tables and shelves, rugs a
  bit crooked, a blanket over a chair. No empty walls or corners.
- Keep walking routes at least 6 studs wide.
- Keep it fast on phones: reuse the same meshes, anchor everything,
  turn off collisions on small decoration, and aim for fewer than
  6,000 parts in the whole map.
- Before you say something is done, take screenshots with
  screen_capture from player height in every corner. Name the 3
  weakest things you see, fix them and take new screenshots.

## SAVE TO GITHUB (only after I say a step works)

1. Copy all new and changed scripts from Studio to src/, and remove
   copies of scripts that no longer exist. Studio is the real version.
2. Write the step's page in docs/ in simple English: what we built and
   why, how the most important code works, what runs on the server and
   what on the player's device, a problem we fixed if there was one,
   and how to test it.
3. Ask me what I learned and add my answer in my own words.
4. Update the status in README.md and link to the new page.
5. Check that there are no passwords, keys or personal information.
6. Show me a short summary. After my yes, commit with a clear message
   such as "Step 2: add snacks" and push.
