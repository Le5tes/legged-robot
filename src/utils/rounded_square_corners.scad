// Simply creates four cylinders to be the corners of a rounded box (use hull)
$fs=0.5;

module rounded_square_corners(x,y,r,h=0.2){
    x_offset = x/2-r;
    y_offset = y/2-r;
    translate([x_offset,y_offset,0])
    cylinder(r=r,h=h);
    translate([-x_offset,y_offset,0])
    cylinder(r=r,h=h);
    translate([x_offset,-y_offset,0])
    cylinder(r=r,h=h);
    translate([-x_offset,-y_offset,0])
    cylinder(r=r,h=h);
}