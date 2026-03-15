load g3p_lig.pdb
fetch 3L0D
create cys, resi 153 
show sticks, cys
set cartoon_fancy_helices, 1
set cartoon_fancy_sheets, 1
color cyan
util.cbag cys
hide nonbonded
bg_color white
util.cbay g3p_lig
util.cbam resi 336
dist bond, g3p_lig//A/UNL`1/C, resi 153 and elem S, 7.0
set_view (\
     0.419849962,   -0.884117305,   -0.205099314,\
    -0.033755925,   -0.241035908,    0.969929695,\
    -0.906968057,   -0.400299937,   -0.131043926,\
     0.000156011,   -0.000033984,  -34.487064362,\
    32.175762177,   15.358914375,  -15.789392471,\
    20.974946976,   48.003524780,  -20.000000000 )