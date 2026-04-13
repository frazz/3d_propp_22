fragments=240;

module name_vertical(name)
{
    union() {
        rotate([0, 180, 0]) {
            translate([0, 11.75, 0]) {
                linear_extrude(10, center=true)
                    text(name, direction="ttb", valign="center", size=5.25, spacing=0.87, font="Liberation Sans:style=Bold");
            }
        }
    }
}

module name_horisontal(name)
{
    union() {
        rotate([0, 180, 0]) {
            translate([0, 14, 0]) {
                linear_extrude(10, center=true)
                    text(name, direction="ltr", halign="center", size=5.25, spacing=1, font="Liberation Sans:style=Bold");
            }
        }
    }
}


difference() {
    union() {
        translate([0, 0, 2.2]) {
            cylinder(9.5, 5.5/2, 5.5/2, $fn=fragments);
        }
        difference() {
            polyhedron(
                points = [ [-5, -2.75, 0],
                           [5, -2.75, 0],
                           [6.9, 21.75, 0],
                           [-6.9, 21.75, 0],
                           [-5, -2.75, 2.2],
                           [5, -2.75, 2.2],
                           [6.9, 21.75, 2.2],
                           [-6.9, 21.75, 2.2],
                         ],
                faces = [ [0, 1, 2, 3],
                          [7, 6, 5 ,4],
                          [4, 5, 1, 0],
                          [5, 6, 2, 1],
                          [6, 7, 3, 2],
                          [7, 4, 0, 3],
                        ]
            );
            union() {
                translate([0, -28.3, 0]) {
                    difference(){
                        translate([-50, 0, -0.1]) {
                            cube(size=[100, 60, 10]);
                        };
                        translate([0, 0, -0.2]) {
                            cylinder(11, 50, 50, $fn=fragments);
                        };
                    };
                };
            };
            union() {
                // Corner, far end 1
                translate([5.70, 20.6, -0.1]) {
                    difference(){
                        translate([0, 0, 1.5]) {
                            cube(size=[4, 4, 3], center=true);
                        };
                        translate([-2, -2, -0.2]) {
                            cylinder(11, 3, 3, $fn=fragments);
                        };
                    };
                };
                // Corner, far end 2
                translate([-5.70, 20.6, -0.1]) {
                    difference(){
                        translate([0, 0, 1.5]) {
                            cube(size=[4, 4, 3], center=true);
                        };
                        translate([2, -2, -0.2]) {
                            cylinder(11, 3, 3, $fn=fragments);
                        };
                    };
                };
                // Corner, near end 1
                translate([4.25, -1.8, -0.1]) {
                    difference(){
                        translate([0, 0, 1.5]) {
                            cube(size=[4, 4, 3], center=true);
                        };
                        translate([-2, 2, -0.2]) {
                            cylinder(11, 3, 3, $fn=fragments);
                        };
                    };
                };
            };
            // extractor cut
            translate([-7, -4.5, 2.3]) {
                union() {
                    difference(){
                        translate([0, 0.5, -3]) {
                            cube(size=[6, 6, 3]);
                        };
                        translate([-0.49, 0.01, 0]) {
                            difference() {
                                translate([5, 5, -3.5]) {
                                    cube(size=[1.5, 1.5, 4]);
                                };
                                translate([5, 5, -3.6]) {
                                    cylinder(11, 1.5, 1.5, $fn=fragments);
                                };
                            };
                        };
                    };
                    translate([1.01, 5.99, 0]) {
                        difference() {
                            translate([0, 0, -3.5]) {
                                cube(size=[2, 2, 4]);
                            };
                            translate([2, 2, -3.6]) {
                                cylinder(11, 1.5, 1.5, $fn=fragments);
                            };
                        };
                    };
                    translate([5.49, 1.24, 0]) {
                        difference() {
                            translate([0, 0, -3.5]) {
                                cube(size=[2, 2, 4]);
                            };
                            translate([2, 2, -3.6]) {
                                cylinder(11, 1.5, 1.5, $fn=fragments);
                            };
                        };
                    };
                };
            };
        };
    };
    // Name
//    name_vertical("ABC");
//    name_horisontal("AB");
};
