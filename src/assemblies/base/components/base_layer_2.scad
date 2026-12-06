$fs=0.5;

use <MCAD/regular_shapes.scad>
use <MCAD/boxes.scad>
use <../../../modules/m2-bolt-hole.scad>

include <../joint_points.scad>

module battery_box() {
    difference() {
        union() {
            translate([0,-5,15.3])
            cube([42,90, 29], center=true);
            translate([4.5,-56,15.3])
            cube([51,20, 29], center=true);
            translate([-24,-64,15])
            cube([12,12,30], center=true);   
        }
        translate([0,-5,15])
        cube([36,80, 30], center=true);
        translate([0,-15,16])
        cube([36,80, 28], center=true);
        translate([4.5,-60,16])
        cube([45,24, 28], center=true);
        
        translate([-24,-57.5,23.5])
        rotate([90,0,0])
        m2_bolt_hole();
        
        translate([-24,-57.5,8.5])
        rotate([90,0,0])
        m2_bolt_hole();
        
        translate([-24,-57.5,16])
        cube([5,30,10.5], center=true);
    
        translate([30,-57,0])
        rotate([0,0,-90])
        translate([-138,-135, 5]) // To put it at 0,0
        hull(){
            import("../../../non-printable-components/XT60male.stl"); 
        }

        // screw hole
        translate([0,-45,-5])
        cylinder(d=3, h=10);
        translate([0,-45,0])
        cylinder(d=5.8, h=10);
    }

}

module wire_slit_cutout() {
    difference(){
        cylinder(r=20,h=10);
        translate([0,0,-0.5])
        cylinder(r=10,h=11);
        translate([0,15,5.5])
        cube(size=[60,30,11],center=true);
        translate([15,0,5.5])
        cube(size=[30,60,11],center=true);
    }

    translate([0,-15,0])
    cylinder(r=5,h=10);
    translate([-15,0,0])
    cylinder(r=5,h=10);
}

module eye_servo_mount() {
    difference(){
        hull() {
            translate([55,-20,0])
            cylinder(d1=20, d2=14,h=18.5);
            translate([55,20,0])
            cylinder(d1=20, d2=14,h=18.5);

        }

        translate([51.2,-5.5,0])
        cube([20,23,40], center=true);
        translate([51.2,-5.5,17.500])
        cube([20,32,2.2], center=true);
    }
}

module base_2() {
    difference(){
        union() {
            roundedBox( size=[140,140,3], radius=30, sidesonly=true);

            //raised mounts for servos
            translate([0,30,3.5])
            cube([90,20,4], center=true);
            translate([0,-30,3.5])
            cube([90,20,4], center=true);

            // mount for eye-servo
            translate()
            eye_servo_mount();

            // boxes to mount next level on
            translate([0,55,15])
            cube([60,10,30], center=true);

            translate([0,-55,15])
            cube([60,10,30], center=true);
        }
        
        //holes for servos
        translate(joint_point_LF)
        translate([-7.6,0,0])
        cube([31.5,16.6,20],center=true);
        
        translate(joint_point_RF)
        translate([-7.6,0,0])
        cube([31.5,16.6,20],center=true);
        
        translate(joint_point_LH)
        translate([7.6,0,0])
        cube([31.5,16.6,20],center=true);
        
        translate(joint_point_RH)
        translate([7.6,0,0])
        cube([31.5,16.6,20],center=true);
        
        //holes for wires
        translate([40,40,-5])
        rotate([0,0,180])
        wire_slit_cutout();
        translate([40,-40,-5])
        rotate([0,0,90])
        wire_slit_cutout();
        translate([-40,40,-5])
        rotate([0,0,-90])
        wire_slit_cutout();
        translate([-40,-40,-5])
        wire_slit_cutout();

        // bolt holes - to lower layer
        translate([0,45,0])
        cylinder(d=5.8, h=10);
        translate([0,45,-5])
        cylinder(d=3, h=10);
        translate([0,-45,0])
        cylinder(d=5.8, h=10);
        translate([0,-45,-5])
        cylinder(d=3, h=10);
        translate([45,0,0])
        cylinder(d=5.8, h=10);
        translate([45,0,-5])
        cylinder(d=3, h=10);
        translate([-45,0,0])
        cylinder(d=5.8, h=10);
        translate([-45,0,-5])
        cylinder(d=3, h=10);

        // bolt holes to upper layer
        translate([20,55,12])
        cylinder(d=3,h=30);
        translate([-20,55,12])
        cylinder(d=3,h=30);
        translate([20,-55,12])
        cylinder(d=3,h=30);
        translate([-20,-55,12])
        cylinder(d=3,h=30);
    }
    rotate([0,0,-90])
    battery_box();
}

base_2();