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
							translate(v = [-107.0, 47.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [107.0, 47.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [-107.0, -47.0, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [107.0, -47.0, 0]) {
								cylinder(h = 3, r = 5);
							}
						}
					}
					union() {
						translate(v = [-105.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-105.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-105.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-37.5, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-37.5, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-37.5, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [37.5, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [37.5, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [37.5, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [105.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [105.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [105.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-105.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-105.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-105.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-37.5, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-37.5, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-37.5, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [37.5, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [37.5, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [37.5, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [105.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [105.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [105.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-105.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-97.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-90.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-82.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-75.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-67.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-60.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-52.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-30.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-22.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-15.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-7.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -30.0, -0.01]) {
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
						translate(v = [0.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [7.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [15.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [22.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [30.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [52.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [60.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [67.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [75.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [82.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [90.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [97.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, -30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, -15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, 15.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, 30.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-105.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-37.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [37.5, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [105.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
					}
				}
			}
		}
	}
}
