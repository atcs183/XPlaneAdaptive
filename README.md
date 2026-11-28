# XPlaneAdaptive — Proton graphics profiles

A CachyOS profile kit for making X-Plane 12 look sharper and feel smoother on a 1920×1080 Intel Iris Xe laptop. It uses system-level Vulkan layers, so the core path works outside FlyWithLua and can sit under the Windows X-Plane build running through Proton.

This repository contains profile settings and an optional lightweight color-grade shader. It does not bundle third-party Vulkan layers, game binaries, Lossless Scaling files, or NVIDIA models.

## What this setup can do

- Render the sim at a lower resolution and upscale to 1080p with MAKO Scaler, which can improve *real* FPS when the Iris Xe is GPU-limited.
- Optionally generate intermediate display frames with MAKO FG through a Vulkan layer. This can make motion look smoother; it does not increase X-Plane's simulation or input-update rate.
- Apply a subtle, adjustable color grade and sharpening pass for a clearer, more filmic image.

The profile defaults to upscaling only. The separate frame-generation profile is an experiment: a 20 FPS source is below MAKO FG's stated normal target range, and the Iris Xe may not have enough GPU headroom to generate a clean 40 FPS output. It could help perceived smoothness, add artifacts, lower the source rate, or fail to activate. It cannot promise an XP11-level result.

## Why this is not DLSS 5

X-Plane 12 can be enhanced through injected Vulkan layers that scale the rendered image, estimate motion, and insert generated frames. DLSS 5 itself is a neural-rendering path with RTX requirements; it is not suitable for the Iris Xe iGPU shown by fastfetch. The X-Plane DLSS5 feeder project describes a Vulkan implicit layer and shader-estimated motion vectors, but lists RTX 20-series and newer as its supported hardware.

For this laptop, this kit targets MAKO's open Vulkan scaler and MAKO FG instead. MAKO is a separate upstream project. This repository does not contain its renderer or claim to be a new frame-generation engine.

## Install the Vulkan renderer

Install MAKO Renderer from its official [Linux releases](https://github.com/eugeniosegala/MAKO/releases). It supports Vulkan games launched through Proton and provides a profile UI. On CachyOS, use the official renderer guide for the current Arch package or standalone installation steps. Do not combine MAKO with another frame-generation or scaling Vulkan wrapper for X-Plane.

For the frame-generation mode, MAKO FG is included with the renderer and does not require Lossless Scaling. The optional LSFG model does require a separate Lossless Scaling installation; this kit does not use it.

## Add the profiles

Open the MAKO profile editor and create a profile matching `X-Plane.exe`. The settings in `profiles/mako-xp12-iris-xe.toml` are split into two named choices:

1. **XP12 Iris Xe — Upscale**: enable MAKO Scaler, set factor 1.2 and sharpening 0.55. Disable frame generation. At 1080p, 1.2× scaling corresponds to roughly 1600×900 input.
2. **XP12 Iris Xe — Smooth**: use the same scaler and turn on MAKO FG at 2× with the Performance motion mode. This is optional and more demanding.

Use MAKO's editor to create/edit profiles rather than replacing its full `conf.toml`; it may contain other games' settings. In Steam's X-Plane 12 **Launch Options**, wrap the game with MAKO:

Use `profiles/launch-upscale.txt` or `profiles/launch-smooth.txt` to select a named mode. If your MAKO install gives you a different wrapper path, use the complete launch option shown by MAKO's UI and keep the `MAKO_PROFILE` assignment.

## Add the optional natural color grade

In MAKO's profile editor, enable **Shaders** before launching the sim, choose **Add custom shader**, and register `shaders/XPA_NaturalGrade.fx`. Enable the effect in the profile. Start with the included defaults; the shader controls let you tune saturation, contrast, and highlight warmth. It is a small post-processing pass, not a lighting or weather replacement. Turn it off if it costs too much GPU time or the look is not to your taste.

MAKO's own bundled CAS/SMAA controls are also available in its UI. Avoid stacking strong sharpening with a low input resolution because that exaggerates aliasing and shimmer.

## Suggested X-Plane baseline

Start at 1600×900 in full-screen mode with one display. Keep cockpit textures readable, use low or medium world objects, and reduce cloud/shadow quality before cutting texture detail. If FPS does not improve when MAKO Scaler is enabled, the bottleneck is likely CPU-side or the scaling layer did not activate. In that case, generated frames will not repair the underlying sim rate.

## Files

- `profiles/mako-xp12-iris-xe.toml` — settings reference for the MAKO UI.
- `profiles/launch-upscale.txt` and `profiles/launch-smooth.txt` — Steam launch options for each mode.
- `shaders/XPA_NaturalGrade.fx` — optional custom color-grade shader.
- `legacy/XPlaneAdaptive.lua` — the earlier FlyWithLua prototype, retained for reference only.

## Status

Profile and shader are published as an experimental integration kit. This machine has Gamescope but does not have X-Plane 12, MAKO Renderer, or vkBasalt installed, so I cannot validate the visual result or frame pacing in the simulator here. No FPS uplift is claimed as measured.

## References

- [MAKO Renderer and MAKO FG](https://github.com/eugeniosegala/MAKO)
- [MAKO configuration guide](https://github.com/eugeniosegala/MAKO/blob/main/engine/docs/CONFIGURATION.md)
- [X-Plane DLSS5 feeder project](https://github.com/JCH2333/Flightsim-DLSS5)
- [Intel XeSS hardware support](https://www.intel.com/content/www/us/en/developer/topic-technology/gamedev/xess.html)
- [X-Plane 12 system requirements](https://www.x-plane.com/kb/x-plane-12-system-requirements/)

## License

The profile files and original shader in this repository are MIT-licensed. MAKO, X-Plane, NVIDIA, and other referenced tools remain under their own licenses and terms.
