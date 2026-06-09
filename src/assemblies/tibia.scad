use <../modules/barrel_joint.scad>
use <../utils/support_grid.scad>

$fs=0.5;

module bolt_hole(width) {
    rotate([90,0,0]){
            translate([0,0,width/2-2])
            cylinder(r=3,h=50);
            translate([0,0,-width/2+2])
            rotate([180,0,0])
            cylinder(r=3,h=50);
        
            translate([0,0,-25])
            cylinder(r=1.5,h=50);
        }
    }

module tib_1_main(length=150, inverse = false) {
    inversion = inverse ? -1 : 1;
    difference(){
        union() {
            rotate([90,0,-90])
            barrel_joint_attachment(24,49);
            
            hull(){
                translate([24,0,0])
                cube([6,49,24],center=true);
                
                translate([length,0,-6])
                sphere(6);
            
            }
        }
        
        translate([25,0,0])
        bolt_hole(48);
        
        translate([length - 40,0,-4])
        bolt_hole(24);
        
        translate([length/2,20 * inversion,0])
        cube([length + 50,40,80], center=true);
        
    }
};

module tib_1(){
    tib_1_main();
    tib_1_main(inverse=true);
}

module tib_1_1_with_supports() {
    rotate([-90,0,0])
    tib_1_main();

    supports(2,45){
        rotate([-90,0,0])
        tib_1_main();
    }
}

module tib_1_2_with_supports() {
    rotate([90,0,0])
    tib_1_main(inverse=true);

    supports(2,45){
        rotate([90,0,0])
        tib_1_main(inverse=true);
    }
}
