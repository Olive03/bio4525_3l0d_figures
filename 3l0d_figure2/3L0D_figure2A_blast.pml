# GAPDH from Bartonella henselae (NAD)
fetch 3l0d.A, 3l0dA
# TrkA GAPDH from Brucella melitensis (NAD+MG)
fetch 3doc.A, 3docA
# GAPDH from Bordetella pertussis (NAD)
fetch 9pg6.A, 9pg6A
# GAPDH, type I from Burkholderia pseudomallei (NAD)
fetch 3gnq.A, 3gnqA
# GAPDH FROM ESCHERICHIA COLI (NAD)
fetch 1dc6.A, 1dc6A

# Ribose-5-phosphate isomerase A from B. henselae, Rossmann fold (5RP+K+CL)
fetch 3hhe.A, 3hheA
# 3-ketoacyl-(acyl-carrier-protein) reductase from Bartonella henselae
fetch 3grp.A, 3grpA


bg_color white
set depth_cue, 0
remove solvent
hide everything, all

show ribbon, all
set ribbon_width, 5

align 3docA, 3l0dA
align 9pg6A, 3l0dA
align 3gnqA, 3l0dA
align 1dc6A, 3l0dA
align 3hheA, 3l0dA
align 3grpA, 3l0dA

color green, 3l0dA
color red, 3docA
color orange, 9pg6A
color yellow, 3gnqA
color blue, 1dc6A
color cyan, 3hheA
color purple, 3grpA

select ligands, resn NAD+MG+CL+5RP+K
hide everything, ligands

set_view (\
     0.608129799,   -0.188483417,    0.771136224,\
    -0.470693529,   -0.867838621,    0.159076840,\
     0.639237821,   -0.459706694,   -0.616476178,\
    -0.000032160,   -0.000044398, -122.969306946,\
    25.375337601,   17.123485565,  -15.478664398,\
    53.831626892,  192.114761353,  -20.000000000 )