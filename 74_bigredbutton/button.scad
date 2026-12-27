module button(col = "Red", loc_res = 32) {
    color("Silver") {
        translate([0, 0, 0])
        cylinder(d = 22, h = 15, $fn = loc_res);
        translate([0, 0, 15-2])
        hull() {
            cylinder(d = 25, h = 2, $fn = loc_res);
            cylinder(d = 22, h = 3, $fn = loc_res);
        }
        translate([+8/2, 0, -10])
        cylinder(d = 5, h = 15, $fn = loc_res);
        translate([-8/2, 0, -10])
        cylinder(d = 5, h = 15, $fn = loc_res);
    }
    color("Blue") {
        translate([0, 0, -3])
        cylinder(d = 12, h = 3.5, $fn = loc_res);
        translate([-15/2, -6/2, -8])
        cube([15, 6, 8.5]);
    }
    color(col) {
        translate([0, 0, 0])
        cylinder(d = 18, h = 20, $fn = loc_res);
        translate([0, 0, 25-6])
        hull() {
            cylinder(d = 30, h = 3, $fn = loc_res);
            cylinder(d = 15, h = 6, $fn = loc_res);
        }
    }
}
button();