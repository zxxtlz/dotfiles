-- Local Hyprland plugins.
--
-- Hypredging moves a window to the neighbouring workspace when it is dragged
-- to the left or right screen edge and held there. It is ABI-sensitive, so the
-- installed .so must match the running Hyprland commit (v0.7.0 for 0.57.2).
--
-- Declarative on purpose: `hl.plugin.load` records the path, Hyprland loads it
-- after the first config pass and reloads the config, and only then are the
-- plugin's config keys valid. The same file also runs on that second pass, so
-- this stays in sync with a plain `hyprctl reload`.
--
-- The guard is deliberate: if the load fails (e.g. after a Hyprland upgrade),
-- setting plugin.* keys would throw "unknown config key" errors. Skipping them
-- keeps the rest of the config clean until the plugin is rebuilt.
local so = "/home/zxx/.local/lib/hyprland/hypredging.so"

local function plugin_loaded(name)
    for _, plugin in ipairs(hl.get_loaded_plugins()) do
        if plugin.name == name then
            return true
        end
    end
    return false
end

hl.plugin.load(so)

if plugin_loaded("hypredging") then
    hl.config({
        plugin = {
            hypredging = {
                -- How long a dragged window must sit at the edge before the
                -- workspace switches: 350 ms is long enough that a quick drag
                -- across the screen never triggers, short enough that holding the
                -- window there feels deliberate instead of laggy.
                edge_delay_ms = 350,
                -- Cooldown before the same edge can fire again, so one long hold
                -- moves exactly one workspace.
                rearm_delay_ms = 350,
            },
        },
    })
end
