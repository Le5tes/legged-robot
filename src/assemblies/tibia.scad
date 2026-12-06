use <../modules/barrel_joint.scad>
use <../utils/support_grid.scad>
use <../non-printable-components/bolts.scad>

$fs=0.5;

module bolt_hole(width) {
    rotate([90,0,0]){
            translate([0,0,width/2-2])
            cylinder(r=3,h=50);
            translate([0,0,-width/2+2])
            rotate([180,0,0])
            cylinder(r=3,h=50,$fn=6);
        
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
    
    translate([25,24,0])
    rotate([90,0,0])
    m3_bolt(50,2);
    translate([150 - 40,12,-4])
    rotate([90,0,0])
    m3_bolt(25,1);
}

module tib_1_1_with_supports() {
    rotate([-90,0,0])
    tib_1_main();

    supports(2,45,-0.5){
        rotate([-90,0,0])
        tib_1_main();
    }
    
    supports(2,-45) 
    intersection()
     {
        rotate([-90,0,0])
        tib_1_main();
        translate([-20,-20,20])
        rotate([0,0,45])
        cube([35,35,50], center=true);
    }
}

module tib_1_2_with_supports() {
    rotate([90,0,0])
    tib_1_main(inverse=true);

    supports(2,45,-0.5){
        rotate([90,0,0])
        tib_1_main(inverse=true);
    }
    
    supports(2,-45) 
    intersection()
     {
        rotate([90,0,0])
        tib_1_main(inverse=true);
        translate([-20,-20,20])
        rotate([0,0,45])
        cube([35,35,50], center=true);
    }
}

tib_1();
