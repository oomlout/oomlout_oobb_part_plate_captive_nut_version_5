// Finish the base through Z=9 mm; pause before the first layer above it.
// Insert the working nuts, then resume. Set the pause in your slicer.
// One-piece version: no joining screws, countersinks or underside joining-nut pockets.
$fn = 100;

module oobb_rounded_rectangle_edges(size, radius, radius_top, radius_bottom) {
      rt=radius_top; rb=radius_bottom; depth=size[2]; n=16;
      lower=rb==0 ? [[radius,0]] :
        [for(i=[0:n]) let(a=-90+90*i/n) [radius-rb+rb*cos(a),rb+rb*sin(a)]];
      upper=rt==0 ? [[radius,depth]] :
        [for(i=[0:n]) let(a=90*i/n) [radius-rt+rt*cos(a),depth-rt+rt*sin(a)]];
      hull() for(x=[-size[0]/2+radius,size[0]/2-radius])
        for(y=[-size[1]/2+radius,size[1]/2-radius])
          translate([x,y,0]) rotate_extrude()
            polygon(concat([[0,0]],lower,upper,[[0,depth]]));
    }

difference() {
	union() {
		translate(v = [0, 0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [14, 269, 3]);
					}
					union();
				}
			}
		}
		hull() {
			translate(v = [-2.0, 129.5, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [2.0, 129.5, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [-2.0, -129.5, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [2.0, -129.5, 0]) {
				cylinder(h = 9, r = 5);
			}
		}
	}
	union() {
		translate(v = [0.0, -112.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -97.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -82.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -67.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -52.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -37.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -22.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -7.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 7.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 22.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 37.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 52.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 67.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 82.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 97.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 112.5, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -5.5]) {
							linear_extrude(height = 5.5) {
								polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
							}
						}
						translate(v = [-2.875, -5.0, -5.8]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -6.1]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 0.0]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 0.3]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0, -127.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0, 127.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -112.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -97.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -82.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -67.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -52.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -37.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -22.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, -7.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 7.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 22.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 37.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 52.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 67.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 82.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 97.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0.0, 112.5, -0.01]) {
			cylinder(h = 9.02, r = 3.25);
		}
		translate(v = [0, -127.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0, 127.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -112.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -97.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -82.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -67.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -52.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -37.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -22.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, -7.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 7.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 22.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 37.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 52.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 67.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 82.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 97.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [0.0, 112.5, 8.99]) {
			cylinder(h = 3.02, r = 3.25);
		}
	}
}
