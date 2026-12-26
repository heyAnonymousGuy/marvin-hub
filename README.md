# Marvin Hub — Basketball

Same menu look and layout as the original, rebranded to Marvin Hub, with controller keybinds.

## Load

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/heyAnonymousGuy/marvin-hub/main/loader.lua"))()
```

Default menu open/hide key is RightShift. Change it under General > Keybinds; a controller button works there too.

## Controller keybinds

Every bind box next to a feature switch accepts a controller button, same as a keyboard key. The Keybinds page shows which pad is connected and labels the binds for it.

| Action | PS5 label | Xbox label |
| --- | --- | --- |
| ButtonA | cross | a |
| ButtonB | circle | b |
| ButtonX | square | x |
| ButtonY | triangle | y |
| ButtonL1 / ButtonR1 | l1 / r1 | lb / rb |
| ButtonL2 / ButtonR2 | l2 / r2 | lt / rt |
| ButtonSelect / ButtonStart | create / options | view / menu |
| D-pad | dpad^ dpadv dpad< dpad> | dpad^ dpadv dpad< dpad> |
| Left stick | ls.up ls.dn ls.lf ls.rt | ls.up ls.dn ls.lf ls.rt |
| Right stick | rs.up rs.dn rs.lf rs.rt | rs.up rs.dn rs.lf rs.rt |

- Auto-detects PS5 vs Xbox from Roblox's key glyphs, falls back to generic labels.
- Both sticks read at 0.55 deadzone as four virtual directional keys.
- Clearing a bind works the same: press Backspace or Delete while capturing.

## What changed in 1.3.0

- Rebranded to Marvin Hub; OkloUI look, size, presets and home layout unchanged.
- Controller keybinds and controller menu key.
- Keybinds page shows controller status.
- Config, shot timing peaks and green log now live under `marvin hub/`; old `oklo scripts/practicalbasketball/peaks.json` is imported on first run.
- Help page has a Controller card and updated Keys/Open And Hide notes.
- Discord invite removed.

## Files

- `loader.lua` — entry point, fetches UI and core.
- `pb-core.lua` — game logic, features, menu build.
- `oklo-uilib/OkloUI.luau` — UI library with gamepad input.
