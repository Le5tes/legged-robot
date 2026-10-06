$fs=0.5;
use <../utils/rounded_square_corners.scad>

module simple_body() {
    translate([0,0,12.5])
    hull() {
        rounded_square_corners(140,140,30,3);
        translate([0,0,34.5])
        rounded_square_corners(140,126,30); 
        
        translate([10,0,95])
        rounded_square_corners(80,90,25); 
    }

    hull() {
        rounded_square_corners(100,100,20,13);
    }
}

simple_body();