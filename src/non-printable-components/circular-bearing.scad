$fs = 0.5;
module circular_bearing(diameter, internal_diameter, length) {
    color("grey")
    difference() {
        cylinder( h=length,d=diameter);
        translate([0,0,-0.5])
        cylinder(h=length + 1, d= internal_diameter); 
    }
}

module bearing_6701(){
    circular_bearing(18,12,4);
}

module bearing_6800(){
    circular_bearing(19,10,5);
}

bearing_6701();