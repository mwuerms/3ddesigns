/**
 * Martin Egli
 * 2025-12-30
 */

module hold01(loc_res = 32) {
    difference() {
        union() {
            // case
            translate([-22/2+4, -22/2, -22/2])
            cube(22);
        }
        // cut M8 rod
        translate([0, 0, -30/2])
        rotate([0, 0, 0])
        cylinder(d = 8.2, h = 30, $fn = loc_res);
        // cut M8 screw
        translate([0, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 8.2, h = 30, $fn = loc_res);
        // cut M8 head
        translate([-20, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 15, h = 31, $fn = 6);
    }
}

module hold02(loc_res = 32) {
    difference() {
        hull() {
            // case
            translate([-0, -24/2, -16/2])
            cube([8, 24, 16]);
            
            translate([-2, 24/2, +(16/2-2)])
            rotate([90, 0, 0])
            cylinder(d=4, h= 24, $fn = loc_res);
            translate([-2, 24/2, -(16/2-2)])
            rotate([90, 0, 0])
            cylinder(d=4, h= 24, $fn = loc_res);
        }
        // cut M8 screw
        translate([-10, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 8.2, h = 10.1, $fn = loc_res);    
        // cut M8 head
        translate([0, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 15, h = 6+3, $fn = 6);
        // cut gleitlager
        translate([15/2+6, 26/2, 0])
        rotate([90, 0, 0])
        cylinder(d = 15.2, h = 26, $fn = loc_res);
    }    
    // gleitlager
    *color("LightGray")
    translate([15/2+6+1, 24/2, 0])
    rotate([90, 0, 0])
    cylinder(d = 15, h = 24, $fn = loc_res);
}

module hold02a(loc_res = 32) {
    difference() {
        hull() {
            // case
            translate([-0, -24/2, -17/2])
            cube([8, 24, 17]);
            
            translate([-2, 24/2, +(17/2-2)])
            rotate([90, 0, 0])
            cylinder(d=4, h= 24, $fn = loc_res);
            translate([-2, 24/2, -(17/2-2)])
            rotate([90, 0, 0])
            cylinder(d=4, h= 24, $fn = loc_res);
        }
        // cut M8 screw
        translate([-10, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 8.2, h = 10.1, $fn = loc_res);    
        // cut M8 head
        translate([0, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 16, h = 6+3, $fn = loc_res);
        // cut gleitlager
        translate([15/2+6, 26/2, 0])
        rotate([90, 0, 0])
        cylinder(d = 15.2, h = 26, $fn = loc_res);
    }    
    // gleitlager
    *color("LightGray")
    translate([15/2+6+1, 24/2, 0])
    rotate([90, 0, 0])
    cylinder(d = 15, h = 24, $fn = loc_res);
}


module hold03(loc_res = 32) {
    difference() {
        hull() {
            // case
            translate([-16/2, -24/2, -12])
            cube([16, 24, 8]);
            
            translate([-(16/2-2), 24/2, +(16/2+2)])
            rotate([90, 0, 0])
            cylinder(d=4, h= 24, $fn = loc_res);
            translate([+(16/2-2), 24/2, +(16/2+2)])
            rotate([90, 0, 0])
            cylinder(d=4, h= 24, $fn = loc_res);
        }
        // cut M8 screw
        translate([-10, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 8.2, h = 10.1, $fn = loc_res);    
        // cut M8 head
        translate([0, 0, 0])
        rotate([0, 90, 0])
        cylinder(d = 15, h = 6+3, $fn = 6);
        // cut gleitlager
        translate([0, 26/2, -(15/2+9)])
        rotate([90, 0, 0])
        cylinder(d = 15.2, h = 26, $fn = loc_res);
    }    
    // gleitlager
    *color("LightGray")
    translate([0, 24/2, -(15/2+9+1)])
    rotate([90, 0, 0])
    cylinder(d = 15, h = 24, $fn = loc_res);
}
//translate([0, 0, 0])
*hold01();
//translate([30, 0, 0])
hold03();
