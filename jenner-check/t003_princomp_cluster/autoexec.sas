options obs=100;

/* Données simulées pour l'analyse de clustering touristique (Question 2)
   Variables: ressext (ressources extérieures), culture, nightlife, actext (activités extérieures)
   Simulées depuis multi.Devoir2_q2 (office de tourisme) */
data devoir_q2;
  input id ressext culture nightlife actext;
  cluster_vrai = 0;
  datalines;
1   7.2  8.5  3.1  6.8
2   2.1  3.2  8.9  2.5
3   5.8  6.0  5.5  7.1
4   8.1  9.0  2.3  8.5
5   1.9  2.8  9.2  1.8
6   6.5  7.3  4.0  6.0
7   3.2  3.8  8.0  3.1
8   7.8  8.2  2.9  7.9
9   4.5  5.1  6.3  4.8
10  2.5  2.5  9.5  2.2
11  8.9  9.1  1.8  9.0
12  5.0  5.8  5.0  5.5
13  1.5  2.0  9.8  1.2
14  7.0  7.8  3.5  7.5
15  3.8  4.2  7.5  3.9
16  6.2  6.9  4.8  6.4
17  8.5  8.8  2.0  8.8
18  2.8  3.5  8.5  2.6
19  5.5  6.3  5.2  5.8
20  7.5  8.0  3.0  7.2
;
run;
