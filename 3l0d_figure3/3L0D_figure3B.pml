set assembly 2
fetch 3l0d
bg_color white
set depth_cue, 0
remove solvent
hide everything, 3l0d
select 3l0dA, 3l0d and chain A
select 3l0dB, 3l0d and chain B
select nad, 3l0d and resn NAD
# https://www.cathdb.info/version/latest/domain/3l0dA01
select 3l0dA01, 3l0d and resi 1-151+317-335
select 3l0dA02, 3l0d and resi 152-316

select nadA, nad and chain A
show sticks, nadA
util.cba(154,"nadA",_self=cmd)

distance hbond, nadA, 3l0dA01, mode=2
hide labels, hbond
color black, hbond
# cmd.label('''byca(binding_res)''', 'oneletter+resi')
select binding_res, resi 11+12+13+36+122 and 3l0dA
show sticks, binding_res
util.cba(22,"binding_res",_self=cmd)

select hide_res, resi 12 and binding_res
set stick_transparency, 0.3, hide_res

set_view (\
    -0.002949391,   -0.916601002,    0.399793416,\
    -0.376302063,   -0.369393140,   -0.849670112,\
     0.926493943,   -0.152950212,   -0.343825132,\
    -0.000071583,   -0.000052048,  -34.758590698,\
    27.715246201,   20.136245728,  -26.050912857,\
    22.837787628,   46.671031952,  -20.000000000 )