$fs=0.5;

module simple_tibia(length=150) {
    hull(){
        
        rotate([90,0,0])
        cylinder(r=12,h=49, center=true);

        translate([24,0,0])
        cube([6,49,24],center=true);
        
        translate([length,0,-6])
        sphere(6);
    
    }
}

simple_tibia();