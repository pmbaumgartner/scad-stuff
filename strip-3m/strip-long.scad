width = .75;             // inches
length = 3;              // inches
width_mm = width * 25.4; // mm
length_mm = 74;          // mm

tape_width = 1;
tape_width_mm = tape_width * 25.4;

full_width = 1.25;
full_width_mm = full_width * 25.4;

height_mm = 10; // mm, strip = 1, tape = 1

$fn = 100;

r = 1;

strip_height = 0.4;
tape_height = 0.5;
tol = 1;

difference()
{
    linear_extrude(height = height_mm)
    {
        offset(-(r - 1)) offset(r, chamfer = false) square([ full_width_mm, length_mm ]);
    }
    color("red") linear_extrude(tape_height) translate([ (full_width_mm - (tape_width_mm + tol)) / 2, -r, 0 ])
        square([ tape_width_mm + tol, length_mm + 2 * r ]);

    color("green") translate([ (full_width_mm - (width_mm + tol)) / 2, -r, height_mm - strip_height ])
        linear_extrude(strip_height) square([ width_mm + tol, length_mm + 2 * r ]);
}