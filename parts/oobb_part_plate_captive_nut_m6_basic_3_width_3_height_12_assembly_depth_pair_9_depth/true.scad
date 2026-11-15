$fn = 100;

module rounded_face(width, height) {
          hull() for(x=[-width/2+5,width/2-5])
            for(y=[-height/2+5,height/2-5])
              translate([x,y,1.5]) rotate_extrude($fn=100)
                translate([3.5,0]) circle(r=1.5,$fn=32);
        }

difference() {
	union() {
		hull() {
			translate(v = [-17.0, 17.0, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [17.0, 17.0, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [-17.0, -17.0, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [17.0, -17.0, 0]) {
				cylinder(h = 9, r = 5);
			}
		}
		translate(v = [0, 54, 0]) {
			rounded_face(height = 44, width = 44);
		}
	}
	union() {
		translate(v = [-15.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5]) {
							linear_extrude(height = 5) {
								polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 2.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, -15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 15.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 46.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 61.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 46.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 61.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.01]) {
							cylinder(h = 3.01, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 46.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 61.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 46.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 61.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, -15.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [-15.0, 0.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [-15.0, 15.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -15.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 0.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 15.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [15.0, -15.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [15.0, 0.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [15.0, 15.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [-7.5, -7.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [-7.5, 7.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [7.5, -7.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [7.5, 7.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [-15.0, 39.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [-15.0, 54.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [-15.0, 69.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 39.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 54.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 69.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [15.0, 39.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [15.0, 54.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [15.0, 69.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
	}
}
