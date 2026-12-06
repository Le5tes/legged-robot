$fs=0.5;
//$fa=1;

use <MCAD/regular_shapes.scad>
use <MCAD/boxes.scad>
use <non-printable-components/servo.scad>
use <non-printable-components/circular-bearing.scad>
use <modules/m2-bolt-hole.scad>
use <modules/pi-mount.scad>
use <modules/barrel_joint.scad>
use <modules/servo_connection_rod.scad>
use <assemblies/femur.scad>
use <assemblies/tibia.scad>
use <assemblies/cover/cover.scad>
use <assemblies/eye/eye.scad>
use <assemblies/base/base.scad>

use <simplified/body.scad>

use <modules/half_view.scad>

include <assemblies/base/joint_points.scad>

module rotational_joint() {
    difference(){
            union(){
                translate([0,0,24.5])
                hull() {
                    translate([0,0,13.25])
                    roundedBox(size=[46,20,26.5],radius=1,sidesonly=true);
                    cylinder(r=15,h=26.5);
                }
                cylinder(r=12,h=25);
            }
            translate([0,0,-0.5])
            cylinder(d=19,h=26);
            translate([-5.5,0, 41])
            rotate([180,0,0])
            9g_motor();
            translate([-5.5,0, 45])
            roundedBox(size=[42,13,20],radius=1,sidesonly=true);
        }
}


module hip_attachment(inversion) {
    bearing_6701();
    translate([-7.6,0,27.75])
    rotate([180,0,0])
    24g_motor_with_horn(-45 * inversion);
}


module leg_2_joint(inverse = false) {
    inversion = inverse ? -1 : 1;
    hip_attachment(inversion);
    
    rotate([0,0,45 * inversion]){
        servo_connection_rod();
        translate([0,0,-14])
        fem_1();
        
        translate([150,20,-3])
        rotate([90,0,0])
        bearing_6701();
        translate([150,-20,-3])
        rotate([-90,0,0])
        bearing_6701();
        
        translate([150,0,-3])
        rotate([0,45,0])
        tib_1();
    }
}

base();
//translate([0,0,100]) // to lift cover
//color([0,1,1],0.3) // blue transparent
//half_view()
translate([0,0,12])
cover();

translate(joint_point_LF)
leg_2_joint();

translate(joint_point_RF)
leg_2_joint(inverse=true);

translate(joint_point_LH)
rotate([0,0,180])
leg_2_joint(inverse=true);

translate(joint_point_RH)
rotate([0,0,180])
leg_2_joint();

translate([55,0,86])
eye(yaw=0,pitch=0);