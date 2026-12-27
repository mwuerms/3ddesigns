/**
 * Martin Egli
 * 2026-12-27
 */

module m4adapterv100(loc_res = 32) {
    difference() {
        cylinder(d = 15, h = 10, $fn = loc_res);
        // M4 hole
        translate([0, 0, -1])
        cylinder(d = 4.3, h = 10+2, $fn = loc_res);
        // M4 Nut
        translate([-0.4, 0, 3])
        hull() {
            translate([0, 0, 0])
            cylinder(d = 8.4, h = 3.4, $fn = 6);
            translate([10, 0, 0])
            cylinder(d = 8.4, h = 3.4, $fn = 6);
        }
    }
}
m4adapterv100();