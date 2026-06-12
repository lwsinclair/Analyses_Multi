options obs=100;

/* Données simulées pour la validation du modèle logistique
   (Question 1, jeu de validation - Devoir2_Q1_Valid)
   Variables: indicatrices créées dans Analyses Multi.sas */
data devoir_valid;
  input Y duration poutcome4 month3 c_duration month10 contact3
        contact2 month6 month9 month4 loan1 housing1 marital1 poutcome2 month7;
  c_duration = duration**2;
  datalines;
0  200  0  0  40000  0  0  0  0  0  0  0  1  1  0  0
1  420  1  1 176400  0  1  0  0  0  0  0  1  0  0  0
0   95  0  0   9025  0  0  0  0  0  0  0  0  0  0  0
1  310  1  0  96100  0  1  0  0  0  0  0  1  0  0  0
0  180  0  0  32400  0  0  1  0  0  0  0  0  1  0  0
1  510  1  0 260100  0  1  0  0  0  0  0  0  0  1  0
0  130  0  0  16900  0  0  0  0  0  0  1  0  0  0  0
1  230  1  0  52900  1  1  0  0  0  0  0  1  0  1  0
0  175  0  0  30625  0  0  0  1  0  0  0  0  0  0  0
1  290  0  0  84100  0  1  0  0  1  0  0  0  1  0  0
0   80  0  0   6400  0  0  0  0  0  0  0  0  1  0  0
1  375  1  1 140625  0  0  0  0  0  0  0  0  0  0  0
0  150  0  0  22500  0  0  1  0  0  1  0  1  0  0  0
1  280  0  0  78400  0  1  0  0  0  1  0  0  1  0  0
0   60  0  0   3600  0  0  0  0  0  0  0  0  0  0  1
;
run;
