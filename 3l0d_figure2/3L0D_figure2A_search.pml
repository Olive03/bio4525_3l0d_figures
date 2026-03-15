fetch 3l0d.A, 3l0dA
fetch 3doc.A, 3docA
fetch 1dc3.A, 1dc3A
fetch 1znq.O, 1znqO
fetch 3sth.A, 3sthA
fetch 4iq8.A, 4iq8A

bg_color white
set depth_cue, 0
remove solvent
hide everything, all

show ribbon, all
set ribbon_width, 5

color forest, 3l0dA
color raspberry, 3docA
color orange, 1dc3A
color limon, 1znqO
color skyblue, 3sthA
color violet, 4iq8A

align 3docA, 3l0dA
align 1dc3A, 3l0dA
align 1znqO, 3l0dA
align 3sthA, 3l0dA
align 4iq8A, 3l0dA

select ligands, resn NAD+EDO+NA+UNX
hide everything, ligands

select nadA, resn nad and 3l0d and chain A
show sticks, nadA
show spheres, nadA
set sphere_scale, 0.25, nadA
color magenta, nadA

set_view (\
     0.608129799,   -0.188483417,    0.771136224,\
    -0.470693529,   -0.867838621,    0.159076840,\
     0.639237821,   -0.459706694,   -0.616476178,\
    -0.000032160,   -0.000044398, -122.969306946,\
    25.375337601,   17.123485565,  -15.478664398,\
    53.831626892,  192.114761353,  -20.000000000 )