// ============================================================
//  Cup holder reducer insert – 2001 Toyota Sequoia front console
//  Parametric OpenSCAD model. Measure YOUR holder and edit the
//  "HOLDER" values below before printing the full insert.
// ============================================================

/* [What to print] */
// can12 = 12 oz standard can | slim = slim can (Red Bull, White Claw, etc.) | smallcup = tapered small cup / coffee cup | custom = use CUSTOM POCKET values
preset = "can12"; // [can12, slim, smallcup, custom]
// Print only a short ring first, to check the fit in the holder (uses little plastic)
test_ring = false;

/* [HOLDER – measure your console] */
// Inside diameter of the holder at the TOP edge (mm)
holder_top_d    = 90;
// Inside diameter of the holder at the BOTTOM (mm)
holder_bottom_d = 84;
// Depth from top edge to floor of the holder (mm)
holder_depth    = 68;
// Gap between insert and holder wall, per side (mm). Ribs take up the slack.
clearance       = 0.6;

/* [Insert options] */
// How far the insert sticks up above the console (mm). Taller = more support for tall cans
extra_height    = 8;
// Thickness of the insert floor (mm)
floor_t         = 2.4;
// Small vertical ribs that press against the holder for a snug fit
use_ribs        = true;
rib_count       = 6;
rib_height      = 0.9;
// Finger notch so you can grab short cups / pull the insert out
finger_notch    = true;
finger_notch_w  = 24;
finger_notch_d  = 28;
// Drain hole in the floor for spills
drain_d         = 8;

/* [CUSTOM POCKET (preset = custom)] */
custom_top_d    = 70;
custom_bottom_d = 62;

$fn = 120;

// ---------- pocket sizes per preset ----------
// [top diameter, bottom diameter]
function pocket() =
    preset == "can12"    ? [67.5, 67.0] :   // 12 oz can body = 66.3 mm
    preset == "slim"     ? [59.5, 59.0] :   // slim can body  = 58 mm
    preset == "smallcup" ? [76.0, 58.0] :   // tapered: most 8–16 oz paper/plastic cups
                           [custom_top_d, custom_bottom_d];

P          = pocket();
total_h    = holder_depth + extra_height;
out_bot_d  = holder_bottom_d - 2*clearance;
out_top_d  = holder_top_d    - 2*clearance;
// outer diameter where the insert leaves the holder; above that keep it straight
lip_d      = out_top_d;

module outer_body(h) {
    union() {
        // part inside the holder (follows the holder taper)
        cylinder(h = min(h, holder_depth), d1 = out_bot_d,
                 d2 = out_bot_d + (out_top_d - out_bot_d) * min(h, holder_depth) / holder_depth);
        // part above the console
        if (h > holder_depth)
            translate([0, 0, holder_depth - 0.01])
                cylinder(h = h - holder_depth + 0.01, d = lip_d);
        // friction ribs
        if (use_ribs)
            for (i = [0 : rib_count - 1])
                rotate([0, 0, i * 360 / rib_count + 30])
                    hull() {
                        translate([out_bot_d/2 - 1, 0, 4])           cylinder(h = 0.1, r = rib_height + 1, $fn = 16);
                        translate([out_top_d/2 - 1, 0, min(h, holder_depth) - 6]) cylinder(h = 0.1, r = rib_height + 1, $fn = 16);
                    }
    }
}

module pocket_cut(h) {
    pocket_h = h - floor_t;
    translate([0, 0, floor_t])
        cylinder(h = pocket_h + 0.1, d1 = P[1], d2 = P[0]);
    // drain hole
    translate([0, 0, -1]) cylinder(h = floor_t + 2, d = drain_d);
    // chamfer the top edge of the pocket so cans slide in easily
    translate([0, 0, h - 2]) cylinder(h = 2.1, d1 = P[0], d2 = P[0] + 4);
}

module finger_cut(h) {
    // U-shaped notch cut down the wall from the top
    translate([0, 0, h - finger_notch_d])
        rotate([0, 0, 0])
        hull() {
            translate([0, 0, finger_notch_w/2]) rotate([0, 90, 0]) cylinder(h = lip_d, d = finger_notch_w);
            translate([0, -finger_notch_w/2, finger_notch_d]) cube([lip_d, finger_notch_w, 10]);
        }
}

module insert() {
    h = test_ring ? 12 : total_h;
    difference() {
        outer_body(h);
        if (test_ring)
            translate([0, 0, -1]) cylinder(h = h + 2, d1 = out_bot_d - 6, d2 = out_bot_d + (out_top_d - out_bot_d) * h / holder_depth - 6);
        else
            pocket_cut(h);
        if (finger_notch && !test_ring) finger_cut(h);
    }
}

// sanity check: warn if the wall would be too thin
wall_bottom = (out_bot_d - P[1]) / 2;
if (wall_bottom < 1.6) echo("WARNING: wall at bottom is only ", wall_bottom, " mm – holder may be too small for this pocket");
echo("Insert height (mm): ", test_ring ? 12 : total_h, "  outer bottom d: ", out_bot_d, "  outer top d: ", out_top_d, "  pocket: ", P);

insert();
