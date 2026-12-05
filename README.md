# 🏰 Castle of the Winds — Remake (WIP)

![Language](https://img.shields.io/badge/Language-Lua-2C2D72?style=flat-square&logo=lua&logoColor=white)
![Engine](https://img.shields.io/badge/Engine-L%C3%96VE%2011.5-EA316E?style=flat-square&logo=lua&logoColor=white)
![Status](https://img.shields.io/badge/Status-Work%20in%20Progress-F5A623?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-4CAF50?style=flat-square)

Just a humble passion project: I'm trying to remake **Castle of the Winds** (the classic 1993 roguelike RPG) from scratch using **Pure Lua** and **LÖVE 11.5**.

I'm not trying to reinvent the wheel or build a massive AAA engine—I just love this game, wanted to see if I could recreate its feel, and am learning a ton along the way.

---

## 🧠 Architecture Idea

My main goal is to keep the code **simple, readable, and modular**, with zero external dependencies. Instead of dumping everything into a giant `main.lua`, I'm splitting the game into small, focused pieces:

```text
cotw-remake/
├── conf.lua          # Window setup & LÖVE configuration
├── main.lua          # Entry point & event routing
├── dungeon.lua       # Procedural map, rooms, corridors & stairs
├── entities.lua      # Player, monsters, stats & simple AI
├── items.lua         # Loot, equipment, weight/bulk & inventory
├── combat.lua        # Turn-based combat, spells & status effects
├── fov.lua           # Line of sight & fog of war
├── data.lua          # Collections of stuff (items, weapons, armors, etc)
└── ui.lua            # Classic retro panels, log & inventory screen
```

The idea is that **game rules** (turns, combat, dungeon data) stay separate from **drawing** (`love.graphics`), so if I break something in the UI, it doesn't corrupt the game logic—and vice versa.

---

## 🧩 Coding Challenges

Recreating an old-school roguelike looks simple on the surface, but it has some genuinely tricky problems to solve:

* **Procedural Dungeon Generation:** Generating rooms and corridors that are always 100% connected, with proper doors, traps, and stairs, without weird dead-ends or unreachable areas.
* **Turn-Based Loop:** Making sure every player action (moving, attacking, casting a spell, picking up loot) cleanly triggers monster turns and status effects without feeling sluggish.
* **Field of View (FOV) & Fog of War:** Calculating what the player can currently see versus what has already been explored, while keeping it fast.
* **Inventory, Weight & Bulk:** *CotW* is famous for its drag-and-drop inventory, packs, and weight/bulk limits. Modeling containers and equipment slots cleanly in Lua is a fun puzzle.
* **Simple, Clean UI:** Capturing that nostalgic, functional retro window feel without letting the UI code turn into spaghetti.

---

## 🚀 How to Run

1. Install **[LÖVE 11.5](https://love2d.org/)**.
2. Clone this repo and run it from the project folder:

```bash
git clone https://github.com/your-username/cotw-remake.git
cd cotw-remake
love .
```

---

## 👤 Author & License

Made by **Lucas Barbosa aka The Old Fool** — just an old fool trying to code.

This project is open source under the **MIT License**.  
*Note: This is an unofficial fan remake made for learning and nostalgia. All credit for the original Castle of the Winds goes to Rick Saada.*
