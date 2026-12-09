# ZeldaPirate-Clone: Project Notes

*Last updated: December 8, 2026 (end of session 2)*

### Session Log
| Session | Date | What got done |
|---|---|---|
| 1 | Nov 20–21, 2026 | Story concept, all setup (LÖVE, VS Code, Git, GitHub), Step 1 virtual screen |
| 2 | Dec 8, 2026 | Fixed layout typos, `player` table, 4-way arrow-key movement (Step 2 core), indentation troubleshooting |

---

## 1. The Project

A hand-coded Legend of Zelda 1–style game, built from scratch in **Lua** with the **LÖVE** framework.

- **Scope:** 64 overworld screens (8×8 grid) + 4 dungeons + a final island location
- **Approach:** Jordan writes all code and makes all assets personally, with step-by-step guidance
- **Guidance format:** pairs of two related steps, then a test. Each step has a short *why* and exactly what to type. Instructions get rewritten in full after any question, until Jordan confirms to move on.
- **Tools:** free tools only; authentic retro look, scaled up a little
- **Machine:** M5 Pro Mac, VS Code, Terminal (zsh)
- **Timeline:** none; picked up a few hours at a time

---

## 2. Story & Design

### Protagonist
- Known only as **"CC"** throughout the game
- Real name **Chloe Constantine**, revealed at the very end. "CC" is her initials, hidden in plain sight.
- Inspired by the Elizabeth Swann archetype: always fascinated by pirates, but never truly one. (Her own name and look keep her original.)
- Being female is meant to provide intrigue later

### The Quest
- Collect **four gold coins**, one dropped by each of the **four dungeon bosses**
- Each dungeon boss has a little history tied to its coin
- The **final boss** lives on a cursed island across the sea (a 5th location)
- The final boss is **immortal** until all four coins are returned to a **chest** in his lair
- Coins go into the chest **during the fight**, while dodging him
- Hits **visibly appear** to damage him (flash, recoil), but do nothing until the curse is broken
- *(Concept borrowed from Pirates of the Caribbean's cursed Aztec gold)*

### The Ship
- CC crosses the sea by **ship**
- The ship's owner **knew her as a child**, which ties into a small backstory (to be fleshed out)

### Opening Screen
- Has some **water**, and CC **always starts at the water's edge**
- Deliberately ambiguous: is she stranded, or there on purpose?

### Test Screens (first build target)
- **Screen 1:** opening shoreline screen + a place to get weapons/items
- **Screen 2:** combat and hitbox testing
- Build out from there

### Code Notes for the Story
- Her display name lives in one variable: starts as `"CC"`, switches to `"Chloe Constantine"` at the reveal
- The final boss has an `immortal` flag that turns off only when all four coins are in the chest. In the cursed state, the hit reaction still plays but the damage is skipped.

---

## 3. Technical Decisions

| Decision | Choice | Why |
|---|---|---|
| Language/engine | Lua + LÖVE 11.5 | Free, simple, great for 2D |
| Resolution | **320×240** virtual screen at **3×** (960×720 window) | NES pixel style with a wider playfield for testing |
| Tile size | **16×16** px | Zelda 1 standard |
| HUD height | **32** px | Smaller HUD; leaves a 208 px playfield |
| Playfield | **20 × 13 tiles** | Odd row count gives a true center row (doors, spawn, symmetry) |
| Minimap | Not in HUD (for now) | Could live on a pause screen; revisit if needed |
| Copilot | **Off** for this project | Jordan writes the code himself |
| Code style | Aligned `=` signs, 4-space indents, double quotes | Readability |
| Movement | **4-way** (no diagonals), 80 px/second | Zelda 1 style; 8-way is a small change if wanted |
| Screen edges | Mostly **transitions** to neighboring screens (Step 5), walls only at the world's edge | Zelda 1 style |

### Roadmap
0. ✅ Setup
1. ✅ Window / game loop / virtual screen
2. 🟡 **Player movement** ← *in progress*: 4-way movement works; edge barrier decision pending
3. ⬜ Tile room
4. ⬜ Wall collision (water tiles are a good first test)
5. ⬜ Screen scrolling + 8×8 overworld
6. ⬜ Sword / combat
7. ⬜ Enemies
8. ⬜ HUD: hearts, rupees, items
9. ⬜ Four dungeons
   - 9.5 ⬜ Sea crossing + island + final boss / coin chest
10. ⬜ Sound / music
11. ⬜ Title screen / save / polish

---

## 4. What's Set Up

### Software
- **LÖVE 11.5** in `/Applications/love.app`
  - Allowed past Gatekeeper via System Settings → Privacy & Security → **Open Anyway**
  - Alias in `~/.zshrc`: `alias love="/Applications/love.app/Contents/MacOS/love"`
- **VS Code**
  - **Lua** extension (by sumneko / LuaLS)
  - **LÖVE addon** enabled via the Addon Manager (autocomplete for `love.*`, no "undefined global" warnings)
  - **Format On Save** turned on
  - **GitHub Copilot** disabled for this workspace
  - `code` command installed in PATH (optional; lets you open folders from Terminal)
- **macOS:** "Add period with double-space" turned **off** (System Settings → Keyboard → Text Input → Edit)
- **Git:** configured with name, email, and default branch `main`

### GitHub
- Repository: **github.com/jordanoboyle/ZeldaPirate-Clone** (private)
- Connected over **HTTPS** with a **fine-grained personal access token**
  - Scoped to ZeldaPirate-Clone only, Contents: Read and write
  - **90-day expiry (around February 18, 2027).** When `git push` fails with "Invalid username or token," regenerate the token: GitHub → Settings → Developer settings → Personal access tokens → Fine-grained tokens → token → **Regenerate token**
  - Saved in macOS Keychain

### Project Folder
```
~/Projects/ZeldaPirate-Clone/
├── .editorconfig
├── .git/              (hidden; Git's history, don't touch)
├── .vscode/           (VS Code settings for this project, from the LÖVE addon)
├── conf.lua
└── main.lua
```

---

## 5. Current Code

### `conf.lua`
```lua
function love.conf(t)
    t.window.title     = "CC"
    t.window.width     = 960
    t.window.height    = 720
    t.window.resizable = false
    t.window.vsync     = 1
end
```
- File must be named `conf.lua`, and the function must be exactly `love.conf`. A misspelling fails silently (the window opens at 800×600).
- `t` is just the conventional name for the settings table.

### `.editorconfig`
```ini
root = true

[*.lua]
indent_style                       = space
indent_size                        = 4
quote_style                        = double
align_continuous_assign_statement  = true
align_continuous_rect_table_field  = true
align_continuous_inline_comment    = true
```
- **Alignment quirk:** the formatter aligns a block of `=` signs once one line has **two or more spaces** before its `=`. If it misbehaves, align by hand.

### `main.lua`
*Reference version. Your file may differ slightly in comments and the HUD color (you chose a darker 0.10 gray).*
```lua
-- Game resolution (the "virtual screen")
GAME_WIDTH  = 320
GAME_HEIGHT = 240
SCALE       = 3

-- Layout
HUD_HEIGHT  = 32
TILE_SIZE   = 16

function love.load()
    -- Keep pixels sharp when scaled up
    love.graphics.setDefaultFilter("nearest", "nearest")

    -- The small canvas the whole game draws on
    canvas = love.graphics.newCanvas(GAME_WIDTH, GAME_HEIGHT)

    -- CC (the player)
    local playfieldHeight = GAME_HEIGHT - HUD_HEIGHT

    player = {
        x     = (GAME_WIDTH - TILE_SIZE) / 2,
        y     = HUD_HEIGHT + (playfieldHeight - TILE_SIZE) / 2,
        size  = TILE_SIZE,
        speed = 80, -- pixels per second
    }
end

function love.update(dt)
    -- Move CC: one direction at a time, like Zelda 1
    if love.keyboard.isDown("up") then
        player.y = player.y - player.speed * dt
    elseif love.keyboard.isDown("down") then
        player.y = player.y + player.speed * dt
    elseif love.keyboard.isDown("left") then
        player.x = player.x - player.speed * dt
    elseif love.keyboard.isDown("right") then
        player.x = player.x + player.speed * dt
    end
end

function love.draw()
    -- 1. Draw the game onto the small canvas
    love.graphics.setCanvas(canvas)
    love.graphics.clear(0, 0, 0)

    -- HUD strip (dark gray)
    love.graphics.setColor(0.10, 0.10, 0.10)
    love.graphics.rectangle("fill", 0, 0, GAME_WIDTH, HUD_HEIGHT)

    -- Playfield (green)
    love.graphics.setColor(0.2, 0.6, 0.3)
    love.graphics.rectangle("fill", 0, HUD_HEIGHT, GAME_WIDTH, GAME_HEIGHT - HUD_HEIGHT)

    -- CC (white square for now)
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", math.floor(player.x), math.floor(player.y), player.size, player.size)

    -- HUD text
    love.graphics.print("CC", 8, 8)

    love.graphics.setCanvas()

    -- 2. Draw the canvas onto the window, scaled up
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(canvas, 0, 0, 0, SCALE, SCALE)
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end
```

### Bugs Found & Fixed (Session 2)
Good reference for the kinds of typos to watch for:
| Bug | Wrong | Right | Symptom |
|---|---|---|---|
| Centering | `(playfieldHeight - TILE_SIZE) - 2` | `... / 2` | CC starts near the bottom |
| HUD height | `rectangle(..., GAME_WIDTH, GAME_HEIGHT)` | `..., HUD_HEIGHT)` | Gray fills the whole screen (hidden by the green) |
| Playfield height | `GAME_WIDTH - HUD_HEIGHT` | `GAME_HEIGHT - HUD_HEIGHT` | Green runs off the bottom (invisible) |
| Square never moves | `rectangle("fill", 152, 144, ...)` | `rectangle("fill", math.floor(player.x), ...)` | Position changes but the drawing doesn't |
| Horizontal movement | (fixed by Jordan) | | |

**Habit:** when a line uses WIDTH or HEIGHT, ask whether it's going across or down.

---

## 6. Concepts Learned

### LÖVE
- **The game loop:** `love.load()` runs once at startup. Then `love.update(dt)` (logic) and `love.draw()` (drawing) run every frame, about 60 times a second. `dt` is the seconds since the last frame.
- **`conf.lua`** is read before `main.lua`, so window settings go there
- **Virtual screen:** draw everything on a small canvas (320×240), then scale it up. `"nearest"` filtering keeps pixels sharp.
- `setCanvas(canvas)` means draw on the canvas, and `setCanvas()` means back to the real window
- **Coordinates:** `(0, 0)` is the top-left, x increases going right, y increases going **down**
- **Colors** use values from 0 to 1, not 0 to 255
- **Centering:** (total space − object size) ÷ 2

- **Movement uses `speed * dt`**, so CC moves 80 px per *second* at any frame rate, not faster on faster computers
- `love.keyboard.isDown("up")` is true while a key is held. Key names are **lowercase**.

### Screen Coordinates
- **(0, 0) is the top-left corner**, not the bottom-left like a math graph
- **x** increases going **right** (same as a graph)
- **y** increases going **down** (opposite of a graph), so **moving up means subtracting from y**
- A rectangle's x, y is its **top-left corner**, and it extends right and down from there
- The last pixel is one less than the size: a 320-wide screen covers pixels 0–319
- *Why:* old CRT screens drew line by line from the top-left, like reading a page

### Lua
- `function name() ... end` defines a block. Lua uses `end` instead of curly braces.
- **ALL_CAPS** names are a convention for constants (values that never change)
- `local` variables only exist inside the function they're declared in. Leave off `local` (like `player`) when several functions need to see it.
- **Tables** group related values: `player = { x = 152, y = 128 }`, read with a dot: `player.x`. Each line inside ends with a comma. (`love.graphics` and `t.window` are tables too.)
- **Parameters** are values handed to a function. `dt` in `love.update(dt)` isn't built in. LÖVE passes the time in, and `dt` is just the name you give it (like `t` in `love.conf`). It only exists inside that function.
- **`if / elseif / end`** runs only the **first** true branch, which is what makes movement 4-way. Nested blocks each need their own `end`.
- `math.floor(n)` rounds down to a whole number (keeps pixels crisp)
- `math.min` / `math.max` cap a value at an upper or lower limit (useful for edge barriers)

### Layout Math
- The screen is 240 px tall = **15 tiles** of 16 px
- The HUD must be a multiple of 16, so the playfield is too
- **Odd** row counts give a true center row

### Git vs. GitHub
- **Git** is a program on the Mac that takes snapshots (**commits**) of the project
- **GitHub** is a website that stores those snapshots online (backup and sharing)
- **GitHub Copilot** is an unrelated AI code assistant from the same company (turned off here)
- A **remote** (`origin`) is the GitHub copy of the repo
- **Staging** (`git add`) puts files in the box, and **committing** (`git commit`) takes the snapshot
- `origin/main` in `git log` shows where GitHub is. If it's behind, you haven't pushed yet.
- GitHub rejects account passwords from Terminal, so use a **personal access token** instead. It's shown only **once** when created.
- **`git add` means "put this file's latest changes in the box,"** not "add a new file." You re-add a file every time you change it and want it in the next commit.
- Plain `git add` with nothing after it does **nothing**. You must say what to add.

### VS Code: Indentation (two separate settings)
- **The formatter** (Lua extension) reads `.editorconfig` and reindents when you format (save or Shift + Option + F)
- **VS Code's typing indent** controls Enter/Tab while typing. It doesn't read `.editorconfig`, and by default it copies the file's existing style.
- **Fix:**
  1. ⌘ + Shift + P → **Format Document With…** → **Configure Default Formatter…** → **Lua**
  2. Settings: **Tab Size** = 4, **Insert Spaces** on, **Detect Indentation** off, **Format On Save** on
  3. If formatting does nothing, check **Lua › Format: Enable**
  4. Status bar (bottom right) should say **Spaces: 4**
- **Alignment:** put 2+ spaces before one `=` in a block, then save. Table fields inside `{ }` may not auto-align (user-reported issue), so align those by hand.

---

## 7. Command Cheat Sheet

### Terminal Basics
| Command | What it does |
|---|---|
| `cd ~/Projects/ZeldaPirate-Clone` | Go to the project folder |
| `ls` / `ls -a` | List files / include hidden files |
| `mkdir -p path` | Make a folder (and any missing parent folders) |
| `mv old new` | Move or rename |
| `source ~/.zshrc` | Reload shell settings |
| **Ctrl + C** | Cancel a running command |
| **q** | Exit a scrolling view (`git log`, `git diff`) |

⚠️ `>>` **adds** to a file, and `>` **replaces** it.

### Running the Game
| Command | What it does |
|---|---|
| `love .` | Run the game in the current folder |
| `love --version` | Check the LÖVE version |
| **Escape** | Quit the game |

### VS Code
| Shortcut | What it does |
|---|---|
| **⌘ + S** | Save (and auto-format) |
| **Shift + Option + F** | Format the document manually |
| **⌘ + Shift + P** | Command Palette |
| **⌘ + Shift + X** | Extensions |
| **⌘ + ,** | Settings |
| **Ctrl + Space** | Trigger autocomplete manually |
| `code .` (Terminal) | Open the current folder in VS Code |
| **⌘ + Shift + K** | Delete the whole current line |
| **Option + click** | Add another cursor |
| **⌘ + Option + ↓ / ↑** | Add a cursor on the line below / above |
| **Option + Shift + drag** | Select a column (box) of text |
| **⌘ + W** | Close the current tab |
| **⌘ + Q** | Quit VS Code |

### Git: The Everyday Loop
```
git status                     # what changed?
git diff                       # see line-by-line changes (q to quit)
git add main.lua               # stage one file
git add .                      # stage everything in this folder
git add -A                     # stage everything in the repo (incl. deletions)
git commit -m "Message"        # take the snapshot
git push                       # send it to GitHub
git log --oneline              # view history
```

### Git: One-Time Setup (already done)
```
git config --global user.name "Name"
git config --global user.email "email"
git config --global init.defaultBranch main
git config --global --list     # check settings
git init
git remote add origin https://github.com/jordanoboyle/ZeldaPirate-Clone.git
git push -u origin main
```
- **Skip** `git branch -M main`; the branch is already named `main`
- **To clear a bad saved GitHub login:**
  `printf "protocol=https\nhost=github.com\n\n" | git credential reject`

---

## 8. Commit History

| Commit | Message |
|---|---|
| `4dfa252` | First Window: Hello CC |
| … | Add conf.lua, formatter config, and start virtual screen setup |
| … | Finish virtual screen: 32px HUD, centered test tile |
| … | Fix layout typos, add player table and 4-way movement *(commit/push if not done yet)* |

*Run `git log --oneline` to fill in the IDs.*

---

## 9. Open Questions

**Coding (next up)**
- [ ] **Edge barrier:** (A) add a temporary clamp now, or (B) leave edges open and go straight to Step 3? *(A is recommended; code below)*
- [ ] **Indentation:** confirm the formatter now gives 4-space indents (Shift + Option + F, status bar says "Spaces: 4")
- [ ] **4-way vs 8-way** movement (currently 4-way, Zelda style)

**Story & design**
- [ ] Which **edge** of the opening screen is the water on?
- [ ] Is **anything on the shore** with CC (debris, footprints, rowboat), or nothing?
- [ ] Do the **four coins** show in the HUD?
- [ ] **How** does CC get the ship? Who is the owner, and what's the connection?
- [ ] Is the **island** extra screens beyond the 64? (Leaning yes)
- [ ] **Art tool:** compile Aseprite (free) / buy Aseprite / Pixelorama (decide when art is needed)

---

## 10. Next Session

**1. Start up**
```
cd ~/Projects/ZeldaPirate-Clone
git status
code .
love .
```
`git status` should say "nothing to commit, working tree clean." If it lists `main.lua`, commit and push it first.

**2. Decide on the edge barrier (finishes Step 2)**

Option A: add these two lines at the bottom of `love.update(dt)`, just before its final `end`:
```lua
    -- Keep CC inside the playfield (temporary until screen transitions)
    player.x = math.max(0, math.min(player.x, GAME_WIDTH - player.size))
    player.y = math.max(HUD_HEIGHT, math.min(player.y, GAME_HEIGHT - player.size))
```
- `math.min` stops her at the right/bottom edges, and `math.max` stops her at the left edge and the bottom of the HUD
- Subtract `player.size` because her x, y is her top-left corner
- Gets replaced by real screen transitions in Step 5

**3. Step 3: Tile room**
- Build a room from a grid of 16×16 tiles (20 across × 13 down)
- Likely the first look at CC's shoreline opening screen (water tiles)

---

## Sources

- LÖVE: https://love2d.org · Getting Started: https://love2d.org/wiki/Getting_Started · Config Files: https://love2d.org/wiki/Config_Files · Canvas: https://love2d.org/wiki/Canvas
- LuaLS formatter: https://luals.github.io/wiki/formatter · Addons: https://luals.github.io/wiki/addons
- EmmyLuaCodeStyle config: https://github.com/CppCXY/EmmyLuaCodeStyle/blob/master/docs/format_config_EN.md
- Git book: https://git-scm.com/book/en/v2
- GitHub tokens: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens
- Apple, opening apps from unknown developers: https://support.apple.com/guide/mac-help/mh40616/mac
- Double-space period fix: Apple Support Community (user forum) and OSXDaily
- love.keyboard.isDown: https://love2d.org/wiki/love.keyboard.isDown · love.update: https://love2d.org/wiki/love.update
- git add: https://git-scm.com/docs/git-add
- VS Code formatting/indentation: https://code.visualstudio.com/docs/editing/codebasics#_formatting
- Table-alignment quirk: LuaLS issue #2877 (GitHub issue tracker, user report)
