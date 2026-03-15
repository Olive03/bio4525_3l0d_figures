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
set transparency, 0.5, all
color yellow, 3l0dA01
set surface_color, paleyellow, 3l0dA01
color blue, 3l0dA02
set surface_color, bluewhite, 3l0dA02

select nadA, nad and chain A
show sticks, nadA
util.cba(154,"nadA",_self=cmd)

distance hbond, nadA, 3l0dA01, mode=2
hide labels, hbond
color black, hbond
# cmd.label('''byca(binding_res)''', 'oneletter+resi')
select binding_res, resi 11+12+13+36+122 and 3l0dA
show sticks, binding_res and 3l0dA
util.cba(22,"binding_res",_self=cmd)

set_view (\
     0.608129799,   -0.188483417,    0.771136224,\
    -0.470693529,   -0.867838621,    0.159076840,\
     0.639237821,   -0.459706694,   -0.616476178,\
    -0.000024755,   -0.000055894,  -60.140544891,\
    20.553945541,   18.923107147,  -21.044151306,\
    -8.997765541,  129.285308838,  -20.000000000 )