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
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [194, 194, 3]);
					}
					union();
				}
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
		translate(v = [-82.5, -30.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-82.5, 30.0, 3]) {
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
		translate(v = [-30.0, -82.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 30.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 82.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -82.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -30.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 30.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 82.5, 3]) {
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
		translate(v = [82.5, -30.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [82.5, 30.0, 3]) {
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
		translate(v = [-82.5, -30.0, 3]) {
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
		translate(v = [-82.5, 30.0, 3]) {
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
		translate(v = [-82.5, 82.5, 3]) {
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
		translate(v = [-30.0, -82.5, 3]) {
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
		translate(v = [-30.0, -30.0, 3]) {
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
		translate(v = [-30.0, 30.0, 3]) {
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
		translate(v = [-30.0, 82.5, 3]) {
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
		translate(v = [30.0, -82.5, 3]) {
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
		translate(v = [30.0, -30.0, 3]) {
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
		translate(v = [30.0, 30.0, 3]) {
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
		translate(v = [30.0, 82.5, 3]) {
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
		translate(v = [82.5, -82.5, 3]) {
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
		translate(v = [82.5, -30.0, 3]) {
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
		translate(v = [82.5, 30.0, 3]) {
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
		translate(v = [82.5, 82.5, 3]) {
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
		translate(v = [-90.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-90.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [90.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [90.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 3.25);
		}
		translate(v = [-90.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-90.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-82.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-75.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-67.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-60.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-52.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-45.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-37.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-30.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-22.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-15.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [-7.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [0.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [7.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [15.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [22.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [30.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [37.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [45.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [52.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [60.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [67.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [75.0, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [82.5, 90.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, -7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 0.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 7.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 15.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 22.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 30.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 37.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 45.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 52.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 60.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 67.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 75.0, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
		translate(v = [90.0, 82.5, -0.01]) {
			cylinder(h = 3.02, r = 1.8);
		}
	}
}
