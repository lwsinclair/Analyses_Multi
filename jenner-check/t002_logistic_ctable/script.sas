/*Analyses multidimensionnelles - Question 1
  Modèle logistique avec ctable (adapté de Analyses Multi.sas - modèle 5)
  Données: devoir_valid (DATALINES, simulées depuis multi.Devoir2_Q1_Valid) */

/*modèle 5 limitée + allsubset Bic*/
proc logistic data=devoir_valid;
  model Y(ref='0') = duration poutcome4 month3 month10 contact3 contact2 month6 month9
    month4 loan1 housing1 marital1 poutcome2 / ctable;
run;
