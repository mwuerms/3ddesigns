/**
 * Martin Egli
 * 2026-01-22
 * "ME" stencil
 */

module me_cut(th = 0.4) {
    scale([0.15, 0.15, 1])
    linear_extrude(th)
    import("me4mm.dxf");
}

module me_stencil(th = 0.4, loc_res = 32) {
    difference() {
        cube([25, 30, th]);
        translate([5, 5, -1])
        me_cut(th = th+2);
    }
}

me_stencil();