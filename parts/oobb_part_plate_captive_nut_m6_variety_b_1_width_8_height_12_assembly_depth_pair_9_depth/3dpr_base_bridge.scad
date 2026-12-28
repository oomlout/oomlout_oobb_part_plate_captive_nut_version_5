// Base SHA256 3ec8d58205ef57a43a3d0c8c6b553024030173e12fe1818bfcda50647b629fb4
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 6.5;
span = 11.9;
centres = [[0.0, -37.5], [0.0, -22.5], [0.0, -7.5], [0.0, 7.5], [0.0, 22.5], [0.0, 37.5]];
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
