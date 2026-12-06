use <../modules/barrel_joint.scad>
use <../non-printable-components/servo.scad>
use <../non-printable-components/wires.scad>
use <../utils/support_grid.scad>
use <../non-printable-components/bolts.scad>

$fs=0.5;

module fem_1_main(length=150) {
    difference(){
        union() {
            //lower attachment point
            translate([0,0,1.5])
            difference() {
                hull() {
                    translate([0,0,5.5])
                    cylinder(r=12, h=3);
                    translate([30,0,3])
                    cube([5,40,11], center=true);
                }

                difference() {
                    hull(){
                        cube([10,5,18],center=true);
                        translate([0,0,-8])
                        cylinder(r=3.6, h=18);
                    }
                    translate([0,0,-10])
                    difference() {
                        cylinder(r=10, h=20);
                        cylinder(r=5.2, h=20);
                    }
                }
            }

            translate([length,20,11])
            rotate([90,0,0])
            barrel_joint_split_24g(24,18.2);
            difference() {
                translate([(length-60)/2 + 30,0,11])
                cube([length-60,40,24], center=true);
                translate([55,0,11])
                rotate([0,90,0])
                cylinder(r=5,h=length-55);
                translate([55,0,11])
                sphere(r=5);
                translate([55,0,11])
                cylinder(r=5,h=50);
            }
        }
        hull(){
            translate([0,0,21.5])
            fem_1_attachment();
            translate([0,0,22])
            fem_1_attachment();
        }
        
        translate([35,7,11])
        cylinder(r=1.5,h=10);
        translate([35,-7,11])
        cylinder(r=1.5,h=10);
    }
}

module fem_1_attachment() {
    difference() {
        hull() {
            translate([0,0,-1.5])
            cylinder(r=12, h=3);
            translate([30,0,0])
            cube([5,40,3], center=true);
            translate([40,0,-1.5])
            cylinder(r=6, h=3);
        }
        hull(){
            cube([5,15,16],center=true);
            translate([0,0,-8])
            cylinder(r=5, h=16);
        }      
        
        translate([35,7,-5])
        cylinder(r=1.5,h=10);
        translate([35,-7,-5])
        cylinder(r=1.5,h=10);
        
        //servo horn
        translate([0,0,-0.5])
        hull(){
            cylinder(h=2.1,d=8);
            translate([17.1,0,0])
            cylinder(h=2.1,d=5);
        }
    }
    
}

module wires (length){
    translate([length + 9.1,5.6,11])
    curved_wire(r=1,a=-90);
    
    translate([length + 10.1,5.6,11])
    rotate([-90,180,0])
    straight_wire(6);
    
    translate([length + 7.1,11.6,11])
    curved_wire(r=3,a=90);
    
    translate([length +7.1,14.6,11])
    rotate([-90,180,90])
    straight_wire(30);
    
    translate([length +7.1 - 30,11.6,11])
    rotate([0,0,90])
    curved_wire(r=3,a=90);
    
    translate([length +7.1-33,11.6,11])
    rotate([-90,180,180])
    straight_wire(8.6);
    
    translate([length +7.1 - 36,3,11])
    rotate([0,0,-90])
    curved_wire(r=3,a=90);
    
    translate([length +7.1-36,0,11])
    rotate([-90,180,90])
    wire_twist(90, length-88);
    
    translate([88 +7.1 - 36,0,16])
    rotate([90,180,0])
    curved_wire(r=5,a=90);
    
    translate([88 +2.1 - 36,0,16])
    rotate([0,0,180])
    straight_wire(3);
    
    translate([83 +2.1 - 36,0,19])
    rotate([90,0,0])
    curved_wire(r=5,a=90);

    translate([83 +2.1 - 36,0,24])
    rotate([180,90,0])
    straight_wire(18);

    translate([83 +2.1 - 36 - 18,0,27])
    rotate([90,180,0])
    curved_wire(r=3,a=90);
    
}

module fem_1(length=150) {
    translate([length,20,11])
    rotate([90,0,0])
    barrel_joint_split_24g(24,18.2,true);
    
    
    translate([length - 7.6,-0.6,11])
    rotate([90,0,0])
    24g_motor_with_horn(-45);
    wires(length);
    
    fem_1_main(length);
    
    translate([0,0,21.5])
    rotate([180,0,0])
    fem_1_attachment();
    
    // hip joint attachment bolts
    translate([35,7,12])
    m3_bolt(12, nut=false);
    translate([35,-7,12])
    m3_bolt(12, nut=false);
    
    //knee joint bolts
    translate([length-16,17.5,-3.4])
    m3_bolt(30, 2.6);
    translate([length-16,-17.5,-3.4])
    m3_bolt(30, 2.6);
}

module fem_1_main_with_supports() {
    translate([-80,0,1])
    fem_1_main();
    
    supports(2,90)
    translate([-80,0,1])
    fem_1_main();
}

module fem1_barrel_with_supports(){
    translate([0,0,12])
    rotate([-90,0,0])
    barrel_joint_split_24g(24,18.2,true);
    
    supports(2,90)
    translate([0,0,12])
    rotate([-90,0,0])
    barrel_joint_split_24g(24,18.2,true);
    
    difference(){
        translate([10,30.5,6])
        cube([4,0.2,12], center=true);
        hull()
        translate([0,0,12])
        rotate([-90,0,0])
        barrel_joint_split_24g(24,18.2,true);
    }
}

//fem_1_attachment();
fem_1();