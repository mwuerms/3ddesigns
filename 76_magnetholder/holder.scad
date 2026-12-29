/**
 * Martin Egli
 * 2026-12-28
 */
module cut_screw3_5x20mm(loc_res = 32) {
    translate([0, 0, -2.4])
    cylinder(d = 7.6, h = 2.4, $fn = loc_res);
    hull() {
        translate([0, 0, -0.1])
        cylinder(d = 7.6, h = 0.1, $fn = loc_res);
        translate([0, 0, 0])
        cylinder(d = 4, h = 3, $fn = loc_res);
    }
    translate([0, 0, 0])
    cylinder(d = 4, h = 10, $fn = loc_res);
}
*cut_screw3_5x20mm();

// magnet = 20 x 5 mm
module holderav100(loc_res = 32) {
    difference() {
        translate([0, 0, 0])
        cylinder(d = 20+4, h = 5+3, $fn = loc_res);
        // cut magnet
        translate([0, 0, -1])
        cylinder(d = 20.2, h = 5.1+1, $fn = loc_res);
        // cut screw
        translate([0, 0, (5+3)-2.4])
        cut_screw3_5x20mm(loc_res = loc_res);
        // look inside
        *cube(40);
    }
}

module holderbv100(loc_res = 32) {
    difference() {
        translate([0, 0, 5+3])
        hull() {
            cylinder(d = 20+4, h = 0.4, $fn = loc_res);
            cylinder(d = 20, h = 5+3, $fn = loc_res);
        }
        // cut wood
        translate([0, 0, 5+3+0.8])
        cylinder(d = 20.2, h = 10, $fn = loc_res);
        // cut screw
        translate([0, 0, (5+3)-2.4])
        cut_screw3_5x20mm(loc_res = loc_res);
        // look inside
        *cube(40);
    }
}
*holderav100(128);
holderbv100(128);
