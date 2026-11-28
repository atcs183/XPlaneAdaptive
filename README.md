# XPlaneAdaptive

A small FlyWithLua script for X-Plane 12 that trades scenery-object draw distance for a steadier frame rate. The starting distance is restored when the script is disabled or FlyWithLua exits.

## What it does

- Samples X-Plane's frame period once per second and smooths the result.
- When the average falls below 28 FPS, gradually shortens scenery-object draw distance.
- When the average rises above 34 FPS, gradually restores the distance to its startup value.
- Leaves texture resolution and aircraft/cockpit detail alone.
- Provides toggle and restore commands for key/controller binding.

This is an adaptive LOD controller, not frame generation. It cannot promise a change from 20 to 40 real FPS. At best, lowering object distance frees enough work for X-Plane to render more frames; the result depends on the scene and whether CPU or GPU is the bottleneck.

## Install for the Windows X-Plane build under Proton

X-Plane 12 has a native Linux Steam build. If you force the Windows build through Proton, install the **Windows X-Plane 12 build** of FlyWithLua NG+ into that same X-Plane installation. Then copy `XPlaneAdaptive.lua` into:

```text
<X-Plane 12>/Resources/plugins/FlyWithLua/Scripts/
```

Restart X-Plane. In Settings → Keyboard, search for `XPlaneAdaptive` and bind the toggle/restore commands if desired. The script itself is plain Lua, but it depends on FlyWithLua loading correctly in the Proton-run Windows simulator; this setup has not yet been verified on the target laptop.

## Hardware starting point

Designed around 1920×1080 and an Intel Iris Xe integrated GPU. Start with X-Plane's texture quality at a level that fits available graphics memory. This script does not reduce texture quality because changing that setting may require restarting the simulator and can cause blurry cockpit textures.

## Limits and safety

The script writes `sim/private/controls/reno/LOD_bias_rat`, an undocumented art control. Laminar Research warns that private datarefs can change or disappear in future releases. If it is missing or renamed, FlyWithLua may report an error and the controller will not work. Remove the script from `Scripts` to disable it. The script does not modify X-Plane files or install third-party binaries.

The controller only reduces detail as far as 1.20 above the startup LOD value, uses hysteresis to avoid rapid quality changes, and restores the startup value on exit. Bind the restore command before experimenting.

## Why no frame generation in this version?

OptiShade's current public release describes OptiMFG as an MSFS feature that needs the game's compatible DLSS Frame Generation/Streamline path; it explicitly says X-Plane 12 OptiMFG is not included. A FlyWithLua script cannot supply the game's motion vectors or integrate a frame-generation pass into X-Plane's Vulkan renderer. This project therefore uses a real, in-simulator workload reduction rather than claiming generated frames are real FPS.

The adaptive approach is an original implementation and does not include or copy OptiShade, OptiScaler, ReShade, or other third-party code.

## References

- [OptiShade](https://github.com/GamingWithGravy/OptiShade)
- [X-Plane developer: DataRefEditor and private art controls](https://developer.x-plane.com/tools/datarefeditor/)
- [X-Plane 12 desktop manual: graphics settings](https://www.x-plane.com/manuals/desktop/)
- [FlyWithLua NG+](https://github.com/X-Friese/FlyWithLua)

## License

MIT. See [LICENSE](LICENSE).
