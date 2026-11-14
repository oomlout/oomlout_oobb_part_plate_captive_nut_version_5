$fn = 50;

difference() {
	union() {
		hull() {
			translate(v = [-69.5, 69.5, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [69.5, 69.5, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [-69.5, -69.5, 0]) {
				cylinder(h = 3, r = 5);
			}
			translate(v = [69.5, -69.5, 0]) {
				cylinder(h = 3, r = 5);
			}
		}
	}
	union() {
		translate(v = [-60.0, -60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-60.0, 0.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-60.0, 60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [60.0, -60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [60.0, 0.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [60.0, 60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-60.0, -60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [-60.0, 0.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [-60.0, 60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [60.0, -60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [60.0, 0.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [60.0, 60.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
					}
					union();
				}
			}
		}
		translate(v = [-67.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-67.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-52.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-37.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-22.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-7.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [7.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [22.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [37.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [52.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [67.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-60.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
	}
}
