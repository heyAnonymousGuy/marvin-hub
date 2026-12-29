# Marvin Hub - Basketball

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

## What changed in 1.4.0

- Auto Shoot now works with Auto Green off: it presses shoot and lets go when the meter rises into the green, so it works on executors where Auto Green cannot hook.
- Auto Shoot keeps the defender check and contest gating from the Shot Contest card (default Max Contest raised to 60).
- Safe Mode ("Compatibility Fix") on the Shoot page now actually controls whether the namecall hook is used: turn it on to keep the hook off, and the hook swallows game kicks aimed at you while active.
- Stream Hider on the Visuals page hides the menu, ESP, rings, contest labels and glow, highlights, watermark and notices from stream viewers and screen capture; gameplay features keep running while hidden. Auto Hide When Unfocused hides when you alt-tab. Bind a key to Stream Hider so you can turn it back off while hidden; the menu key stays blocked until then.
- The Oklo UI look and layout are unchanged (838x562, sidebar 200, Default theme).
- ESP label strings and README text cleaned up.
- Changelog bumped to 1.4.0.

## What changed in 1.3.0

- Rebranded to Marvin Hub; OkloUI look, size, presets and home layout unchanged.
- Controller keybinds and controller menu key.
- Keybinds page shows controller status.
- Config, shot timing peaks and green log now live under `marvin hub/`; old `oklo scripts/practicalbasketball/peaks.json` is imported on first run.
- Help page has a Controller card and updated Keys/Open And Hide notes.
- Discord invite removed.

## Files

- `loader.lua` - entry point, fetches UI and core.
- `pb-core.lua` - game logic, features, menu build.
- `oklo-uilib/OkloUI.luau` - UI library with gamepad input.
