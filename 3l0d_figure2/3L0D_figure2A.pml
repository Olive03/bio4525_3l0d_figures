# GAPDH from Bartonella henselae (NAD)
fetch 3l0d.A, 3l0dA
# TrkA GAPDH from Brucella melitensis (NAD+MG)
fetch 3doc.A, 3docA
# HOLO-GLYCERALDEHYDE-3-PHOSPHATE DEHYDROGENASE FROM BACILLUS STEAROTHERMOPHILUS (NAD+SO4)
fetch 1gd1.O, 1gd1O
# GAPDH from Mycobacterium tuberculosis (NAD+EDO)
fetch 8br4.A, 8br4A
# glyceraldehyde-3-phosphate dehydrogenase from Corynebacterium glutamicum (NAP+GOL+EDO)
fetch 8hrt.A, 8hrtA
# holo Glyceraldehyde-3-phosphate dehydrogenase 1 from methicillin resistant Staphylococcus aureus (NAD)
fetch 3lvf.O, 3lvfO
# glyceraldehyde-3-phosphate dehydrogenase from Plasmodium falciparum (NAD)
fetch 1ywg.O, 1ywgO
# GLYCERALDEHYDE 3-PHOSPHATE DEHYDROGENASE FROM ESCHERICHIA COLI
fetch 1dc3.A, 1dc3A
# Glyceraldehyde-3-phosphate dehydrogenase (GAPDH) with inhibitor heptelidic acid (NAD+F4F+PEG+GOL+ZN+EDO)
fetch 6m61.O, 6m61O
# dihydrodipicolinate reductase from bartonella henselae (NAP+CL+NA+UNX)
# fetch 3ijp.A, 3ijpA


bg_color white
set depth_cue, 0
remove solvent
hide everything, all

show ribbon, all
set ribbon_width, 3

align 3docA, 3l0dA
align 1gd1O, 3l0dA
align 8br4A, 3l0dA
align 8hrtA, 3l0dA
align 3lvfO, 3l0dA
align 1ywgO, 3l0dA
align 1dc3A, 3l0dA
align 6m61O, 3l0dA
# align 3ijpA, 3l0dA

color forest, 3l0dA
color raspberry, 3docA
color marine, 1gd1O
color yellow, 8br4A
color magenta, 8hrtA
color cyan, 3lvfO
color slate, 1ywgO
color lime, 1dc3A
color orange, 6m61O
# color gray, 3ijpA

select ligands, resn NAD++NAP+NA+CL+F4F+PEG+GOL+ZN+EDO+UNX
hide everything, ligands

set_view (\
     0.608129799,   -0.188483417,    0.771136224,\
    -0.470693529,   -0.867838621,    0.159076840,\
     0.639237821,   -0.459706694,   -0.616476178,\
    -0.000032160,   -0.000044398, -122.969306946,\
    25.375337601,   17.123485565,  -15.478664398,\
    53.831626892,  192.114761353,  -20.000000000 )