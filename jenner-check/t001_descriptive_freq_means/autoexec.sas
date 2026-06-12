options obs=100;

/* Données simulées inspirées du dataset UCI Bank Marketing
   (institution financière, campagne de marketing téléphonique) */
data devoir_train;
  input age balance day duration pdays previous
        job $ marital $ education $ default $ housing $
        loan $ contact $ month $ poutcome $ Y $;
  datalines;
45  1200  15  200   -1  0  management    married   tertiary  no  yes  no  cellular  may  unknown  no
38   500  20  180   -1  0  technician    single    secondary no  no   no  cellular  jun  unknown  yes
52  3200   5  420   90  2  admin         married   secondary no  yes  yes cellular  oct  success  yes
29   100  10   95   -1  0  student       single    tertiary  no  no   no  unknown   may  unknown  no
61  5000  22  310   60  3  retired       married   primary   no  yes  no  cellular  aug  failure  yes
33   800  18  150   -1  0  blue-collar   married   secondary no  yes  yes telephone  may  unknown  no
44  2100   3  280  120  1  services      divorced  tertiary  no  no   no  cellular  apr  other    no
58  1800  28  375   -1  0  management    married   tertiary  no  yes  no  cellular  nov  unknown  no
27   200  12   60   -1  0  unemployed    single    primary   no  no   no  unknown   may  unknown  no
36  4500   7  510   30  4  entrepreneur  married   tertiary  yes no   no  cellular  jul  success  yes
41   900  25  130   -1  0  technician    single    secondary no  no   yes cellular  may  unknown  no
55  6000  14  230  180  5  retired       married   primary   no  yes  no  cellular  sep  success  yes
31   350  19  175   -1  0  blue-collar   single    secondary no  no   no  telephone  jun  unknown  no
48  1500   8  290   -1  0  admin         divorced  secondary no  yes  no  cellular  aug  unknown  no
26   150  16   80   -1  0  student       single    tertiary  no  no   no  unknown   may  unknown  yes
;
run;
