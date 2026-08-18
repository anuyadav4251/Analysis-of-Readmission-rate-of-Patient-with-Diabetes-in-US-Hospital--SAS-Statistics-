/* Adapted from FinalCode.sas (lines 757-762) -- the author's final
   PROC LOGISTIC model (readmitted on dischargedispositionid,
   numberoutpatient, numberinpatient, nummedications, and the three
   author-recoded predictors age10/diag10/A1Cresult10 -- the survivors of
   the author's own VIF-driven backward elimination at lines 580-720).
   Loads a 150-row sample built from the repo's own "Diabetics Patient
   Readmission Data.csv" (public UCI diabetes readmission dataset), with
   age10/diag10/A1Cresult10 pre-computed using the author's own recode
   rules (age bucketed 0/1/2 for Young/Adult/Old, diag10=1 for
   diabeticsmellitus, A1Cresult10 per the author's None/Norm/>7/>8 -> 0/1/2/4
   mapping) so the model statement itself needs no changes. */

data MyProject;
  infile datalines dsd dlm=',' missover;
  length readmitted $20;
  input dischargedispositionid numberoutpatient numberinpatient nummedications
        age10 diag10 A1Cresult10 readmitted $;
  datalines;
1,0,0,13,2,1,0,YES
1,0,0,11,1,1,0,YES
1,0,0,12,2,1,0,YES
25,0,0,18,1,1,4,YES
25,0,0,5,0,1,4,YES
6,0,0,23,1,1,0,YES
25,0,1,15,1,1,0,YES
1,0,0,3,1,1,2,YES
1,0,2,7,2,1,0,YES
1,0,0,32,1,1,0,YES
1,0,2,4,2,1,0,YES
1,0,0,11,0,1,0,YES
3,0,0,3,2,1,0,YES
1,0,0,12,1,1,0,YES
1,0,0,15,2,1,2,YES
1,0,2,17,1,1,0,YES
1,0,7,23,1,1,2,YES
6,0,0,18,2,1,4,YES
1,0,0,8,1,1,0,YES
1,0,0,7,2,1,0,YES
6,0,1,27,1,1,0,YES
1,0,0,5,0,1,4,YES
3,0,0,19,2,1,0,YES
6,0,0,14,2,1,0,YES
1,0,0,7,1,1,4,YES
6,0,0,17,2,1,0,YES
6,0,0,32,1,1,1,YES
5,0,0,18,1,1,0,YES
1,0,0,12,1,1,0,YES
1,2,2,14,1,1,0,YES
6,2,0,15,2,1,0,YES
1,0,2,13,2,1,0,YES
1,0,0,28,2,1,0,YES
1,0,0,7,2,1,0,YES
5,0,1,25,2,1,0,YES
1,0,0,8,1,1,0,YES
3,0,1,20,2,1,0,YES
5,0,0,26,2,1,0,YES
1,0,0,22,2,1,2,YES
6,0,1,9,2,1,0,YES
5,0,0,28,1,1,0,YES
5,0,2,12,1,1,0,YES
6,0,0,7,2,1,0,YES
1,0,0,4,1,1,0,YES
1,0,1,25,1,1,0,YES
1,0,0,28,1,1,0,YES
6,0,1,18,1,1,0,YES
3,1,2,19,2,1,0,YES
1,0,3,23,2,1,0,YES
1,0,1,17,1,1,4,YES
1,0,0,28,1,1,4,YES
1,0,0,18,1,1,4,YES
6,1,0,18,2,1,0,YES
1,0,0,21,1,1,0,YES
6,0,2,32,2,1,0,YES
6,1,10,20,1,1,0,YES
4,0,0,11,2,1,4,YES
6,2,0,19,2,1,0,YES
1,0,0,11,1,1,0,YES
1,0,7,14,2,1,4,YES
25,0,0,1,0,1,0,NO
1,0,0,17,1,1,0,NO
6,0,0,17,1,1,0,NO
6,0,1,19,1,1,0,NO
1,0,0,15,2,1,0,NO
3,0,0,18,2,1,0,NO
5,0,0,4,0,1,0,NO
1,0,1,17,1,1,0,NO
1,0,0,20,1,1,0,NO
1,0,0,22,1,1,0,NO
25,0,0,16,2,1,4,NO
25,0,0,22,1,1,0,NO
25,0,0,21,1,1,4,NO
1,0,0,10,1,1,0,NO
1,1,1,4,1,1,0,NO
25,0,0,11,2,1,0,NO
25,0,0,8,1,1,0,NO
1,0,1,16,1,1,0,NO
25,0,0,24,2,1,0,NO
25,0,0,12,1,1,0,NO
25,0,0,10,2,1,0,NO
1,0,0,4,1,1,4,NO
25,0,0,3,0,1,4,NO
25,0,0,4,0,1,4,NO
25,0,0,14,2,1,4,NO
1,0,0,10,2,1,0,NO
25,0,0,8,1,1,2,NO
25,0,0,19,2,1,4,NO
25,0,0,8,1,1,0,NO
25,0,0,1,0,1,4,NO
1,0,0,16,2,1,0,NO
25,0,0,2,1,1,0,NO
25,0,0,5,0,1,4,NO
25,0,0,11,1,1,4,NO
25,0,0,3,0,1,4,NO
25,0,0,11,0,1,4,NO
25,0,0,8,0,1,4,NO
25,0,0,6,1,1,0,NO
25,0,0,7,1,1,1,NO
25,0,0,5,2,1,0,NO
25,0,0,16,2,1,4,NO
25,0,0,24,2,1,0,NO
25,0,0,7,2,1,0,NO
25,0,0,8,1,1,0,NO
25,0,0,20,1,1,0,NO
25,0,0,7,1,1,4,NO
25,0,0,26,2,1,4,NO
25,0,0,12,0,1,4,NO
25,0,0,17,2,1,0,NO
1,0,0,13,0,1,0,NO
25,0,0,5,1,1,4,NO
25,0,0,14,1,1,4,NO
25,0,0,8,0,1,4,NO
25,0,0,5,0,1,4,NO
1,0,0,19,2,1,4,NO
25,0,2,6,0,1,0,NO
25,0,0,15,1,1,4,NO
25,0,0,2,1,1,0,NO
25,0,0,20,1,1,0,NO
25,0,0,5,0,1,4,NO
25,0,0,5,0,1,4,NO
25,0,0,4,2,1,4,NO
25,0,0,19,2,1,0,NO
25,0,0,9,0,1,0,NO
25,0,0,14,1,1,0,NO
25,0,0,9,0,1,4,NO
25,0,0,13,2,1,4,NO
25,0,0,17,1,1,4,NO
1,0,0,17,1,1,0,NO
25,0,0,8,0,1,0,NO
25,0,0,23,2,1,4,NO
25,0,0,11,1,1,4,NO
25,0,0,27,1,1,4,NO
25,0,0,21,1,1,4,NO
1,0,0,9,1,1,0,NO
25,0,0,18,1,1,4,NO
25,0,0,17,1,1,4,NO
25,0,0,17,1,1,1,NO
25,0,0,12,2,1,0,NO
25,0,0,6,1,1,0,NO
1,0,2,11,1,1,0,NO
25,0,0,5,2,1,0,NO
25,0,0,15,2,1,2,NO
25,0,0,13,0,1,4,NO
25,0,0,3,0,1,0,NO
25,0,0,9,0,1,0,NO
25,0,1,18,2,1,0,NO
25,0,0,8,0,1,0,NO
1,0,0,8,1,1,0,NO
6,0,2,28,1,1,0,NO
;
run;

proc logistic data=MyProject;
model readmitted= dischargedispositionid  
					numberoutpatient  numberinpatient  
					 nummedications  age10 diag10 A1Cresult10 ;
title 'diabetic Predictors-Logistic Linearity of Logit';
run;


proc logistic data=MyProject descending;
model readmitted= dischargedispositionid  
				   numberinpatient  
				  nummedications  age10 diag10 A1Cresult10  /rsquare; /*This is how you generate a Lemeshow-Hosmer GOF test,
											this is not necessarily appropriate for the data but shown for exposure */
run;
