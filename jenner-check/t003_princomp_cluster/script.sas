/*Analyses multidimensionnelles - Question 2
  Analyse en composantes principales + clustering (adapté de Analyses Multi.sas)
  Données: devoir_q2 (DATALINES, simulées depuis multi.Devoir2_q2 - office de tourisme) */

proc means data=devoir_q2;
  var ressext culture nightlife actext;
run;

/*observer les résultats préliminaires
  analyse composantes principales*/
proc princomp data=devoir_q2 out=compprincipale cov;
  var ressext culture nightlife actext;
run;

/*Méthode hierarchique*/
proc cluster data=devoir_q2 method=ward outtree=D2_Q2_tree nonorm rsquare ccc;
  var ressext culture nightlife actext;
  copy id cluster_vrai ressext culture nightlife actext;
run;

proc tree data=D2_Q2_tree out=D2_Q2_cluster nclusters=3;
  id id;
  copy id cluster_vrai ressext culture nightlife actext;
run;

proc sort data=D2_Q2_cluster out=D2_Q2_cluster;
  by cluster;
run;

/*Méthode non-hierarchique*/
proc fastclus data=devoir_q2 maxclusters=3 out=D2_Q2_nonhierarchique maxiter=30;
  var ressext culture nightlife actext;
run;

proc sort data=D2_Q2_nonhierarchique out=D2_Q2_nonhierarchique;
  by cluster;
run;

/*Statistiques descriptives sur les variables ayant servies à former les groupes*/
proc means data=D2_Q2_nonhierarchique;
  class cluster;
  var ressext culture nightlife actext;
run;
