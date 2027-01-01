$fn = 100;

difference() {
	union() {
		hull() {
			translate(v = [-2.0, 152.0, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [2.0, 152.0, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [-2.0, -152.0, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [2.0, -152.0, 0]) {
				cylinder(h = 3, r = 5);
			}
		}
	}
	union() {
		translate(v = [0, -142.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -82.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -22.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 22.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 82.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 142.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -142.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.8);
						}
					}
					union();
				}
			}
		}
		translate(v = [0, -82.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.8);
						}
					}
					union();
				}
			}
		}
		translate(v = [0, -22.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.8);
						}
					}
					union();
				}
			}
		}
		translate(v = [0, 22.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.8);
						}
					}
					union();
				}
			}
		}
		translate(v = [0, 82.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.8);
						}
					}
					union();
				}
			}
		}
		translate(v = [0, 142.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.8);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -150.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -135.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -120.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -105.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 105.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 120.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 135.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 150.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-3.6, -144.3, -0.01]) {
			cube(size = [7.2, 3.6, 0.21000000000000002]);
		}
		translate(v = [-1.8, -144.3, -0.01]) {
			cube(size = [3.6, 3.6, 0.41000000000000003]);
		}
		translate(v = [-3.6, -84.3, -0.01]) {
			cube(size = [7.2, 3.6, 0.21000000000000002]);
		}
		translate(v = [-1.8, -84.3, -0.01]) {
			cube(size = [3.6, 3.6, 0.41000000000000003]);
		}
		translate(v = [-3.6, -24.3, -0.01]) {
			cube(size = [7.2, 3.6, 0.21000000000000002]);
		}
		translate(v = [-1.8, -24.3, -0.01]) {
			cube(size = [3.6, 3.6, 0.41000000000000003]);
		}
		translate(v = [-3.6, 20.7, -0.01]) {
			cube(size = [7.2, 3.6, 0.21000000000000002]);
		}
		translate(v = [-1.8, 20.7, -0.01]) {
			cube(size = [3.6, 3.6, 0.41000000000000003]);
		}
		translate(v = [-3.6, 80.7, -0.01]) {
			cube(size = [7.2, 3.6, 0.21000000000000002]);
		}
		translate(v = [-1.8, 80.7, -0.01]) {
			cube(size = [3.6, 3.6, 0.41000000000000003]);
		}
		translate(v = [-3.6, 140.7, -0.01]) {
			cube(size = [7.2, 3.6, 0.21000000000000002]);
		}
		translate(v = [-1.8, 140.7, -0.01]) {
			cube(size = [3.6, 3.6, 0.41000000000000003]);
		}
	}
}
