// Base SHA256 fed11ca8ece46bf417e13287172b05bceb892a8d0625db0ef438245cc589107b
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 3.6;
span = 7;
centres = [[0.0, -22.5], [0.0, -15.0], [0.0, -7.5], [0.0, 0.0], [0.0, 7.5], [0.0, 15.0], [0.0, 22.5]];
module base() {
    include <3dpr_base.scad>
}
difference() {
    base();
    for (p=centres) translate([p[0],p[1],-0.01]) {
        translate([-span/2,-bore/2,0]) cube([span,bore,layer+0.01]);
        translate([-bore/2,-bore/2,0]) cube([bore,bore,2*layer+0.01]);
    }
}
