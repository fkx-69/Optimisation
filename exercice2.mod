
# Paramètres
param h_namory;
param h_ibrahim;
param h_aicha;

# Variables de décision
var x >= 0;   # nombre d'escaliers A
var y >= 0;   # nombre d'escaliers B

# Fonction objectif
maximize Chiffre_affaires:
    1500000*x + 1000000*y;

# Contraintes

# Temps de Namory
s.t. Namory:
    x + 2*y <= h_namory;

# Temps d'Ibrahim
s.t. Ibrahim:
    2*x + y <= h_ibrahim;

# Temps d'Aïcha
s.t. Aicha:
    x + 3*y <= h_aicha;

solve;

# Affichage des résultats
printf "Escaliers A produits : %8.2f\n", x;
printf "Escaliers B produits : %8.2f\n", y;
printf "Chiffre d'affaires   : %12.2f FCFA\n", Chiffre_affaires;
