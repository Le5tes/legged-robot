module full_grid(step=4, rotation=0, offset=0) {
    rotate([0, 0, rotation])
    translate([offset, 0, 0])
    for( i = [-100:step:100]) {
        translate([i,0,50])
        cube([0.2, 200, 250], center=true);
    }
}

module vertical_grid(step=4, rotation=0, offset=0) {
    //children();
    intersection() {
        children();
        full_grid(step, rotation, offset);
    }
}

//vertical_grid() {
//    sphere(r=15);
//}

module test_shape() {
    
    translate([0,0,30])
    cube([10,10,10], center=true);
    
    translate([-8,0,22])
    cube([10,15,10], center=true);
    
    translate([8,0,22])
    cube([10,15,10], center=true);
    
    translate([-16,0,14])
    cube([10,10,10], center=true);
    
    translate([16,0,14])
    cube([10,10,10], center=true);
    
    translate([-24,0,22])
    cube([10,10,10], center=true);
    
    translate([24,0,22])
    cube([10,10,10], center=true);
}

module supports (step=4, rotation=0, offset=0) {
    vertical_grid(step, rotation, offset){
        difference(){
            minkowski(){
                children();
                translate([0,0,-300])
                cylinder(h=300,r=0.01);
            }
            translate([0,0,-250])
            cube([500,500,500], center=true);
            minkowski(){
                children();
                cube([0.1,0.1,0.1], center=true);
            }
        }
    }
}

test_shape();
supports(step=2, rotation=45, offset=0){
    test_shape();
}
    