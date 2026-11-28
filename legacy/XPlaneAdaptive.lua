-- X-Plane Adaptive: conservative scenery-distance governor for X-Plane 12.
-- Requires FlyWithLua NG+ in the same X-Plane process.
--
-- This script adjusts one undocumented X-Plane art control. It changes scenery
-- object LOD only; it does not generate frames, alter aircraft systems, or
-- change texture quality. See README.md before use.

local XPA_TARGET_FPS = 30
local XPA_LOW_HYSTERESIS = 2
local XPA_HIGH_HYSTERESIS = 4
local XPA_STEP = 0.08
local XPA_MAX_EXTRA_LOD = 1.20
local XPA_TICK_SECONDS = 1

dataref("xpa_frame_period", "sim/operation/misc/frame_rate_period", "readonly")
dataref("xpa_lod_bias", "sim/private/controls/reno/LOD_bias_rat", "writable")

local xpa_original_lod = xpa_lod_bias
local xpa_average_fps = nil
local xpa_active = true

local function xpa_clamp(value, low, high)
    if value < low then return low end
    if value > high then return high end
    return value
end

function xpa_restore()
    if xpa_original_lod ~= nil then
        xpa_lod_bias = xpa_original_lod
    end
end

function xpa_toggle()
    xpa_active = not xpa_active
    if not xpa_active then
        xpa_restore()
        print("XPlaneAdaptive: paused; restored starting scenery distance")
    else
        print("XPlaneAdaptive: adaptive mode enabled")
    end
end

function xpa_reset()
    xpa_restore()
    xpa_average_fps = nil
    print("XPlaneAdaptive: scenery distance restored to startup value")
end

create_command(
    "XPlaneAdaptive/toggle",
    "Toggle adaptive scenery distance",
    "xpa_toggle()", "", ""
)
create_command(
    "XPlaneAdaptive/restore",
    "Restore startup scenery distance",
    "xpa_reset()", "", ""
)

function xpa_update()
    if not xpa_active or xpa_original_lod == nil then return end

    local period = xpa_frame_period
    if period == nil or period <= 0 then return end

    local fps = 1.0 / period
    if fps < 1 or fps > 300 then return end

    -- Smooth out single-frame spikes so scenery does not pulse in and out.
    if xpa_average_fps == nil then
        xpa_average_fps = fps
    else
        xpa_average_fps = xpa_average_fps * 0.75 + fps * 0.25
    end

    local min_lod = xpa_original_lod
    local max_lod = xpa_original_lod + XPA_MAX_EXTRA_LOD

    if xpa_average_fps < XPA_TARGET_FPS - XPA_LOW_HYSTERESIS then
        -- Higher LOD bias means shorter scenery-object draw distance.
        xpa_lod_bias = xpa_clamp(xpa_lod_bias + XPA_STEP, min_lod, max_lod)
    elseif xpa_average_fps > XPA_TARGET_FPS + XPA_HIGH_HYSTERESIS then
        xpa_lod_bias = xpa_clamp(xpa_lod_bias - XPA_STEP, min_lod, max_lod)
    end
end

do_often("xpa_update()")
do_on_exit("xpa_restore()")

print("XPlaneAdaptive: active; target " .. XPA_TARGET_FPS .. " FPS. " ..
      "Bind XPlaneAdaptive/toggle or XPlaneAdaptive/restore in Keyboard settings.")
