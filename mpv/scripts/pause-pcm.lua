-- With Dolby Digital passthrough (5.1 sources), a paused stream leaves the HDMI output carrying no Dolby frames,
-- and the soundbar ticks until the output closes. So while paused, switch the audio chain to plain PCM (which idles
-- silently) and go back to Dolby on play. Stereo sources are PCM anyway and are left alone.
local saved = nil   -- {af=..., spdif=...} while we're in the paused-PCM state

local function is_spdif()
    local p = mp.get_property_native("audio-out-params")
    return p and p.format and p.format:find("^spdif") ~= nil
end

mp.observe_property("pause", "bool", function(_, paused)
    if paused and not saved and is_spdif() then
        saved = {af = mp.get_property("af"), spdif = mp.get_property("audio-spdif")}
        mp.set_property("audio-spdif", "")
        mp.set_property("af", "")
        mp.command("ao-reload")
    elseif not paused and saved then
        mp.set_property("audio-spdif", saved.spdif)
        mp.set_property("af", saved.af)
        saved = nil
        mp.command("ao-reload")
    end
end)

-- a new file starts with the configured chain again
mp.register_event("start-file", function() saved = nil end)
