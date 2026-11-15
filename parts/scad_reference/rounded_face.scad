module rounded_face(width, height) {
          hull() for(x=[-width/2+5,width/2-5])
            for(y=[-height/2+5,height/2-5])
              translate([x,y,1.5]) rotate_extrude($fn=100)
                translate([3.5,0]) circle(r=1.5,$fn=32);
        }