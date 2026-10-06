$fs=0.5;

module simple_femur(length=150) {
    hull(){
        translate([0,0,7])
        cylinder(r=12,h=16);

        translate([length,20,11])
        rotate([90,0,0])
        cylinder(r=12,h=40);

        translate([30,0,11])
        cube([5,40,24], center=true);
    }
}

simple_femur();