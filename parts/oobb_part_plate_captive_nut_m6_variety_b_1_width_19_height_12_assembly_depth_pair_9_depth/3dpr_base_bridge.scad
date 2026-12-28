// Base SHA256 4fa9f5569ae59d36bd1a2e7df631fe70394daf21814f69ae23cd8e26380ea05c
// Stacked bases only. Keep 3dpr_base.scad next to this file.
// The first two layers span the nut opening of the preceding copy.
layer = 0.2;
bore = 6.5;
span = 11.9;
centres = [[0.0, -120.0], [0.0, -105.0], [0.0, -90.0], [0.0, -75.0], [0.0, -60.0], [0.0, -45.0], [0.0, -30.0], [0.0, -15.0], [0.0, 0.0], [0.0, 15.0], [0.0, 30.0], [0.0, 45.0], [0.0, 60.0], [0.0, 75.0], [0.0, 90.0], [0.0, 105.0], [0.0, 120.0]];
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
