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
							translate(v = [-92.0, 92.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [92.0, 92.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [-92.0, -92.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [92.0, -92.0, 0]) {
								cylinder(h = 3, r = 5);
							}
						}
					}
					union() {
						translate(v = [-82.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-82.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-82.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-82.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-82.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-82.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-82.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-82.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-22.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [22.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, -82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, -22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, 22.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [82.5, 82.5, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-90.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-90.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-75.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-60.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-30.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-15.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [0.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [15.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [30.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [45.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [60.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, -90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [75.0, 90.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, -75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, -60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, 60.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [90.0, 75.0, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-82.5, -82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 82.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
					}
				}
			}
		}
	}
}
