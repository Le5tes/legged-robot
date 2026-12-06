
module straight_wire(l) {
  translate([0,1.2,0])
  cylinder(r=0.6,h=l,$fn=20);
  color("red")
  cylinder(r=0.6,h=l,$fn=20);
  color("#604030")
  translate([0,-1.2,0])
  cylinder(r=0.6,h=l,$fn=20);
}

module curved_wire(r, a = 90) {
  rotate_extrude(angle=a,start=0,convexity=2)
  translate([r,0,0])
  translate([0,1.2,0])
  circle(r=0.6,$fn=20);
  color("red")
  rotate_extrude(angle=a,start=0,convexity=2)
  translate([r,0,0])
  circle(r=0.6,$fn=20);
  color("#604030")
  rotate_extrude(angle=a,start=0,convexity=2)
  translate([r,0,0])
  translate([0,-1.2,0])
  circle(r=0.6,$fn=20);
  
}

module wire_twist(a,l) {
  linear_extrude(height=l,twist=a,start=0,convexity=2)
  translate([0,1.2,0])
  circle(r=0.6,$fn=20);
  color("red")
  linear_extrude(height=l,twist=a,start=0,convexity=2)
  circle(r=0.6,$fn=20);
  color("#604030")
  linear_extrude(height=l,twist=a,start=0,convexity=2)
  translate([0,-1.2,0])
  circle(r=0.6,$fn=20);
}

wire_twist(90,10);