$fn = 100;

width = 116;
height = 90 + 20 + 20; // Outer vents are 30 tall
z = 8;

inset = 6;     // This is the actual full vent size
inset_h = 3.5; // This is the height of the vent (actual: 3.0)

holder_d = 18.5;
holder_tol = 0.75; // original: 1.0
holder_h = 25 / 2; // total height is 25
holder_thickness = 4;

magnet_diameter = 6;
magnet_height = 2;
magnet_d_tol = 0.8; // half on each side (d) (original 0.75)
magnet_height_tol = 0.25;
mag_cone = 2;

assert(magnet_height + magnet_height_tol + mag_cone < z);

difference()
{
    linear_extrude(z) offset(5) offset(-5) square([ width, height ]);
    // magnets
    translate([ width / 8, height - (15 / 3) ]) magnet();
    translate([ 7 * width / 8, height - (15 / 3) ]) magnet();
    translate([ width / 8, 15 / 3 ]) magnet();
    translate([ 7 * width / 8, 15 / 3 ]) magnet();
    // Inset on bottom. Since we're using a cylinder, the "diameter" becomes the diagonal
    translate([ width / 2, height / 2, inset_h / 2 ]) rotate([ 0, 0, 45 ]) cylinder(
        d1 = sqrt(2) * (width - inset), d2 = sqrt(2) * (width - inset - 5), h = inset_h, center = true, $fn = 4);
}

translate([ 0, 0, z ]) difference()
{
    translate([ width / 2, height / 2 ]) linear_extrude(height = holder_h)
        circle(d = holder_d + holder_tol + holder_thickness);
    translate([ width / 2, height / 2 ]) linear_extrude(height = holder_h) circle(d = holder_d + holder_tol);
}

// magnet 1
module magnet()
{
    linear_extrude(height = magnet_height + magnet_height_tol) circle(d = magnet_diameter + magnet_d_tol);
    // translate([ 0, 0, (mag_cone / 2) + magnet_height + magnet_height_tol ])
    //     // Note: TOLERANCE REMOVED
    //     cylinder(d1 = magnet_diameter, d2 = 0, h = mag_cone, center = true);
}