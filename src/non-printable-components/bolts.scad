module phillips_screw_thread(){
    hull(){
        translate([0,0,1]){
          cube([0.5,3,1],center=true);
        }
        cylinder(h=1,d=0.5);
      }
      
      hull(){
        translate([0,0,1]){
          cube([3,0.5,1],center=true);
        }
        cylinder(h=1,d=0.5);
      }
}

module bolt(length, diameter, head_diameter, nut_diameter, nut_height, pass_through, nut=true){
  color("#E0E0E0"){
  //shaft
  translate([0,0,-pass_through])
    cylinder(d=diameter,h=length-1, $fs = 0.5);
  //head
    translate([0,0,length-1 - pass_through])
    difference(){
      cylinder(d=head_diameter,h=1, $fs = 0.5);
      phillips_screw_thread();
    }
  //nut
    if(nut) {
      cylinder(d=nut_diameter,h=nut_height, $fn = 6);
    }
  }
}

module m3_bolt(length, pass_through=0, nut=true) {
  bolt(length, 3,5.5,6,2.4,pass_through,nut);
}

m3_bolt(20);
