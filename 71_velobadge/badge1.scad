/**
 * Martin Egli
 * 2025-06-15
 */

module roundbody(dia1 = 90, th = 6, loc_res = 32) {
    hull() {
        translate([0, 0, -th])
        cylinder(d = dia1-2, h = th, $fn = loc_res);
        translate([0, 0, -(th-1)])
        cylinder(d = dia1, h = th-2, $fn = loc_res);
    }    
}

module mount_cutout(loc_res = 32) {
    rotate([90, 0, 0])
    difference() {
        translate([0, 0, -2])
        cylinder(r = 6, h = 4, $fn = loc_res);
        translate([0, 0, -3])
        cylinder(r = 4, h = 6, $fn = loc_res);
    }
}

module starbody(dia1 = 90-6, th = 1, nb_edges = 12, loc_res = 32) {
    rotate([0, 0,  0])
    translate([-dia1*sqrt(2)/4, -dia1*sqrt(2)/4, 0])
    cube([dia1/sqrt(2), dia1/sqrt(2), th]);
    rotate([0, 0, 30])
    translate([-dia1*sqrt(2)/4, -dia1*sqrt(2)/4, 0])
    cube([dia1/sqrt(2), dia1/sqrt(2), th]);
    rotate([0, 0, 60])
    translate([-dia1*sqrt(2)/4, -dia1*sqrt(2)/4, 0])
    cube([dia1/sqrt(2), dia1/sqrt(2), th]);
}

module inprint(th = 2) {
    translate([-40/2, 15, 0])
    linear_extrude(th)
    text("Super", size = 10, font = "Liberation Sans:style=bold");
    translate([-35/2, -4, 0])
    linear_extrude(th)
    text("Velo-", size = 10, font = "Liberation Sans:style=bold");
    translate([-50/2, -20, 0])
    linear_extrude(th)
    text("fahrerin", size = 10, font = "Liberation Sans:style=bold");
}

module badge(loc_res = 32) {
    difference() {
        union() {
            difference() {
                translate([0, 0, 0])
                roundbody(loc_res = 4*loc_res);
                translate([-31/2, -26, -6])
                mount_cutout();
                translate([+31/2, -26, -6])
                mount_cutout();
                translate([-31/2, +26, -6])
                mount_cutout();
                translate([+31/2, +26, -6])
                mount_cutout();
                
                translate([-31/2, -100/2, -6])
                rotate([-90, 0, 0])
                cylinder(d = 4, h = 100, $fn = 32);
                translate([+31/2, -100/2, -6])
                rotate([-90, 0, 0])
                cylinder(d = 4, h = 100, $fn = 32);
            }
            translate([0, 0, 0])
            starbody();
        }
        translate([0, 0, 0])
        inprint();
    }
}

badge();
