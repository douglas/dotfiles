-- Spaces, the Omarchy shell plugin (io.github.douglas.spaces), draws the
-- workspace overview. It handles its own keys while open, so it needs no
-- submap, only the keys that open it.
hl.unbind("CTRL + UP")
-- Ctrl+Down stays unbound so apps get it, like on the Mac.
hl.unbind("CTRL + DOWN")
hl.unbind("mouse:275")
o.bind("CTRL + UP", "Mission Control", hl.dsp.global("spaces:toggle"))
o.bind("mouse:275", nil, hl.dsp.global("spaces:toggle"), { mouse = true })
