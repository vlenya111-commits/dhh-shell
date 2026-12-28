.pragma library

var defaults = {
    gaps_in: 5,
    gaps_out: 10,
    border_size: 2,
    rounding: 10,
    blur_enabled: true,
    panel_opacity: 0.85,
    accent_color: "#7aa2f7",
    panel_height: 34,
    show_workspace_numbers: true
};

var limits = {
    gaps_in:       { min: 0,   max: 30,  step: 1 },
    gaps_out:      { min: 0,   max: 60,  step: 1 },
    border_size:   { min: 0,   max: 10,  step: 1 },
    rounding:      { min: 0,   max: 30,  step: 1 },
    panel_opacity: { min: 0.2, max: 1.0, step: 0.05 }
};
