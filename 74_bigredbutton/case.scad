use <electronics.scad>
use <button.scad>

module case_top_v100(show = 1, loc_res = 32) {
    if(show) {
        button();
        translate([0, -30, -10])
        esp32c3supermini();
    }

    // USB-C
    #translate([0, -20, -(9-4/2)])
    rotate([90, 0, 0])
    hull() {
        translate([+(9-3)/2, 0, 0])
        cylinder(d= 4, h = 20, $fn = loc_res);
        translate([-(9-3)/2, 0, 0])
        cylinder(d= 4, h = 20, $fn = loc_res);
    }
}
case_top_v100();