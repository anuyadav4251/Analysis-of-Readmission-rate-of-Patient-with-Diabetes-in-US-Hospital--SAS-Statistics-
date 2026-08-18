/* Adapted from FinalCode.sas (lines 1-197) -- original author's data
   cleaning pipeline for the diabetes readmission dataset (UCI "Diabetes
   130-US hospitals for years 1999-2008", Strack et al. 2014 -- de-identified,
   publicly redistributed). The author's PROC IMPORT read the CSV from a
   local path ("/home/u43000082/SAS Final Project/MyProject.csv"); that step
   is replaced here with an inline DATA step reading the same 50-column
   layout via INFILE DATALINES DSD, loaded with a 150-row sample of the
   repo's own "Diabetics Patient Readmission Data.csv". Every PROC/DATA step
   after the load is the author's own code, unmodified. */

data MyProject;
  infile datalines dsd dlm=',' missover;
  length encounterid patientnbr 8
         race $19 gender $14 age $10 weight $8
         admissiontypeid dischargedispositionid admissionsourceid timeinhospital 8
         payercode $9 medicalspecialty $100
         numlabprocedures numprocedures nummedications numberoutpatient numberemergency numberinpatient 8
         diag1 $20 diag2 $10 diag3 $10 numberofdiagnoses 8
         maxgluserum $8 A1Cresult $8
         metformin $9 repaglinide $9 nateglinide $9 chlorpropamide $9 glimepiride $9 acetohexamide $100
         glipizide $9 glyburide $9 tolbutamide $9 pioglitazone $9 rosiglitazone $9 acarbose $9 miglitol $9
         troglitazone $100 tolazamide $9 examide $9 citoglipton $9 insulin $14
         glyburidemetformin $9 glipizidemetformin $9 glimepiridepioglitazone $9
         metforminrosiglitazone $9 metforminpioglitazone $9
         change $10 diabetesMed $14 readmitted $20;
  input encounterid patientnbr race $ gender $ age $ weight $ admissiontypeid dischargedispositionid
        admissionsourceid timeinhospital payercode $ medicalspecialty $ numlabprocedures numprocedures
        nummedications numberoutpatient numberemergency numberinpatient diag1 $ diag2 $ diag3 $
        numberofdiagnoses maxgluserum $ A1Cresult $ metformin $ repaglinide $ nateglinide $
        chlorpropamide $ glimepiride $ acetohexamide $ glipizide $ glyburide $ tolbutamide $
        pioglitazone $ rosiglitazone $ acarbose $ miglitol $ troglitazone $ tolazamide $ examide $
        citoglipton $ insulin $ glyburidemetformin $ glipizidemetformin $ glimepiridepioglitazone $
        metforminrosiglitazone $ metforminpioglitazone $ change $ diabetesMed $ readmitted $;
  datalines;
2478690,99378891,Caucasian,Male,[80-90),?,1,1,7,1,?,Cardiology,37,0,13,0,0,0,diabeticsmellitus,786,401,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
2862930,108387207,Caucasian,Male,[50-60),?,6,1,1,6,?,InternalMedicine,64,1,11,0,0,0,diabeticsmellitus,707,403,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
3936522,78770403,Caucasian,Male,[60-70),?,1,1,7,2,?,Family/GeneralPractice,55,0,12,0,0,0,diabeticsmellitus,427,E932,8,None,None,Steady,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,YES
3986274,352377,Caucasian,Female,[50-60),?,6,25,1,4,?,InternalMedicine,55,0,18,0,0,0,diabeticsmellitus,707,357,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
4575066,1601532,AfricanAmerican,Male,[10-20),?,6,25,7,2,?,Pediatrics-CriticalCare,65,0,5,0,0,0,diabeticsmellitus,276,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
6392556,64603215,?,Male,[40-50),?,2,6,2,11,?,?,27,6,23,0,0,0,diabeticsmellitus,785,585,9,None,None,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,YES
7216542,3538080,AfricanAmerican,Male,[40-50),?,6,25,7,2,?,Nephrology,59,1,15,0,0,1,diabeticsmellitus,584,403,8,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
7296540,56993832,Hispanic,Female,[50-60),?,6,1,7,2,?,?,66,0,3,0,0,0,diabeticsmellitus,401,272,3,Norm,>7,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Yes,YES
7432662,48573,AfricanAmerican,Female,[80-90),?,1,1,7,2,?,InternalMedicine,34,0,7,0,0,2,diabeticsmellitus,440,682,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
10213620,48203766,Caucasian,Female,[20-30),?,1,1,7,11,?,?,83,2,32,0,1,0,diabeticsmellitus,276,518,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
10323282,362610,Caucasian,Female,[70-80),?,1,1,7,1,?,InternalMedicine,49,0,4,0,0,2,diabeticsmellitus,428,V42,8,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
11673618,1463301,Other,Female,[10-20),?,1,1,7,3,?,InternalMedicine,63,0,11,0,0,0,diabeticsmellitus,276,787,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
12111816,1792377,AfricanAmerican,Female,[70-80),?,1,3,7,2,?,InternalMedicine,67,0,3,0,0,0,diabeticsmellitus,295,401,7,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
12831804,81116478,Caucasian,Male,[50-60),?,6,1,17,3,?,Family/GeneralPractice,72,0,12,0,0,0,diabeticsmellitus,276,491,8,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
14058954,2749761,Caucasian,Female,[60-70),?,1,1,7,5,?,Family/GeneralPractice,41,2,15,0,0,0,diabeticsmellitus,805,337,8,None,>7,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Yes,YES
15765702,83120553,AfricanAmerican,Female,[20-30),?,2,1,2,2,?,?,57,2,17,0,0,2,diabeticsmellitus,V42,244,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
16441296,1719279,Caucasian,Male,[40-50),?,3,1,1,8,?,Family/GeneralPractice,57,3,23,0,0,7,diabeticsmellitus,730,428,9,None,>7,No,No,No,No,No,No,Steady,No,No,No,Steady,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,YES
16711998,1189611,Caucasian,Female,[60-70),?,1,6,7,6,?,Family/GeneralPractice,63,0,18,0,0,0,diabeticsmellitus,403,272,7,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
18043608,2545560,Caucasian,Female,[40-50),?,2,1,7,1,?,InternalMedicine,56,0,8,0,0,0,diabeticsmellitus,276,401,3,None,None,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Yes,YES
18224202,3291156,Caucasian,Male,[80-90),?,2,1,1,2,?,Surgery-General,31,0,7,0,0,0,diabeticsmellitus,440,681,5,None,None,No,No,No,No,No,No,Steady,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,YES
18276426,85550139,Caucasian,Female,[30-40),[50-75),6,6,17,11,?,InternalMedicine,52,3,27,0,0,1,diabeticsmellitus,337,403,7,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
18298074,5236596,Caucasian,Male,[0-10),[0-25),6,1,17,2,?,?,37,0,5,0,0,0,diabeticsmellitus,?,?,1,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
20085780,1079334,AfricanAmerican,Female,[70-80),?,2,3,1,13,?,InternalMedicine,42,5,19,0,0,0,diabeticsmellitus,682,707,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
20254782,95350518,Caucasian,Female,[60-70),?,1,6,7,7,?,?,57,1,14,0,0,0,diabeticsmellitus,682,707,8,None,None,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,YES
20264238,25286553,Caucasian,Male,[20-30),?,6,1,17,2,?,?,73,0,7,0,0,0,diabeticsmellitus,784,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
20607786,23361309,Caucasian,Male,[70-80),?,1,6,17,3,?,Family/GeneralPractice,24,0,17,0,0,0,diabeticsmellitus,E932,250.4,7,Norm,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
20839404,9949293,Caucasian,Male,[50-60),?,3,6,1,12,?,?,53,3,32,0,0,0,diabeticsmellitus,440,403,9,None,Norm,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Yes,YES
21576348,4571757,Caucasian,Male,[40-50),?,2,5,1,3,?,?,26,1,18,0,0,0,diabeticsmellitus,682,707,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
21712662,5143428,Hispanic,Male,[30-40),?,1,1,7,7,?,?,60,1,12,0,0,0,diabeticsmellitus,250.6,250.7,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
21938520,100174797,Caucasian,Female,[40-50),?,3,1,2,1,?,?,33,1,14,2,0,2,diabeticsmellitus,403,996,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
22547316,23409027,Caucasian,Male,[60-70),?,5,6,17,2,?,Surgery-General,2,1,15,2,0,0,diabeticsmellitus,707,414,8,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
22935768,74952,Caucasian,Male,[80-90),?,3,1,1,2,?,Surgery-General,38,1,13,0,0,2,diabeticsmellitus,401,414,5,None,None,Steady,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,YES
24104142,4495905,Caucasian,Female,[70-80),?,2,1,20,11,?,?,54,5,28,0,0,0,diabeticsmellitus,404,244,9,None,None,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,YES
24148674,1113840,Hispanic,Male,[60-70),?,1,1,7,7,?,?,43,0,7,0,0,0,diabeticsmellitus,440,780,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
24343758,1499382,AfricanAmerican,Female,[60-70),?,1,5,7,8,?,Pediatrics,51,2,25,0,0,1,diabeticsmellitus,440,425,8,None,None,Steady,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,YES
24481740,24136200,Caucasian,Male,[30-40),?,1,1,17,2,?,?,24,0,8,0,5,0,diabeticsmellitus,682,?,2,Norm,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
25014474,13265604,Caucasian,Male,[60-70),?,1,3,7,9,?,?,63,2,20,0,0,1,diabeticsmellitus,486,403,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
25316694,17707707,Caucasian,Male,[80-90),?,3,5,3,8,?,?,35,2,26,0,0,0,diabeticsmellitus,440,585,9,None,None,No,No,No,No,No,No,Steady,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,YES
25607838,1620045,Caucasian,Female,[70-80),?,1,1,7,6,?,InternalMedicine,63,1,22,0,0,0,diabeticsmellitus,276,560,9,None,>7,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
25884420,4167612,Caucasian,Female,[70-80),?,1,6,7,6,?,?,24,0,9,0,0,1,diabeticsmellitus,242,403,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
26094468,388008,AfricanAmerican,Female,[50-60),?,2,5,2,8,?,?,45,5,28,0,0,0,diabeticsmellitus,440,585,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
26297136,7258698,Other,Male,[50-60),?,3,5,4,5,?,?,1,2,12,0,0,2,diabeticsmellitus,440,276,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
26323434,20593143,Caucasian,Female,[60-70),?,4,6,4,2,?,?,39,0,7,0,0,0,diabeticsmellitus,707,401,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
26566974,54658926,Caucasian,Female,[30-40),?,6,1,7,1,?,Cardiology,34,0,4,0,1,0,diabeticsmellitus,780,E932,5,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
27196572,6297489,Caucasian,Female,[30-40),?,1,1,7,3,?,InternalMedicine,94,4,25,0,0,1,diabeticsmellitus,276,42,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
27270246,1371195,Caucasian,Female,[40-50),?,1,1,7,7,?,InternalMedicine,75,4,28,0,0,0,diabeticsmellitus,410,276,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
27499560,921420,Caucasian,Female,[50-60),?,3,6,1,4,?,Family/GeneralPractice,45,0,18,0,0,1,diabeticsmellitus,682,707,9,None,None,Steady,No,No,No,Steady,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,YES
27831474,4424040,Caucasian,Male,[90-100),?,3,3,20,8,?,?,64,2,19,1,0,2,diabeticsmellitus,440,707,7,None,None,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,YES
28434240,82652697,AfricanAmerican,Female,[60-70),?,1,1,7,7,?,?,61,3,23,0,0,3,diabeticsmellitus,403,276,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
28472520,72123867,AfricanAmerican,Female,[40-50),?,1,1,7,3,?,InternalMedicine,48,0,17,0,0,1,diabeticsmellitus,403,536,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
28594392,380826,AfricanAmerican,Female,[50-60),?,1,1,7,8,?,InternalMedicine,63,1,28,0,0,0,diabeticsmellitus,250.1,401,9,None,>8,Up,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
29226876,16156494,Caucasian,Male,[30-40),?,1,1,7,4,?,?,65,0,18,0,0,0,diabeticsmellitus,577,789,5,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,YES
29295792,23788494,Caucasian,Female,[60-70),?,2,6,17,4,?,Nephrology,26,2,18,1,0,0,diabeticsmellitus,427,707,6,Norm,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
30221118,830547,Caucasian,Male,[50-60),?,3,1,1,8,?,?,56,4,21,0,0,0,diabeticsmellitus,403,280,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
30433068,92777850,Caucasian,Male,[70-80),[50-75),6,6,17,6,?,Surgery-General,39,3,32,0,0,2,diabeticsmellitus,707,785,7,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
30514074,82012968,Caucasian,Female,[40-50),?,2,6,1,4,?,?,23,1,20,1,0,10,diabeticsmellitus,198,162,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
31441728,4251672,AfricanAmerican,Male,[60-70),?,1,4,7,3,?,InternalMedicine,68,0,11,0,0,0,diabeticsmellitus,276,428,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
31790604,25810488,Caucasian,Male,[60-70),?,2,6,17,4,?,Surgery-General,22,1,19,2,0,0,diabeticsmellitus,785,250.82,5,>200,None,Steady,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,YES
32579646,18521676,AfricanAmerican,Female,[20-30),?,1,1,7,4,?,?,49,0,11,0,0,0,diabeticsmellitus,276,337,5,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,YES
32583660,5207247,Caucasian,Male,[70-80),?,1,1,7,4,?,InternalMedicine,39,0,14,0,0,7,diabeticsmellitus,496,250.6,4,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,YES
2278392,8222157,Caucasian,Female,[0-10),?,6,25,1,1,?,Pediatrics-Endocrinology,41,0,1,0,0,0,diabeticsmellitus,?,?,1,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
28236,89869032,AfricanAmerican,Female,[40-50),?,1,1,7,9,?,?,47,2,17,0,0,0,diabeticsmellitus,403,996,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
590346,37746639,AfricanAmerican,Female,[40-50),?,1,6,7,8,?,?,55,2,17,0,0,0,diabeticsmellitus,707,682,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
630342,93232917,AfricanAmerican,Female,[50-60),?,3,6,2,9,?,?,37,2,19,0,0,1,diabeticsmellitus,440,403,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
676422,63754317,AfricanAmerican,Female,[70-80),?,1,1,7,4,?,?,48,2,15,0,1,0,diabeticsmellitus,V45,403,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
713268,58231314,?,Female,[90-100),?,2,3,2,8,?,?,43,3,18,0,0,0,diabeticsmellitus,440,715,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
715086,3376278,Caucasian,Male,[10-20),?,1,5,7,1,?,?,51,0,4,0,0,0,diabeticsmellitus,?,?,1,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
1157574,91181331,Caucasian,Male,[40-50),?,3,1,2,4,?,?,38,1,17,0,0,1,diabeticsmellitus,440,V42,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
1445010,23807808,Other,Female,[50-60),?,1,1,7,9,?,?,96,3,20,0,0,0,diabeticsmellitus,518,482,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
1676676,72405540,AfricanAmerican,Male,[50-60),?,1,1,7,5,?,?,72,5,22,0,0,0,diabeticsmellitus,403,599,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
2092362,5041602,Caucasian,Female,[70-80),?,6,25,7,11,?,Nephrology,88,1,16,0,0,0,diabeticsmellitus,276,581,9,None,>8,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
2092848,6500556,Other,Male,[50-60),?,6,25,7,8,?,Nephrology,42,2,22,0,0,0,diabeticsmellitus,403,420,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
2095932,276606,AfricanAmerican,Female,[30-40),?,6,25,7,8,?,InternalMedicine,62,0,21,0,0,0,diabeticsmellitus,403,276,9,None,>8,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,NO
2139660,18030078,?,Male,[30-40),?,2,1,4,3,?,?,44,1,10,0,0,0,diabeticsmellitus,410,8,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
2140146,53612379,AfricanAmerican,Female,[20-30),?,2,1,7,1,?,?,56,0,4,1,0,1,diabeticsmellitus,V15,724,3,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
2267052,7472070,AfricanAmerican,Female,[90-100),?,6,25,7,7,?,Surgery-General,35,2,11,0,0,0,diabeticsmellitus,440,707,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
2356308,608841,AfricanAmerican,Female,[50-60),?,6,25,1,1,?,Family/GeneralPractice,50,0,8,0,0,0,diabeticsmellitus,401,276,8,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
2429610,90460242,Caucasian,Female,[50-60),?,1,1,7,7,?,Nephrology,55,1,16,0,0,1,diabeticsmellitus,581,786,7,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
2473188,981198,Caucasian,Female,[60-70),?,6,25,1,5,?,Nephrology,47,3,24,0,0,0,diabeticsmellitus,403,276,7,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
2538204,8348193,Caucasian,Female,[50-60),?,6,25,1,4,?,Surgery-General,34,3,12,0,0,0,diabeticsmellitus,785,711,5,None,None,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,NO
2586528,1427400,Caucasian,Female,[80-90),?,6,25,7,2,?,Family/GeneralPractice,48,0,10,0,0,0,diabeticsmellitus,707,250.82,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
2595612,89193870,Caucasian,Female,[40-50),?,6,1,7,2,?,?,53,0,4,0,0,0,diabeticsmellitus,401,?,2,>300,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
2671290,3492477,AfricanAmerican,Male,[10-20),?,6,25,1,10,?,Pediatrics,1,0,3,0,0,0,diabeticsmellitus,V15,V70,4,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
2735964,2359485,Caucasian,Female,[0-10),?,6,25,7,3,?,Pediatrics-Endocrinology,34,0,4,0,0,0,diabeticsmellitus,?,?,1,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
2798190,1160226,AfricanAmerican,Female,[80-90),?,6,25,7,6,?,Nephrology,47,6,14,0,0,0,diabeticsmellitus,38,404,9,None,>8,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
2799012,114304932,Caucasian,Female,[60-70),?,2,1,2,1,?,?,34,0,10,0,0,0,diabeticsmellitus,401,V10,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
2806932,492012,Caucasian,Female,[50-60),?,6,25,7,3,?,InternalMedicine,53,0,8,0,0,0,diabeticsmellitus,V10,244,3,None,>7,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
2830938,284400,Caucasian,Male,[60-70),?,6,25,7,8,?,InternalMedicine,36,4,19,0,0,0,diabeticsmellitus,707,785,7,None,>8,No,No,No,No,No,No,Up,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,NO
2865816,8450352,AfricanAmerican,Female,[40-50),?,6,25,7,1,?,InternalMedicine,34,0,8,0,0,0,diabeticsmellitus,496,401,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
2913624,5073354,AfricanAmerican,Female,[10-20),?,6,25,7,1,?,Pediatrics-Endocrinology,36,0,1,0,0,0,diabeticsmellitus,278,?,2,None,>8,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Yes,NO
2922318,49453713,AfricanAmerican,Female,[60-70),?,1,1,7,3,?,?,63,1,16,0,0,0,diabeticsmellitus,780,599,6,None,None,No,No,No,No,No,No,No,Up,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
2948334,3425292,AfricanAmerican,Female,[30-40),?,6,25,1,2,?,InternalMedicine,36,0,2,0,0,0,diabeticsmellitus,?,?,1,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
2968386,8568180,Caucasian,Female,[0-10),?,6,25,7,2,?,Pediatrics-Endocrinology,45,0,5,0,0,0,diabeticsmellitus,276,54,4,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3005748,419832,Caucasian,Male,[50-60),?,6,25,7,2,?,Family/GeneralPractice,71,0,11,0,0,0,diabeticsmellitus,401,414,6,None,>8,Steady,No,No,No,No,No,Up,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,NO
3039162,539910,Caucasian,Female,[10-20),?,6,25,7,2,?,Pediatrics-Endocrinology,50,0,3,0,0,0,diabeticsmellitus,276,788,4,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3048198,3454722,Other,Male,[10-20),?,6,25,7,4,?,Family/GeneralPractice,67,0,11,0,0,0,diabeticsmellitus,462,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
3108096,5832918,Caucasian,Female,[0-10),?,6,25,7,1,?,Pediatrics-CriticalCare,54,0,8,0,0,0,diabeticsmellitus,276,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3152880,638910,Caucasian,Male,[20-30),?,6,25,7,1,?,InternalMedicine,56,0,6,0,0,0,diabeticsmellitus,276,461,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
3185730,669393,AfricanAmerican,Male,[40-50),?,6,25,1,2,?,InternalMedicine,49,0,7,0,0,0,diabeticsmellitus,276,401,3,None,Norm,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3301014,2940129,Caucasian,Female,[70-80),?,6,25,7,3,?,Nephrology,34,1,5,0,0,0,diabeticsmellitus,403,V45,5,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
3315732,997209,Other,Male,[80-90),?,6,25,7,5,?,InternalMedicine,50,0,16,0,0,0,diabeticsmellitus,428,403,8,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
3334290,3629394,Caucasian,Male,[60-70),?,6,25,7,12,?,Nephrology,67,1,24,0,0,0,diabeticsmellitus,440,427,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3388536,3596877,Caucasian,Male,[60-70),?,6,25,7,3,?,Family/GeneralPractice,46,0,7,0,0,0,diabeticsmellitus,276,401,5,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
3414750,1306215,Caucasian,Female,[30-40),?,6,25,7,1,?,InternalMedicine,62,0,8,0,0,0,diabeticsmellitus,245,?,2,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3483090,5877477,AfricanAmerican,Female,[50-60),?,6,25,4,11,?,Cardiology,34,6,20,0,0,0,diabeticsmellitus,707,785,7,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
3564084,6325848,Hispanic,Male,[20-30),?,6,25,7,1,?,InternalMedicine,71,0,7,0,0,0,diabeticsmellitus,558,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3590394,20295,Caucasian,Male,[70-80),?,6,25,1,12,?,Surgery-General,80,6,26,0,0,0,diabeticsmellitus,785,682,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3692532,3201255,AfricanAmerican,Female,[10-20),?,6,25,7,6,?,Pediatrics-CriticalCare,75,0,12,0,0,0,diabeticsmellitus,626,V15,3,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
3714534,4269735,Caucasian,Male,[80-90),?,6,25,1,2,?,Surgery-General,31,1,17,0,0,0,diabeticsmellitus,440,414,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
3863238,109797327,AfricanAmerican,Female,[10-20),?,1,1,7,1,?,?,56,0,13,0,0,0,diabeticsmellitus,759,473,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
3902532,4893183,AfricanAmerican,Female,[20-30),?,6,25,7,2,?,InternalMedicine,63,0,5,0,0,0,diabeticsmellitus,?,?,1,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
3914808,3678201,AfricanAmerican,Male,[50-60),?,6,25,1,3,?,InternalMedicine,70,1,14,0,0,0,diabeticsmellitus,112,428,7,None,>8,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
3974694,40158,Caucasian,Female,[10-20),?,6,25,7,1,?,Pediatrics-CriticalCare,41,0,8,0,0,0,diabeticsmellitus,276,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4065138,9029196,Caucasian,Male,[10-20),?,6,25,7,3,?,Pediatrics-Endocrinology,50,0,5,0,0,0,diabeticsmellitus,?,?,1,None,>8,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,NO
4084524,76959585,AfricanAmerican,Female,[70-80),?,6,1,7,10,?,?,72,1,19,0,0,0,diabeticsmellitus,276,294,5,>300,>8,No,No,No,No,No,No,Up,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
4086876,2892654,Caucasian,Male,[10-20),?,6,25,7,1,?,InternalMedicine,48,0,6,0,0,2,diabeticsmellitus,276,250.23,7,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4088250,1422432,AfricanAmerican,Male,[50-60),?,6,25,7,3,?,Endocrinology,46,5,15,0,0,0,diabeticsmellitus,996,428,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
4134588,6288831,AfricanAmerican,Male,[40-50),?,6,25,7,2,?,InternalMedicine,48,0,2,0,0,0,diabeticsmellitus,276,?,2,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
4248912,687978,Caucasian,Male,[50-60),?,6,25,1,3,?,InternalMedicine,53,1,20,0,0,0,diabeticsmellitus,428,403,9,None,None,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Yes,NO
4251816,6884595,AfricanAmerican,Female,[10-20),?,6,25,7,2,?,Pediatrics-Endocrinology,52,0,5,0,0,0,diabeticsmellitus,536,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4337124,9124884,Other,Male,[0-10),?,6,25,7,3,?,Pediatrics-Endocrinology,50,0,5,0,0,0,diabeticsmellitus,276,?,2,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4342122,5973228,Caucasian,Male,[80-90),?,6,25,7,1,?,Family/GeneralPractice,44,0,4,0,0,0,diabeticsmellitus,401,244,6,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4439622,289908,AfricanAmerican,Male,[70-80),?,6,25,7,1,?,Cardiology,52,0,19,0,0,0,diabeticsmellitus,403,425,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
4477536,952029,Caucasian,Male,[10-20),?,6,25,7,1,?,Anesthesiology-Pediatric,43,0,9,0,0,0,diabeticsmellitus,276,465,3,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4486032,2241153,Caucasian,Female,[50-60),?,6,25,7,2,?,InternalMedicine,60,0,14,0,0,0,diabeticsmellitus,401,?,2,None,None,Up,No,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,Ch,Yes,NO
4525302,4173138,Caucasian,Female,[10-20),?,6,25,1,3,?,Pediatrics-CriticalCare,21,0,9,0,0,0,diabeticsmellitus,V15,315,3,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4622622,52605,Caucasian,Male,[80-90),?,6,25,1,3,?,InternalMedicine,22,0,13,0,0,0,diabeticsmellitus,427,428,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
4672434,9083610,AfricanAmerican,Female,[40-50),?,6,25,7,3,?,Endocrinology,77,2,17,0,0,0,diabeticsmellitus,276,578,7,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
4731546,20733057,AfricanAmerican,Female,[30-40),?,1,1,7,6,?,?,73,0,17,0,0,0,diabeticsmellitus,276,593,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
4772286,6169482,Caucasian,Female,[0-10),?,6,25,7,2,?,Pediatrics-Endocrinology,51,0,8,0,0,0,diabeticsmellitus,276,382,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4936380,533412,AfricanAmerican,Female,[60-70),?,6,25,7,8,?,InternalMedicine,97,1,23,0,0,0,diabeticsmellitus,780,571,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4959690,2526498,AfricanAmerican,Male,[30-40),?,6,25,7,3,?,Family/GeneralPractice,65,0,11,0,0,0,diabeticsmellitus,276,425,6,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
4960926,467208,Caucasian,Female,[40-50),?,6,25,1,10,?,Gastroenterology,61,1,27,0,0,0,diabeticsmellitus,790,536,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
5240286,3240630,Caucasian,Male,[50-60),?,6,25,1,4,?,Family/GeneralPractice,79,1,21,0,0,0,diabeticsmellitus,276,578,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
5255370,61462863,Caucasian,Female,[50-60),?,1,1,7,3,?,?,64,0,9,0,0,0,diabeticsmellitus,491,599,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
5279394,400500,Caucasian,Female,[50-60),?,6,25,7,6,?,Family/GeneralPractice,79,1,18,0,0,0,diabeticsmellitus,276,496,9,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
5289156,2071701,AfricanAmerican,Female,[50-60),?,6,25,7,4,?,InternalMedicine,76,0,17,0,0,0,diabeticsmellitus,276,V11,7,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
5293506,1723572,AfricanAmerican,Female,[30-40),?,6,25,7,5,?,InternalMedicine,79,1,17,0,0,0,diabeticsmellitus,135,401,5,None,Norm,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Up,No,No,No,No,No,Ch,Yes,NO
5357616,4747986,AfricanAmerican,Female,[70-80),?,6,25,1,4,?,Surgery-General,31,0,12,0,0,0,diabeticsmellitus,440,401,5,None,None,Steady,No,No,No,No,No,Steady,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Ch,Yes,NO
5424786,3217491,AfricanAmerican,Female,[40-50),?,6,25,1,2,?,InternalMedicine,50,0,6,0,0,0,diabeticsmellitus,276,599,4,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
5655186,67825269,Caucasian,Male,[30-40),?,2,1,2,3,?,?,51,0,11,0,1,2,diabeticsmellitus,276,571,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
5670816,875979,Caucasian,Female,[70-80),?,6,25,7,3,?,Family/GeneralPractice,63,0,5,0,0,0,diabeticsmellitus,276,599,4,None,None,No,No,No,No,No,No,Up,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
5744958,5184918,Caucasian,Male,[70-80),?,6,25,1,10,?,Pulmonology,53,0,15,0,0,0,diabeticsmellitus,496,280,8,None,>7,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
6181560,3682530,AfricanAmerican,Female,[10-20),?,6,25,7,2,?,Endocrinology,78,0,13,0,0,0,diabeticsmellitus,276,288,4,None,>8,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
6248682,4146147,AfricanAmerican,Female,[10-20),?,6,25,1,2,?,Pediatrics-Endocrinology,10,0,3,0,0,0,diabeticsmellitus,V15,?,2,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
6355440,9128817,Caucasian,Male,[0-10),?,6,25,7,4,?,Pediatrics-CriticalCare,61,1,9,0,0,0,diabeticsmellitus,276,785,3,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
6465714,1211985,Caucasian,Female,[90-100),?,6,25,1,8,?,InternalMedicine,36,6,18,0,0,1,diabeticsmellitus,440,401,9,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,NO
6564180,9196353,Caucasian,Female,[0-10),?,6,25,7,3,?,Pediatrics-Endocrinology,47,0,8,0,0,0,diabeticsmellitus,372,?,2,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
6815154,100955538,AfricanAmerican,Female,[50-60),?,1,1,7,1,?,?,57,0,8,0,0,0,diabeticsmellitus,414,412,6,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Down,No,No,No,No,No,Ch,Yes,NO
6822684,54485127,AfricanAmerican,Male,[40-50),?,1,6,7,8,?,?,61,4,28,0,0,2,diabeticsmellitus,403,250.6,5,None,None,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,No,Steady,No,No,No,No,No,No,Yes,NO
;
run;

							/*Data Cleaning and Data Manipulation*/
PROC contents data=MyProject;
RUN;

							/*Changing the type of variables as approriate*/
				/*changing the char length of below features*/

/*Changing the character length*/
Data MyProject;
Length acetohexamide $ 100 troglitazone $ 100 medicalspecialty $ 100 age $10 change $10 diabetesMed $14 diag1 $20 gender $14
insulin $14 race $19 readmitted $20;
set MyProject;
length readmitted $20;
run;

							/* Lets find out data distribution of Weight column*/
proc sql;
  create table weight as
  select  weight,count(*) as COUNT
  from  MyProject
  group by weight;
quit;
run;
					/* There is no data in weight column So we will drop this columns */

data MyProject(drop=weight);
   set MyProject;
run;


					/* Update the rows with payer_code='?' as payer_code ='NO DATA'*/
proc sql;
	update  MyProject
	set payercode = 'NO DATA'
	where payercode ='?';
run;

					/* Lets find out data distribution of payer_code column*/
proc sql;
  create table payercode as
  select  payercode,count(*) as COUNT
  from  MyProject
  group by payercode;
quit;
run;

					/* There is no direct relation of payer code column with readmission and hence removed */

data MyProject(drop=payercode);
   set MyProject;
run;


				/*There are rows with values "?" in "medical_specialty" column.
				Updating the rows with medical_speciality="NO DATA"*/

proc sql;
	update  MyProject
	set medicalspecialty = 'NO DATA'
	where medicalspecialty ='?';
run;

proc sql;
  create table medicalspecialty as
  select  medicalspecialty,count(*) as COUNT
  from  MyProject
  group by medicalspecialty;
quit;
run;

				/* There is no direct relation of encounterid column with readmission and hence removed */

data MyProject(drop=encounterid);
   set MyProject;
run;

				/*The below dropped features are represented in 'diabetesMed' feature and hence removed*/

data MyProject;
   set MyProject;
   drop
    metformin repaglinide
    nateglinide chlorpropamide glimepiride acetohexamide glipizide glyburide
    tolbutamide	pioglitazone rosiglitazone acarbose	miglitol
    troglitazone tolazamide examide citoglipton	glyburidemetformin
   glipizidemetformin glimepiridepioglitazone metforminrosiglitazone metforminpioglitazone
;
run;

			/*very few rows in Gender have value as Unknown, its a good idea to delete these rows.*/
proc sql;
   delete from MyProject where gender='Unknow';
run;

				/* Bucketing the age group into 3 groups-Young,Adult,Old Age -this can be help in predicting the readmission rate
							as pet the 3 age groups instead of 10 age groups*/

										/*Before age bucketing*/
PROC SQL;
SELECT age,COUNT(age) FROM MyProject GROUP BY  age;
QUIT;
RUN;

/*Age bucketing*/
proc sql;
update MyProject
set age = 'Young'
	where age = '[0-10)';
quit;

proc sql;
update MyProject
set age = 'Young'
	where age = '[10-20)';
quit;

proc sql;
update MyProject
set age = 'Adult'
	where age = '[20-30)';
quit;

proc sql;
update MyProject
set age = 'Adult'
	where age = '[30-40)';

quit;

proc sql;
update MyProject
set age = 'Adult'
	where age = '[40-50)';
quit;

proc sql;
update MyProject
set age = 'Adult'
	where age = '[50-60)';
quit;

proc sql;
update MyProject
set age = 'Old'
	where age = '[60-70)';
quit;

proc sql;
update MyProject
set age = 'Old'
	where age = '[70-80)';
quit;

proc sql;
update MyProject
set age = 'Old'
	where age = '[80-90)';
quit;

proc sql;
update MyProject
set age = 'Old'
	where age = '[90-100)';
quit;

										/*After age bucketing*/
PROC SQL;
SELECT age,COUNT(age) AS agegroups FROM MyProject GROUP BY  age;
QUIT;
RUN;

proc print data=MyProject(obs=20);
run;
