length=90;
width=103;

// simple slide-fit mount for the nvidia jetson orin nano developer kit!
module jetson_mount(){
  difference(){
    translate([0,0,4])
    cube([length + 5, width + 5, 8], center=true);
    translate([0,0,7])
    cube([length, width, 8], center=true);
    translate([0,0,7])
    cube([length + 10,80,8], center=true);
    translate([0,0,7])
    cube([80,width+10,8], center=true);
  }
}