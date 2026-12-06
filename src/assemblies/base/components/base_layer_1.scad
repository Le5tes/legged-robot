$fs=0.5;

use <MCAD/regular_shapes.scad>
use <MCAD/boxes.scad>

include <../joint_points.scad>

module base_1(){

    // Lower level
    difference(){
        translate([0,0,-1])  
        roundedBox( size=[100,100,5], radius=20, sidesonly=true);
        
        //  upper holes to create ledge for bearing to sit on
        translate(joint_point_LF)
        translate([0,0,1])
        cylinder(h=6, d=20);
        translate(joint_point_RF)
        translate([0,0,1])
        cylinder(h=6, d=20);
        translate(joint_point_LH)
        translate([0,0,1])
        cylinder(h=6, d=20);
        translate(joint_point_RH)
        translate([0,0,1])
        cylinder(h=6, d=20);
        
        // lower holes (all the way through)
        translate(joint_point_LF)
        translate([0,0,-3])
        cylinder(h=6, d=16);
        translate(joint_point_RF)
        translate([0,0,-3])
        cylinder(h=6, d=16);
        translate(joint_point_LH)
        translate([0,0,-3])
        cylinder(h=6, d=16);
        translate(joint_point_RH)
        translate([0,0,-3])
        cylinder(h=6, d=16);

        // Screw holes
        translate([0,45,-5])
        cylinder(d=3, h=10);
        translate([0,-45,-5])
        cylinder(d=3, h=10);
        translate([45,0,-5])
        cylinder(d=3, h=10);
        translate([-45,0,-5])
        cylinder(d=3, h=10);
    }
    
    // Upper level
    difference(){
        translate([0,0,5.25])
        roundedBox( size=[100,100,7.5], radius=20, sidesonly=true);
        
        // Quarter circle cutouts
        translate([50,50,-1])
        cylinder(h=20, d=80);
        translate([50,-50,-1])
        cylinder(h=20, d=80);
        translate([-50,50,-1])
        cylinder(h=20, d=80);
        translate([-50,-50,-1])
        cylinder(h=20, d=80);
        

        // Depressions for servos to sit in
        translate(joint_point_LF)
        translate([-7.6,0,13])
        cube([42,16.6,10],center=true);
        
        translate(joint_point_RF)
        translate([-7.6,0,13])
        cube([42,16.6,10],center=true);
        
        translate(joint_point_LH)
        translate([7.6,0,13])
        cube([42,16.6,10],center=true);
        
        translate(joint_point_RH)
        translate([7.6,0,13])
        cube([42,16.6,10],center=true);

        // Screw holes
        translate([0,45,0])
        cylinder(d=3, h=10);
        translate([0,-45,0])
        cylinder(d=3, h=10);
        translate([45,0,0])
        cylinder(d=3, h=10);
        translate([-45,0,0])
        cylinder(d=3, h=10);
    }
}

base_1();