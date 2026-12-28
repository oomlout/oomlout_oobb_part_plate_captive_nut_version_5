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
		translate(v = [0, 354, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 5, radius_bottom = 0, radius_top = 1.5, size = [14, 344, 3]);
					}
					union();
				}
			}
		}
		hull() {
			translate(v = [-2.0, 167.0, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [2.0, 167.0, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [-2.0, -167.0, 0]) {
				cylinder(h = 9, r = 5);
			}
			translate(v = [2.0, -167.0, 0]) {
				cylinder(h = 9, r = 5);
			}
		}
	}
	union() {
		translate(v = [0.0, -165.0, 9]) {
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
		translate(v = [0.0, -150.0, 9]) {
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
		translate(v = [0.0, -135.0, 9]) {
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
		translate(v = [0.0, -120.0, 9]) {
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
		translate(v = [0.0, -105.0, 9]) {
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
		translate(v = [0.0, -90.0, 9]) {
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
		translate(v = [0.0, -75.0, 9]) {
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
		translate(v = [0.0, -60.0, 9]) {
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
		translate(v = [0.0, -45.0, 9]) {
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
		translate(v = [0.0, -30.0, 9]) {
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
		translate(v = [0.0, 30.0, 9]) {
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
		translate(v = [0.0, 45.0, 9]) {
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
		translate(v = [0.0, 60.0, 9]) {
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
		translate(v = [0.0, 75.0, 9]) {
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
		translate(v = [0.0, 90.0, 9]) {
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
		translate(v = [0.0, 105.0, 9]) {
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
		translate(v = [0.0, 120.0, 9]) {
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
		translate(v = [0.0, 135.0, 9]) {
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
		translate(v = [0.0, 150.0, 9]) {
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
		translate(v = [0.0, 165.0, 9]) {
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
		translate(v = [0, -157.5, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [0, -97.5, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [0, -37.5, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [0, 37.5, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [0, 97.5, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [0, 157.5, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [0.0, -165.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -150.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -135.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -120.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -105.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -90.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -75.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -60.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -45.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -30.0, 9]) {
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
		translate(v = [0.0, 30.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 45.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 60.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 75.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 90.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 105.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 120.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 135.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 150.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 165.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -157.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -97.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -37.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 37.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 97.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 157.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -165.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -150.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -135.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -120.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -105.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -90.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -75.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -60.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -45.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -30.0, 9]) {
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
		translate(v = [0.0, 30.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 45.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 60.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 75.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 90.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 105.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 120.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 135.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 150.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, 165.0, 9]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -157.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -97.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, -37.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 37.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 97.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 157.5, 0]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 196.5, 3]) {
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
		translate(v = [0, 256.5, 3]) {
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
		translate(v = [0, 316.5, 3]) {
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
		translate(v = [0, 391.5, 3]) {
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
		translate(v = [0, 451.5, 3]) {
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
		translate(v = [0, 511.5, 3]) {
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
		translate(v = [0, 196.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 256.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 316.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 391.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 451.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0, 511.5, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [0.0, -165.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -150.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -135.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -120.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -105.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -90.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -75.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -60.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -45.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, -30.0, -0.01]) {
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
		translate(v = [0.0, 30.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 45.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 60.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 75.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 90.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 105.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 120.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 135.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 150.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0.0, 165.0, -0.01]) {
			cylinder(h = 9.02, r = 3.0);
		}
		translate(v = [0, -157.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [0, -97.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [0, -37.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [0, 37.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [0, 97.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [0, 157.5, -0.01]) {
			cylinder(h = 9.02, r = 1.5);
		}
		translate(v = [0.0, 189.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 204.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 219.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 234.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 249.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 264.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 279.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 294.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 309.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 324.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 339.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 354.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 369.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 384.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 399.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 414.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 429.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 444.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 459.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 474.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 489.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 504.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
		translate(v = [0.0, 519.0, -0.01]) {
			cylinder(h = 3.02, r = 3.0);
		}
	}
}
