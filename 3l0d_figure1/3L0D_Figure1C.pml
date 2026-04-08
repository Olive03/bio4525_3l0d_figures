set assembly 2
fetch 3l0d
bg_color white
set depth_cue, 0
remove solvent
hide everything, 3l0d
create 3l0dA, 3l0d and chain A
delete 3l0d

# https://www.cathdb.info/version/latest/domain/3l0dA01
select 3l0dA01, 3l0dA and resi 1-151+317-335
select 3l0dA02, 3l0dA and resi 152-316
select nadA, 3l0dA and resn nad

set cartoon_fancy_helices, 1
set cartoon_fancy_sheets, 1

show surface, all
show cartoon, all
set transparency, 0.3, all
color splitpea, 3l0dA01
set surface_color, palegreen, 3l0dA01
color marine, 3l0dA02
set surface_color, palecyan, 3l0dA02

show sticks, nadA
util.cba(154,"nadA",_self=cmd)

set_view (\
     0.608129799,   -0.188483417,    0.771136224,\
    -0.470693529,   -0.867838621,    0.159076840,\
     0.639237821,   -0.459706694,   -0.616476178,\
    -0.000029463,   -0.000044137, -142.766662598,\
    24.692245483,   16.782947540,  -16.420902252,\
    73.628967285,  211.912139893,  -20.000000000 )