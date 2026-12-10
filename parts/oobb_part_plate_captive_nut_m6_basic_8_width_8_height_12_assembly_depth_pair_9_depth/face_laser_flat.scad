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
							translate(v = [-54.5, 54.5, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [54.5, 54.5, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [-54.5, -54.5, 0]) {
								cylinder(h = 3, r = 5);
							}
							translate(v = [54.5, -54.5, 0]) {
								cylinder(h = 3, r = 5);
							}
						}
					}
					union() {
						translate(v = [-45.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-45.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-45.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [45.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [45.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [45.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-45.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-45.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-45.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [0.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [45.0, -45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [45.0, 0.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [45.0, 45.0, 3]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union();
									union();
								}
							}
						}
						translate(v = [-52.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-52.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-52.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-52.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-52.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-52.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-52.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-52.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-37.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-22.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-7.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [7.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [22.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [37.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, -52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, -37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, -22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, -7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, 7.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, 22.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, 37.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [52.5, 52.5, -0.01]) {
							cylinder(h = 3.02, r = 3.0);
						}
						translate(v = [-45.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [-45.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [0.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, -45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 0.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
						translate(v = [45.0, 45.0, -0.01]) {
							cylinder(h = 3.02, r = 1.5);
						}
					}
				}
			}
		}
	}
}
