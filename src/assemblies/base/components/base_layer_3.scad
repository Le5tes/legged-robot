$fs=0.5;

use <MCAD/regular_shapes.scad>
use <MCAD/boxes.scad>
use <../../../modules/pi-mount.scad>
use <../../../modules/jetson-mount.scad>

module base_3_pi() {
    pi_mount(rotation_vector=[0,0,90]) {
        difference() {
            union() {
                roundedBox( size=[134,120,3], radius=30, sidesonly=true);
                translate([55,0,-1])
                cylinder(r=10.5,h=5);
            }
            // holes for wires
            translate([0,-45,0])
            cube([80,8,20],center=true);
            translate([0,45,0])
            cube([80,8,20],center=true);
            // holes for eye bearing
            translate([55,0,-1])
            cylinder(r=9.6,h=6);
            translate([55,0,-3])
            cylinder(r=5.1,h=6);

            // bolt holes
            translate([20,55,-5])
            cylinder(d=3,h=10);
            translate([-20,55,-5])
            cylinder(d=3,h=10);
            translate([20,-55,-5])
            cylinder(d=3,h=10);
            translate([-20,-55,-5])
            cylinder(d=3,h=10);
        }
    }
}

module base_3_jetson() {
    difference() {
        union() {
            roundedBox( size=[134,120,3], radius=30, sidesonly=true);
            translate([55,0,-1])
            cylinder(r=10.5,h=5);
            translate([-1,0,-1.501])
            jetson_mount();
        }

        // holes for wires
        translate([55,30,-3])
        cylinder(d=15,h=6);
        translate([55,-30,-3])
        cylinder(d=15,h=6);
        translate([-55,38,-3])
        cylinder(d=15,h=20);
        translate([-55,-38,-3])
        cylinder(d=15,h=20);
        
        // holes for eye bearing
        translate([55,0,-1])
        cylinder(r=9.6,h=6);
        translate([55,0,-3])
        cylinder(r=5.1,h=6);

        // bolt holes
        translate([20,55,-5])
        cylinder(d=3,h=10);
        translate([-20,55,-5])
        cylinder(d=3,h=10);
        translate([20,-55,-5])
        cylinder(d=3,h=10);
        translate([-20,-55,-5])
        cylinder(d=3,h=10);
    }
}