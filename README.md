# XPlaneAdaptive — source-FPS profiles for Proton

This CachyOS profile kit aims to raise X-Plane 12's **real rendered FPS** on a 1920×1080 Intel Iris Xe laptop. It uses MAKO's Vulkan spatial scaler under the Windows sim through Proton. **Frame generation is disabled in both profiles.**

Lowering the game's render resolution can raise source FPS when the GPU is the bottleneck. It will do little if X-Plane is CPU-limited. I cannot promise a 20→40 FPS gain without running the sim on your laptop.

## Choose a profile

- **Source 900p**: render around 1600×900, then upscale to 1080p. Start here for the better image.
- **Source 720p**: render around 1280×720, then upscale to 1080p. Use this if the 900p profile does not give enough real FPS; image clarity will drop further.

Both profiles keep frame generation off. The FPS counter should rise only if the lower render resolution removes a GPU bottleneck. Generated frames are not part of this setup.

## Install MAKO

Install the Linux Vulkan renderer from [MAKO's official releases](https://github.com/eugeniosegala/MAKO/releases), following its current Arch/CachyOS instructions. This repository contains profiles and a shader only; it does not redistribute the renderer or other third-party binaries.

In MAKO's profile editor, create two profiles matching `X-Plane.exe` with the settings in `profiles/mako-xp12-iris-xe.toml`. Use MAKO's UI rather than replacing the full `~/.config/mako-render/conf.toml`, which may contain settings for other games.

Copy one of the Steam launch lines from `profiles/launch-source-900p.txt` or `profiles/launch-source-720p.txt` into X-Plane 12 → Properties → Launch Options. If your MAKO install uses a different wrapper path, use the complete launch option shown by MAKO's UI and keep the `MAKO_PROFILE` assignment.

## Optional image tuning

The included `shaders/XPA_NaturalGrade.fx` adds a subtle, adjustable color grade. In MAKO's profile editor, enable **Shaders**, add that file as a custom shader, and enable the effect. This changes appearance, not performance. Turn it off if the image or frame rate gets worse.

MAKO's built-in sharpening can help with upscaling. Keep it moderate; strong sharpening at 720p can make cockpit text shimmer. Preserve cockpit texture quality, and reduce X-Plane's world objects, clouds, and shadows if the render scale alone is not enough.

## Hardware limits

Your fastfetch showed an i5-1135G7, Intel Iris Xe integrated graphics, 16 GB RAM, and a 1080p display. X-Plane's official requirements list Intel Arc GPUs, not Iris Xe, so this setup is outside the officially supported Intel GPU list. [X-Plane requirements](https://www.x-plane.com/kb/x-plane-12-system-requirements/)

DLSS 5 is not a fit for this iGPU. This kit uses a vendor-neutral spatial scaler instead of a neural-rendering or frame-generation path. MAKO's renderer is a separate upstream project; this repository does not contain its code.

## Status

The profiles and shader are published as an experimental kit. This machine has Gamescope but no X-Plane or MAKO installation, so I could not run these profiles in the simulator or measure source-FPS gains here.

## Files

- `profiles/mako-xp12-iris-xe.toml` — settings reference for the MAKO profile editor.
- `profiles/launch-source-900p.txt` and `profiles/launch-source-720p.txt` — Steam launch options.
- `shaders/XPA_NaturalGrade.fx` — optional color-grade shader.
- `legacy/XPlaneAdaptive.lua` — earlier FlyWithLua prototype, retained for reference.

## License

The profile files and original shader in this repository are MIT-licensed. MAKO, X-Plane, NVIDIA, and other referenced tools retain their own licenses and terms.
