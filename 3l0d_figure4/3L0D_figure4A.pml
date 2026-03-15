load koningic_acid.pdb
fetch 3L0D
create cys, resi 153 
show sticks, cys
set cartoon_fancy_helices, 1
set cartoon_fancy_sheets, 1
dist bonding, koningic_acid and resi 1 and elem C, cys//A/CYS`153/SG, 4.0
color black, bonding 
bg_color white
hide nonbonded
color cyan
util.cbap resi 336
util.cbag cys
util.cbay koningic_acid
set cartoon_transparency, 0.5
set_view (\
    -0.495603979,   -0.824532688,   -0.272978991,\
    -0.350131392,    0.477288246,   -0.805977285,\
     0.794847310,   -0.303866923,   -0.525243878,\
     0.000092411,    0.000071798,  -38.238876343,\
    30.978912354,   14.190898895,  -16.727626801,\
    22.833013535,   53.654895782,  -20.000000000 )