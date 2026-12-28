$fn = 100;

union() {
	translate(v = [0, 0, 0]) {
		projection() {
			intersection() {
				translate(v = [-500, -500, 1.5]) {
					cube(size = [1000, 1000, 0.1]);
				}
				difference() {
					union() {
						hull() {
							translate(v = [-2.0, 167.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [2.0, 167.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [-2.0, -167.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [2.0, -167.0, 0]) {
								cylinder(h = 3, r = 5);
							}
						}
					}
					union() {
						translate(v = [0, -165.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, -97.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, -30.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 30.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 97.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 165.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, -165.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, -97.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, -30.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 30.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 97.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0, 165.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0.0, -157.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -150.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -142.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -135.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -127.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -120.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -112.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -105.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -67.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 67.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 105.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 112.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 120.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 127.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 135.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 142.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 150.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 157.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0, -165.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0, -97.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0, 97.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0, 165.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
					}
				}
			}
		}
	}
}
