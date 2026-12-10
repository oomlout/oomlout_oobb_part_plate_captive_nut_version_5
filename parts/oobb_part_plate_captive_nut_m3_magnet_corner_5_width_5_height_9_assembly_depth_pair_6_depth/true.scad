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
		translate(v = [0, 84, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [74, 74, 3]);
					}
					union();
				}
			}
		}
		hull() {
			translate(v = [-32.0, 32.0, 0]) {
				cylinder(h = 6, r = 5);
			}
			translate(v = [32.0, 32.0, 0]) {
				cylinder(h = 6, r = 5);
			}
			translate(v = [-32.0, -32.0, 0]) {
				cylinder(h = 6, r = 5);
			}
			translate(v = [32.0, -32.0, 0]) {
				cylinder(h = 6, r = 5);
			}
		}
	}
	union() {
		translate(v = [-30.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-7.5, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [7.5, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -2.5]) {
							linear_extrude(height = 2.5) {
								polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
							}
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 0]) {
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
		translate(v = [-30.0, 30.0, 0]) {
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
		translate(v = [30.0, -30.0, 0]) {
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
		translate(v = [30.0, 30.0, 0]) {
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
		translate(v = [-30.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-22.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-15.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-7.5, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 15.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 22.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [7.5, 30.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [15.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [22.5, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 0.0, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 7.5, 6]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, -30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 30.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 54.0, 3]) {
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
		translate(v = [-30.0, 114.0, 3]) {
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
		translate(v = [30.0, 54.0, 3]) {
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
		translate(v = [30.0, 114.0, 3]) {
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
		translate(v = [-30.0, 54.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, 114.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 54.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [30.0, 114.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-30.0, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-30.0, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-30.0, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-22.5, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-22.5, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-22.5, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-15.0, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-15.0, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-15.0, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, -30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, -22.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, -15.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, 15.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, 22.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-7.5, 30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, -30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, -22.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, -15.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, 15.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, 22.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [0.0, 30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, -30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, -22.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, -15.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, 15.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, 22.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [7.5, 30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [15.0, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [15.0, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [15.0, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [22.5, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [22.5, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [22.5, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [30.0, -7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [30.0, 0.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [30.0, 7.5, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-30.0, -30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-30.0, 30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [30.0, -30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [30.0, 30.0, -0.01]) {
			cylinder(h = 6.02, r = 1.5);
		}
		translate(v = [-31.0, -20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [-31.0, 20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [-20.0, -31.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [-20.0, -20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [-20.0, 20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [-20.0, 31.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [20.0, -31.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [20.0, -20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [20.0, 20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [20.0, 31.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [31.0, -20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [31.0, 20.0, 1]) {
			cylinder(h = 5.01, r = 5);
		}
		translate(v = [-30.0, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-30.0, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-30.0, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-22.5, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-22.5, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-22.5, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-15.0, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-15.0, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-15.0, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 54.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 61.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 69.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 99.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 106.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [-7.5, 114.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 54.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 61.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 69.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 99.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 106.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [0.0, 114.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 54.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 61.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 69.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 99.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 106.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [7.5, 114.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [15.0, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [15.0, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [15.0, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [22.5, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [22.5, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [22.5, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [30.0, 76.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [30.0, 84.0, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
		translate(v = [30.0, 91.5, -0.01]) {
			cylinder(h = 3.02, r = 1.5);
		}
	}
}
