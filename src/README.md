Atherium GUI (Luau)

This repository contains a modular Luau implementation of a premium GUI for Roblox ("Atherium").

Structure:
- src/Main.local.lua             -> LocalScript entry that assembles the UI
- src/modules/Theme.luau        -> Theme colors and sizes
- src/modules/Utils.luau        -> Utility helpers (Tween wrappers, instance builders)
- src/modules/Window.luau       -> Window creator
- src/modules/Sidebar.luau      -> Sidebar navigation
- src/modules/Card.luau         -> Card layout helper
- src/modules/Controls.luau     -> Toggle, Slider, Dropdown, Button, Keybind
- src/modules/Watermark.luau    -> Floating watermark

Drop `src` into a Roblox place (LocalScript under StarterPlayerScripts or StarterGui) and require modules accordingly.

See `src/Main.local.lua` for usage examples and initialization.
