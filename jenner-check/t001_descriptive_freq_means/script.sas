/*Analyses multidimensionnelles - Question 1
  Analyses descriptives (adapté de Analyses Multi.sas)
  Données: devoir_train (DATALINES, simulées depuis le libname multi.Devoir2_Q1_Train) */

/*distribution Y*/
Proc freq data=devoir_train;
  Tables Y;
Run;

/*Analyses var catégorielles*/
Proc freq data=devoir_train;
  Tables (job marital education default housing loan contact month poutcome) * Y;
Run;

/*Analyses var continues*/
Proc means data=devoir_train;
  Class Y;
  Var age balance day duration pdays previous;
Run;
