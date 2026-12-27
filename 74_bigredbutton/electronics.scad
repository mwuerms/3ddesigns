module buttonPTS526(col = "Silver", loc_res = 32) {
// origin in the middle, at the bottom
    color(col) {
        hull() {
            translate([-3/2, -4.8/2, 0])
            cube([3, 4.8, 1]);
            translate([-4.8/2, -3/2, 0])
            cube([4.8, 3, 1]);
        }
        translate([0, 0, 0])
        cylinder(d =2, h = 1.5, $fn = loc_res);
    }
}
*buttonPTS526();

module esp32c3supermini(col = "DarkGray", th = 1.6, loc_res = 32) {
    difference() {
        union() {
            // PCB
            color(col)
            translate([-18/2, 0, 0])
            cube([18, 23, th]);
            // USB-C
            color("LightGray")
            translate([0, 7.5-1.5, th+3/2])
            rotate([90, 0, 0])
            hull() {
                translate([+(9-3)/2, 0, 0])
                cylinder(d= 3, h = 7.5, $fn = loc_res);
                translate([-(9-3)/2, 0, 0])
                cylinder(d= 3, h = 7.5, $fn = loc_res);
            }
            // pins
            for(n = [0:1:7]) {
                translate([+(15.2/2), n*2.54+1.5, -0.1])
                cylinder(d = 1.8, h = th + 0.2, $fn = loc_res);
                translate([-(15.2/2), n*2.54+1.5, -0.1])
                cylinder(d = 1.8, h = th + 0.2, $fn = loc_res);
            }
            // "headers"
            *color("White")
            for(n = [0:1:7]) {
                translate([+(15.2/2)-2.54/2, n*2.54+1.5-2.54/2, -2.54])
                cube(2.54);
                translate([-(15.2/2)-2.54/2, n*2.54+1.5-2.54/2, -2.54])
                cube(2.54);
            }
        }
        // holes
        for(n = [0:1:7]) {
            translate([+(15.2/2), n*2.54+1.5, -0.2])
            cylinder(d = 1.0, h = th + 0.4, $fn = loc_res);
            translate([-(15.2/2), n*2.54+1.5, -0.2])
            cylinder(d = 1.0, h = th + 0.4, $fn = loc_res);
        }
    }
    
}
*esp32c3supermini();
