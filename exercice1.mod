
# Paramètres
param a;
param b;
param c;

# Variables de décision
var x >= 0;   # nombre de chaises
var y >= 0;   # nombre de bancs
var z >= 0;   # nombre de tables

# Fonction objectif
maximize Benefice:
    3000*x + 3000*y + 5000*z;

# Contraintes

# Mise en forme 
s.t. Mise_en_forme:
    1.2*x + 1.7*y + 1.2*z <= a;

# Soudure
s.t. Soudure:
    0.8*x + 2.3*z <= b;

# Stock de tubes 
s.t. Stock_tubes:
    2*x + 3*y + 4.5*z <= c;

solve;

# Affichage des résultats
printf "Nombre de chaises : %8.2f\n", x;
printf "Nombre de bancs   : %8.2f\n", y;
printf "Nombre de tables  : %8.2f\n", z;
printf "Benefice total    : %12.2f F\n", Benefice;
