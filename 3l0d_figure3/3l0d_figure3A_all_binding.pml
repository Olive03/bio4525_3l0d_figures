set assembly 2
fetch 3l0d
bg_color white
set depth_cue, 0
# remove solvent
hide everything, 3l0d
select 3l0dA, 3l0d and chain A
select 3l0dB, 3l0d and chain B
select nad, 3l0d and resn NAD
# https://www.cathdb.info/version/latest/domain/3l0dA01
select 3l0dA01, 3l0d and resi 1-151+317-335
select 3l0dA02, 3l0d and resi 152-316

show surface, 3l0dA
color smudge, 3l0dA01
set transparency, 0.3, 3l0dA01
color grey, 3l0dA02
set transparency, 0.7, 3l0dA02

select nadA, nad and chain A
show sticks, nadA
util.cba(154,"nadA",_self=cmd)

select binding_res, resi 9-13+35-36+79+98-103+122-123+153+316-317+320 and 3l0dA
distance hbond, nadA, binding_res or solvent, mode=2
distance hbond_sol, solvent, binding_res, mode=2
# hide labels, hbond
cmd.color_deep("yellow", 'hbond', 0)
show sticks, binding_res and 3l0dA
util.cba(22,"binding_res",_self=cmd)
cmd.label('''byca(binding_res)''', 'oneletter+resi')

set_view (\
     0.608129799,   -0.188483417,    0.771136224,\
    -0.470693529,   -0.867838621,    0.159076840,\
     0.639237821,   -0.459706694,   -0.616476178,\
    -0.000032160,   -0.000044398, -122.969306946,\
    25.375337601,   17.123485565,  -15.478664398,\
    53.831626892,  192.114761353,  -20.000000000 )