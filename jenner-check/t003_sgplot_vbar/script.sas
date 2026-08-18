/* Adapted from FinalCode.sas (lines 278-343) -- the author's data
   visualization block (6 PROC SGPLOT bar charts by gender, race, age,
   time-in-hospital, diabetesMed, and readmitted). Loads the same
   pre-cleaned 150-row slice used in t002, built from the repo's own
   "Diabetics Patient Readmission Data.csv" (public UCI diabetes
   readmission dataset). The six VBAR statements are copied verbatim,
   including the author's own stat=mean/group=readmitted usage. */

data MyProject;
  infile datalines dsd dlm=',' missover;
  length medicalspecialty $100 age $10 change $10 diabetesMed $14 diag1 $20 gender $14
         insulin $14 race $19 readmitted $20
         timeinhospital nummedications numlabprocedures numberoutpatient numberinpatient numberofdiagnoses 8;
  input medicalspecialty $ age $ change $ diabetesMed $ diag1 $ gender $ insulin $ race $ readmitted $
        timeinhospital nummedications numlabprocedures numberoutpatient numberinpatient numberofdiagnoses;
  datalines;
Cardiology,Old,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,1,13,37,0,0,6
InternalMedicine,Adult,No,No,diabeticsmellitus,Male,No,Caucasian,YES,6,11,64,0,0,6
Family/GeneralPractice,Old,Ch,Yes,diabeticsmellitus,Male,No,Caucasian,YES,2,12,55,0,0,8
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,YES,4,18,55,0,0,9
Pediatrics-CriticalCare,Young,No,Yes,diabeticsmellitus,Male,Steady,AfricanAmerican,YES,2,5,65,0,0,2
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Male,Steady,NoData,YES,11,23,27,0,0,9
Nephrology,Adult,No,Yes,diabeticsmellitus,Male,Steady,AfricanAmerican,YES,2,15,59,0,1,8
NO DATA,Adult,No,Yes,diabeticsmellitus,Female,No,Hispanic,YES,2,3,66,0,0,3
InternalMedicine,Old,No,No,diabeticsmellitus,Female,No,AfricanAmerican,YES,2,7,34,0,2,9
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Female,Down,Caucasian,YES,11,32,83,0,0,9
InternalMedicine,Old,No,No,diabeticsmellitus,Female,No,Caucasian,YES,1,4,49,0,2,8
InternalMedicine,Young,No,Yes,diabeticsmellitus,Female,Steady,Other,YES,3,11,63,0,0,6
InternalMedicine,Old,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,YES,2,3,67,0,0,7
Family/GeneralPractice,Adult,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,3,12,72,0,0,8
Family/GeneralPractice,Old,No,Yes,diabeticsmellitus,Female,No,Caucasian,YES,5,15,41,0,0,8
NO DATA,Adult,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,YES,2,17,57,0,2,4
Family/GeneralPractice,Adult,Ch,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,8,23,57,0,7,9
Family/GeneralPractice,Old,Ch,Yes,diabeticsmellitus,Female,Down,Caucasian,YES,6,18,63,0,0,7
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Female,No,Caucasian,YES,1,8,56,0,0,3
Surgery-General,Old,Ch,Yes,diabeticsmellitus,Male,No,Caucasian,YES,2,7,31,0,0,5
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,YES,11,27,52,0,1,7
NO DATA,Young,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,2,5,37,0,0,1
InternalMedicine,Old,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,YES,13,19,42,0,0,9
NO DATA,Old,Ch,Yes,diabeticsmellitus,Female,Steady,Caucasian,YES,7,14,57,0,0,8
NO DATA,Adult,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,2,7,73,0,0,2
Family/GeneralPractice,Old,No,No,diabeticsmellitus,Male,No,Caucasian,YES,3,17,24,0,0,7
NO DATA,Adult,No,Yes,diabeticsmellitus,Male,No,Caucasian,YES,12,32,53,0,0,9
NO DATA,Adult,No,No,diabeticsmellitus,Male,No,Caucasian,YES,3,18,26,0,0,9
NO DATA,Adult,No,Yes,diabeticsmellitus,Male,Steady,Hispanic,YES,7,12,60,0,0,6
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Female,Down,Caucasian,YES,1,14,33,2,2,9
Surgery-General,Old,Ch,Yes,diabeticsmellitus,Male,Down,Caucasian,YES,2,15,2,2,0,8
Surgery-General,Old,Ch,Yes,diabeticsmellitus,Male,No,Caucasian,YES,2,13,38,0,2,5
NO DATA,Old,Ch,Yes,diabeticsmellitus,Female,No,Caucasian,YES,11,28,54,0,0,9
NO DATA,Old,No,No,diabeticsmellitus,Male,No,Hispanic,YES,7,7,43,0,0,9
Pediatrics,Old,Ch,Yes,diabeticsmellitus,Female,No,AfricanAmerican,YES,8,25,51,0,1,8
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Male,Down,Caucasian,YES,2,8,24,0,0,2
NO DATA,Old,No,No,diabeticsmellitus,Male,No,Caucasian,YES,9,20,63,0,1,9
NO DATA,Old,Ch,Yes,diabeticsmellitus,Male,No,Caucasian,YES,8,26,35,0,0,9
InternalMedicine,Old,No,No,diabeticsmellitus,Female,No,Caucasian,YES,6,22,63,0,0,9
NO DATA,Old,No,No,diabeticsmellitus,Female,No,Caucasian,YES,6,9,24,0,1,6
NO DATA,Adult,No,No,diabeticsmellitus,Female,No,AfricanAmerican,YES,8,28,45,0,0,9
NO DATA,Adult,No,Yes,diabeticsmellitus,Male,Steady,Other,YES,5,12,1,0,2,9
NO DATA,Old,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,YES,2,7,39,0,0,9
Cardiology,Adult,No,No,diabeticsmellitus,Female,No,Caucasian,YES,1,4,34,0,0,5
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Down,Caucasian,YES,3,25,94,0,1,9
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,YES,7,28,75,0,0,9
Family/GeneralPractice,Adult,Ch,Yes,diabeticsmellitus,Female,No,Caucasian,YES,4,18,45,0,1,9
NO DATA,Old,Ch,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,8,19,64,1,2,7
NO DATA,Old,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,YES,7,23,61,0,3,9
InternalMedicine,Adult,No,No,diabeticsmellitus,Female,No,AfricanAmerican,YES,3,17,48,0,1,9
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,YES,8,28,63,0,0,9
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Male,Down,Caucasian,YES,4,18,65,0,0,5
Nephrology,Old,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,YES,4,18,26,1,0,6
NO DATA,Adult,No,No,diabeticsmellitus,Male,No,Caucasian,YES,8,21,56,0,0,9
Surgery-General,Old,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,6,32,39,0,2,7
NO DATA,Adult,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,YES,4,20,23,1,10,9
InternalMedicine,Old,No,Yes,diabeticsmellitus,Male,Steady,AfricanAmerican,YES,3,11,68,0,0,9
Surgery-General,Old,Ch,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,4,19,22,2,0,5
NO DATA,Adult,No,No,diabeticsmellitus,Female,No,AfricanAmerican,YES,4,11,49,0,0,5
InternalMedicine,Old,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,YES,4,14,39,0,7,4
Pediatrics-Endocrinology,Young,No,No,diabeticsmellitus,Female,No,Caucasian,NO,1,1,41,0,0,1
NO DATA,Adult,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,9,17,47,0,0,9
NO DATA,Adult,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,8,17,55,0,0,9
NO DATA,Adult,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,9,19,37,0,1,4
NO DATA,Old,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,4,15,48,0,0,9
NO DATA,Old,No,Yes,diabeticsmellitus,Female,Steady,NoData,NO,8,18,43,0,0,9
NO DATA,Young,Ch,Yes,diabeticsmellitus,Male,Up,Caucasian,NO,1,4,51,0,0,1
NO DATA,Adult,No,No,diabeticsmellitus,Male,No,Caucasian,NO,4,17,38,0,1,9
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Female,Up,Other,NO,9,20,96,0,0,9
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Male,Down,AfricanAmerican,NO,5,22,72,0,0,9
Nephrology,Old,Ch,Yes,diabeticsmellitus,Female,Down,Caucasian,NO,11,16,88,0,0,9
Nephrology,Adult,No,No,diabeticsmellitus,Male,No,Other,NO,8,22,42,0,0,9
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,8,21,62,0,0,9
NO DATA,Adult,No,Yes,diabeticsmellitus,Male,Steady,NoData,NO,3,10,44,0,0,9
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,NO,1,4,56,1,1,3
Surgery-General,Old,No,No,diabeticsmellitus,Female,No,AfricanAmerican,NO,7,11,35,0,0,4
Family/GeneralPractice,Adult,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,1,8,50,0,0,8
Nephrology,Adult,Ch,Yes,diabeticsmellitus,Female,Up,Caucasian,NO,7,16,55,0,1,7
Nephrology,Old,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,5,24,47,0,0,7
Surgery-General,Adult,Ch,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,4,12,34,0,0,5
Family/GeneralPractice,Old,No,No,diabeticsmellitus,Female,No,Caucasian,NO,2,10,48,0,0,6
NO DATA,Adult,No,No,diabeticsmellitus,Female,No,Caucasian,NO,2,4,53,0,0,2
Pediatrics,Young,No,Yes,diabeticsmellitus,Male,Steady,AfricanAmerican,NO,10,3,1,0,0,4
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,3,4,34,0,0,1
Nephrology,Old,Ch,Yes,diabeticsmellitus,Female,Up,AfricanAmerican,NO,6,14,47,0,0,9
NO DATA,Old,Ch,Yes,diabeticsmellitus,Female,Up,Caucasian,NO,1,10,34,0,0,9
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Down,Caucasian,NO,3,8,53,0,0,3
InternalMedicine,Old,Ch,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,8,19,36,0,0,7
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,1,8,34,0,0,6
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,No,AfricanAmerican,NO,1,1,36,0,0,2
NO DATA,Old,Ch,Yes,diabeticsmellitus,Female,Up,AfricanAmerican,NO,3,16,63,0,0,6
InternalMedicine,Adult,No,No,diabeticsmellitus,Female,No,AfricanAmerican,NO,2,2,36,0,0,1
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,2,5,45,0,0,4
Family/GeneralPractice,Adult,Ch,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,2,11,71,0,0,6
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,2,3,50,0,0,4
Family/GeneralPractice,Young,Ch,Yes,diabeticsmellitus,Male,Down,Other,NO,4,11,67,0,0,2
Pediatrics-CriticalCare,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,1,8,54,0,0,2
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Male,Up,Caucasian,NO,1,6,56,0,0,6
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Male,Steady,AfricanAmerican,NO,2,7,49,0,0,3
Nephrology,Old,No,No,diabeticsmellitus,Female,No,Caucasian,NO,3,5,34,0,0,5
InternalMedicine,Old,Ch,Yes,diabeticsmellitus,Male,Down,Other,NO,5,16,50,0,0,8
Nephrology,Old,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,12,24,67,0,0,9
Family/GeneralPractice,Old,Ch,Yes,diabeticsmellitus,Male,Down,Caucasian,NO,3,7,46,0,0,5
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,1,8,62,0,0,2
Cardiology,Adult,No,No,diabeticsmellitus,Female,No,AfricanAmerican,NO,11,20,34,0,0,7
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Male,Steady,Hispanic,NO,1,7,71,0,0,2
Surgery-General,Old,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,12,26,80,0,0,9
Pediatrics-CriticalCare,Young,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,NO,6,12,75,0,0,3
Surgery-General,Old,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,2,17,31,0,0,4
NO DATA,Young,Ch,Yes,diabeticsmellitus,Female,Up,AfricanAmerican,NO,1,13,56,0,0,4
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,NO,2,5,63,0,0,1
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Male,Down,AfricanAmerican,NO,3,14,70,0,0,7
Pediatrics-CriticalCare,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,1,8,41,0,0,2
Pediatrics-Endocrinology,Young,Ch,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,3,5,50,0,0,1
NO DATA,Old,Ch,Yes,diabeticsmellitus,Female,Up,AfricanAmerican,NO,10,19,72,0,0,5
InternalMedicine,Young,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,1,6,48,0,2,7
Endocrinology,Adult,Ch,Yes,diabeticsmellitus,Male,Down,AfricanAmerican,NO,3,15,46,0,0,9
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Male,Down,AfricanAmerican,NO,2,2,48,0,0,2
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Male,No,Caucasian,NO,3,20,53,0,0,9
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,2,5,52,0,0,2
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Male,Steady,Other,NO,3,5,50,0,0,2
Family/GeneralPractice,Old,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,1,4,44,0,0,6
Cardiology,Old,No,No,diabeticsmellitus,Male,No,AfricanAmerican,NO,1,19,52,0,0,9
Anesthesiology-Pediatric,Young,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,1,9,43,0,0,3
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,2,14,60,0,0,2
Pediatrics-CriticalCare,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,3,9,21,0,0,3
InternalMedicine,Old,Ch,Yes,diabeticsmellitus,Male,Down,Caucasian,NO,3,13,22,0,0,9
Endocrinology,Adult,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,NO,3,17,77,0,0,7
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Female,Up,AfricanAmerican,NO,6,17,73,0,0,4
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,2,8,51,0,0,4
InternalMedicine,Old,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,8,23,97,0,0,9
Family/GeneralPractice,Adult,No,Yes,diabeticsmellitus,Male,Steady,AfricanAmerican,NO,3,11,65,0,0,6
Gastroenterology,Adult,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,10,27,61,0,0,9
Family/GeneralPractice,Adult,Ch,Yes,diabeticsmellitus,Male,Down,Caucasian,NO,4,21,79,0,0,9
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Female,Up,Caucasian,NO,3,9,64,0,0,6
Family/GeneralPractice,Adult,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,6,18,79,0,0,9
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Up,AfricanAmerican,NO,4,17,76,0,0,7
InternalMedicine,Adult,Ch,Yes,diabeticsmellitus,Female,Up,AfricanAmerican,NO,5,17,79,0,0,5
Surgery-General,Old,Ch,Yes,diabeticsmellitus,Female,No,AfricanAmerican,NO,4,12,31,0,0,5
InternalMedicine,Adult,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,2,6,50,0,0,4
NO DATA,Adult,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,3,11,51,0,2,9
Family/GeneralPractice,Old,Ch,Yes,diabeticsmellitus,Female,Down,Caucasian,NO,3,5,63,0,0,4
Pulmonology,Old,Ch,Yes,diabeticsmellitus,Male,Down,Caucasian,NO,10,15,53,0,0,8
Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,2,13,78,0,0,4
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,AfricanAmerican,NO,2,3,10,0,0,2
Pediatrics-CriticalCare,Young,No,Yes,diabeticsmellitus,Male,Steady,Caucasian,NO,4,9,61,0,0,3
InternalMedicine,Old,No,No,diabeticsmellitus,Female,No,Caucasian,NO,8,18,36,0,1,9
Pediatrics-Endocrinology,Young,No,Yes,diabeticsmellitus,Female,Steady,Caucasian,NO,3,8,47,0,0,2
NO DATA,Adult,Ch,Yes,diabeticsmellitus,Female,Down,AfricanAmerican,NO,1,8,57,0,0,6
NO DATA,Adult,No,Yes,diabeticsmellitus,Male,Steady,AfricanAmerican,NO,8,28,61,0,2,5
;
run;

						/*DATA VISUALIZATIONS*/
	/* 1. By Gender */
title'Distribution of Diabetics patient by Gender ';
Proc SGPLOT data=MyProject;
vbar gender/  stat=mean
			group=readmitted groupdisplay=stack
			 barwidth=0.5
           categoryorder= respdesc
           ;
where gender='Male' or gender='Female';
run;

/* 2. By Race */
title'Distribution of Diabetics patient by RACE';
Proc SGPLOT data=MyProject;
vbar race/  stat=mean
			group=readmitted groupdisplay=stack
			 barwidth=0.5
           categoryorder= respdesc
           ;
run;


/* 3. By Age group */
title'Distribution of Diabetics patient by Age';
Proc SGPLOT data=MyProject;
vbar age/ stat=mean
			group=readmitted groupdisplay=stack
			barwidth=0.5
           categoryorder= respdesc
           ;
run;

/* 4. By Number of Days Patient Spent in Hospital*/
title'Distribution of Number of Days Patient Spent in Hospital';
Proc SGPLOT data=MyProject;
vbar timeinhospital/ stat=mean
             group=readmitted groupdisplay=stack
			barwidth=0.5

          ;
run;

/* 5. By Diabetes Med in Hospital*/
title'Distribution of Diabetes Med in Hospital';
Proc SGPLOT data=MyProject;
vbar diabetesMed/ stat=mean
             group=readmitted groupdisplay=stack
			barwidth=0.5

          ;
run;


/* 6. By Readmission in Hospital*/
title'Distribution of Readmitted in Hospital';
Proc SGPLOT data=MyProject;
vbar readmitted/ stat=mean
             groupdisplay=stack
			barwidth=0.5

          ;
run;
