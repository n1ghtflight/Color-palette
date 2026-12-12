// ============================================================
//  One-size AUTO-ADJUSTING cup holder insert
//  2001 Toyota Sequoia front console
//
//  Curved flexible fins bend out of the way as a drink is
//  pushed in, so one insert grips:
//    slim cans (58 mm) · 12/16 oz cans (66 mm) · small cups,
//    coffee cups, water bottles · up to ~80 mm wide drinks.
//  Big drinks just fold the fins flat against the wall.
//
//  PRINT IN TPU (95A recommended).
// ============================================================

/* [HOLDER – measure your console] */
// Inside diameter of the holder at the TOP edge (mm)
holder_top_d    = 90;
// Inside diameter of the holder at the BOTTOM (mm)
holder_bottom_d = 84;
// Depth from top edge to floor of the holder (mm)
holder_depth    = 68;
// Gap between insert and holder wall, per side (mm)
clearance       = 0.4;

/* [Fins] */
// Gap the fins leave in the middle. A bit smaller than the thinnest drink (slim can = 58 mm)
grip_d          = 55;
// Number of fins
fin_count       = 7;
// Fin thickness (mm). TPU: 1.6–2.0 · PETG: 0.9–1.0 (stiffer material = thinner fins)
fin_t           = 1.8;
// How much each fin curves around (degrees). More curve = softer fin
fin_sweep       = 60;

/* [Shell] */
shell_wall      = 2.0;
// How far the insert sticks up above the console (mm)
extra_height    = 6;
// Floor ring under the fins (mm). The middle is open.
floor_t         = 1.6;
// Small ribs on the outside for a snug fit
use_ribs        = true;
rib_count       = 6;
rib_height      = 0.8;
// Print only a short shell ring to check the fit in the holder
test_ring       = false;

$fn = 120;

total_h   = test_ring ? 12 : holder_depth + extra_height;
out_bot_d = holder_bottom_d - 2*clearance;
out_top_d = holder_top_d    - 2*clearance;
function out_d_at(z) = out_bot_d + (out_top_d - out_bot_d) * min(z, holder_depth) / holder_depth;

module outer_body(h) {
    cylinder(h = min(h, holder_depth), d1 = out_bot_d, d2 = out_d_at(h));
    if (h > holder_depth)
        translate([0, 0, holder_depth - 0.01]) cylinder(h = h - holder_depth + 0.01, d = out_top_d);
    if (use_ribs)
        for (i = [0 : rib_count - 1]) rotate(i * 360 / rib_count + 15)
            hull() {
                translate([out_bot_d/2 - 1, 0, 3]) cylinder(h = 0.1, r = rib_height + 1, $fn = 16);
                translate([out_d_at(min(h, holder_depth)) / 2 - 1, 0, min(h, holder_depth) - 5])
                    cylinder(h = 0.1, r = rib_height + 1, $fn = 16);
            }
}

module shell(h) {
    difference() {
        outer_body(h);
        translate([0, 0, -0.01])
            cylinder(h = min(h, holder_depth) + 0.02, d1 = out_bot_d - 2*shell_wall, d2 = out_d_at(h) - 2*shell_wall);
        if (h > holder_depth)
            translate([0, 0, holder_depth - 0.01]) cylinder(h = h - holder_depth + 0.1, d = out_top_d - 2*shell_wall);
    }
}

// one curved fin in 2D: a spiral strip from the wall to the grip circle
module fin_2d() {
    r0 = out_top_d / 2;        // starts inside the wall; trimmed by the shell later
    r1 = grip_d / 2 + fin_t / 2;
    steps = 24;
    for (i = [0 : steps - 1]) hull() {
        for (t = [i / steps, (i + 1) / steps]) {
            r = r0 + (r1 - r0) * t;
            a = fin_sweep * t;
            translate([r * cos(a), r * sin(a)]) circle(d = fin_t, $fn = 16);
        }
    }
}

module fins(h) {
    intersection() {
        linear_extrude(height = h) for (i = [0 : fin_count - 1]) rotate(i * 360 / fin_count) fin_2d();
        // keep fins inside the shell
        outer_body(h);
        // lead-in: fin tips are cut back at the top so drinks slide in instead of catching
        union() {
            cylinder(h = h - 14, d = out_top_d + 10);
            translate([0, 0, h - 14.01]) cylinder(h = 14.02, d1 = out_top_d + 10, d2 = grip_d + 22);
        }
    }
}

module floor_ring() {
    difference() {
        cylinder(h = floor_t, d = out_bot_d - 0.5);
        translate([0, 0, -1]) cylinder(h = floor_t + 2, d = grip_d + 4);
    }
}

if (test_ring) shell(total_h);
else union() { shell(total_h); fins(total_h); floor_ring(); }

echo("Insert height:", total_h, " outer d bottom/top:", out_bot_d, out_top_d, " grip d:", grip_d);
