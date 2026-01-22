/**
 * Martin Egli
 * 2026-01-11
 */
module cut_parts(cut_feile = 1, loc_res = 32) {
    // feile
    if(cut_feile) {
        translate([-100, -25.4/2, 0])
        cube([200, 25.4, 4]);
    }
    // m3 screws
    translate([0, -16, 0]) {
        translate([0, 0, -10])
        cylinder(d = 6, h = 6.5, $fn = loc_res);
        translate([0, 0, -3.5])
        cylinder(d1 = 6, d2 = 3.2, h = 2, $fn = loc_res);
        translate([0, 0, -10])
        cylinder(d = 3.2, h = 30, $fn = loc_res);
        translate([0, 0, 10])
        cylinder(d = 6.8, h = 10, $fn = 6);
    }
    translate([0, +16, 0]) {
        translate([0, 0, -10])
        cylinder(d = 6, h = 6.5, $fn = loc_res);
        translate([0, 0, -3.5])
        cylinder(d1 = 6, d2 = 3.2, h = 2, $fn = loc_res);
        translate([0, 0, -10])
        cylinder(d = 3.2, h = 30, $fn = loc_res);
        translate([0, 0, 10])
        cylinder(d = 6.8, h = 10, $fn = 6);
    }
    // 8 mm rod
    translate([-100, 0, 4+8/2])
    rotate([0, 90, 0])
    cylinder(d = 8, h = 200, $fn = loc_res);
    // spacer between rod
    translate([-100, -4/2, 3.9])
    cube([200, 4.1, 2]);
}

module holder1(show_cuts = 1, col = "LightGreen", loc_res = 32) {
    if(show_cuts) {
        cut_parts(loc_res = loc_res);
    }
    color(col)
    difference() {
        union() {
            hull() {
                translate([-10/2, +40/2, 14])
                rotate([0, 90, 0])
                cylinder(d = 4, h = 10, $fn = loc_res);
                translate([-10/2, -40/2, 14])
                rotate([0, 90, 0])
                cylinder(d = 4, h = 10, $fn = loc_res);                
                translate([-10/2, +(40/2-2), 4])
                cube([10, 4, 4]);
                translate([-10/2, -(40/2+2), 4])
                cube([10, 4, 4]);
            }
        }
        cut_parts(loc_res = loc_res);
    }
}

module holder2(show_cuts = 1, col = "LightBlue", loc_res = 32) {
    if(show_cuts) {
        cut_parts(loc_res = loc_res);
    }
    color(col)
    difference() {
        union() {
            hull() {
                translate([-10/2, +40/2, -2])
                rotate([0, 90, 0])
                cylinder(d = 4, h = 10, $fn = loc_res);
                translate([-10/2, -40/2, -2])
                rotate([0, 90, 0])
                cylinder(d = 4, h = 10, $fn = loc_res);                
                translate([-10/2, +(40/2-2), -0])
                cube([10, 4, 3.5]);
                translate([-10/2, -(40/2+2), -0])
                cube([10, 4, 3.5]);
            }
        }
        cut_parts(loc_res = loc_res);
    }
}

module holder3(show_cuts = 1, col = "LightGreen", loc_res = 32) {
    if(show_cuts) {
        cut_parts(cut_feile = 0, loc_res = loc_res);
    }
    color(col)
    difference() {
        union() {
            hull() {
                translate([-10/2, +40/2, -2])
                rotate([0, 90, 0])
                cylinder(d = 4, h = 10, $fn = loc_res);
                translate([-10/2, -40/2, -2])
                rotate([0, 90, 0])
                cylinder(d = 4, h = 10, $fn = loc_res);                
                translate([-10/2, +(40/2-2), -0])
                cube([10, 4, 3.5]);
                translate([-10/2, -(40/2+2), -0])
                cube([10, 4, 3.5]);
            }
        }
        cut_parts(cut_feile = 0, loc_res = loc_res);
    }
}

*holder1(0, loc_res = 64); // 3x
*holder2(0, loc_res = 64); // 2x
holder3(0, loc_res = 64); // 1x