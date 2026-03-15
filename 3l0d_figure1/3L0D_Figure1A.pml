fetch 3l0d, type=pdb2, multiplex=1
bg_color white
set depth_cue, 0
remove solvent

set cartoon_fancy_helices, 1
set cartoon_fancy_sheets, 1

color yellow, chain A and 3l0d_0001
color orange, chain B and 3l0d_0002
color cyan, chain A and 3l0d_0002
color green, chain B and 3l0d_0001

color magenta, resi 336

set_view (\
    -0.000000088,    0.000000039,   -1.000000000,\
    -0.197711200,   -0.980260313,   -0.000000021,\
    -0.980260313,    0.197711200,    0.000000094,\
     0.000000488,   -0.000000194, -256.997467041,\
    40.066703796,    1.278443694,  -27.387872696,\
  -2319.959716797, 2833.953613281,  -20.000000000 )