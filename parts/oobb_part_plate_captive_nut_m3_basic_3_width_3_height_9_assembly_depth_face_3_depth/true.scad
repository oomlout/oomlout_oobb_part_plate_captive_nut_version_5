$fn = 50;

difference() {
	union() {
		hull() {
			translate(v = [-17.0, 17.0, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [17.0, 17.0, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [-17.0, -17.0, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [17.0, -17.0, 0]) {
				cylinder(h = 3, r = 5);
			}
		}
	}
	union() {
		translate(v = [-15.0, -15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, -15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, -15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, -15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 15.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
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
		translate(v = [15.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [15.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [15.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-15.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-15.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [15.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [15.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
	}
}
