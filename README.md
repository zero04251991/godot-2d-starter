# Godot 2D Starter

🌱 A free seed from [TheSeedWorks](https://github.com/zero04251991) — *free seeds, open worlds.*

A tiny but **complete** 2D platformer starter for the free [Godot Engine](https://godotengine.org) (4.3+). Open it, press Play, and you are already running, jumping and collecting coins — then build *your* game on top.

No placeholder promises: everything listed below is in the project and works.

## Play it in 30 seconds

1. Install Godot 4.3 or newer (free): https://godotengine.org/download
2. Clone or download this repo.
3. In Godot: **Import** → select this folder's `project.godot` → **Edit**.
4. Press **F5** (Play).

**Controls:** A/D or ←/→ to move · Space/W/↑ to jump · R to restart

## What's inside

| Piece | File | What it teaches |
|---|---|---|
| Player | `scenes/player.tscn`, `scripts/player.gd` | `CharacterBody2D` movement, gravity, **coyote time** and **jump buffering** (the two tricks that make jumping feel good), smooth camera with limits |
| Coin | `scenes/coin.tscn`, `scripts/coin.gd` | `Area2D` signals, groups, a gentle bobbing animation |
| Level | `scenes/main.tscn`, `scripts/main.gd` | Scene instancing, HUD labels, win condition, scene restart |
| Input | `project.godot` | Named Input Map actions (`move_left`, `move_right`, `jump`, `restart`) — rebind them in Project Settings → Input Map |

The visuals are simple coloured shapes **on purpose**: the project runs instantly with zero asset downloads, and the scripts don't care what anything looks like. Swap the shapes for real art whenever you're ready (see `assets/README.md` for free CC0 sources like Kenney).

## Build on it — ideas for your first upgrades

1. **Your art** — replace the player's `Polygon2D` with a `Sprite2D` (Kenney's platformer pack is a great start).
2. **More level** — duplicate `PlatformA`, move coins around, extend the camera's right limit.
3. **A second level** — duplicate `main.tscn`, then switch scenes with `get_tree().change_scene_to_file(...)`.
4. **Sound** — add an `AudioStreamPlayer` to the coin and play a pickup sound on `collected`.
5. **Danger** — add a hazard `Area2D` that restarts the level when the player touches it.

## Project layout

```
godot-2d-starter/
├─ project.godot      # engine settings + input map
├─ icon.svg           # project icon (a little sprout)
├─ scenes/            # main / player / coin scenes
├─ scripts/           # main / player / coin logic (GDScript, commented)
└─ assets/            # your art & audio go here (starts empty, with pointers)
```

## License

MIT — free to use, copy, modify and build commercial games on. If it helps you, a ⭐ helps other people find it.

---

## 繁體中文簡介

一個細但完整嘅 Godot 4 2D 平台遊戲起始模板：開嚟即玩 — 行、跳（有 coyote time 同 jump buffering，手感先會好）、執金幣、過關、重開。圖形故意用簡單色塊，等你零下載即刻跑得起成個專案；之後換返 Kenney 等 CC0 免費素材就變靚。MIT 授權，攞去起你自己隻 game，商用都得。
