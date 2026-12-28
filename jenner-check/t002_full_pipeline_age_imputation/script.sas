/* Titanic data set from Kaggle, but this is supervised learning prediction. */

/* original challenge data here

https://www.kaggle.com/c/titanic/data

*/

/* 
sibsp Number of Siblings/Spouses Aboard
parch Number of Parents/Children Aboard

*/

data work.titanic1;
infile datalines dsd truncover;
input PassengerId Survived Pclass Name :$80. Sex :$6. Age SibSp Parch Ticket :$20. Fare Cabin :$15. Embarked :$1.;
datalines;
11,1,3,"Sandstrom, Miss. Marguerite Rut",female,4,1,1,PP 9549,16.7,G6,S
29,1,3,"O'Dwyer, Miss. Ellen ""Nellie""",female,,0,0,330959,7.8792,,Q
32,1,1,"Spencer, Mrs. William Augustus (Marie Eugenie)",female,,1,0,PC 17569,146.5208,B78,C
36,0,1,"Holverson, Mr. Alexander Oskar",male,42,1,0,113789,52,,S
46,0,3,"Rogers, Mr. William John",male,,0,0,S.C./A.4. 23567,8.05,,S
50,0,3,"Arnold-Franchi, Mrs. Josef (Josefine Franchi)",female,18,1,0,349237,17.8,,S
66,1,3,"Moubarek, Master. Gerios",male,,1,1,2661,15.2458,,C
82,1,3,"Sheerlinck, Mr. Jan Baptist",male,29,0,0,345779,9.5,,S
90,0,3,"Celotti, Mr. Francesco",male,24,0,0,343275,8.05,,S
102,0,3,"Petroff, Mr. Pastcho (""Pentcho"")",male,,0,0,349215,7.8958,,S
107,1,3,"Salkjelsvik, Miss. Anna Kristine",female,21,0,0,343120,7.65,,S
117,0,3,"Connors, Mr. Patrick",male,70.5,0,0,370369,7.75,,Q
127,0,3,"McMahon, Mr. Martin",male,,0,0,370372,7.75,,Q
138,0,1,"Futrelle, Mr. Jacques Heath",male,37,1,0,113803,53.1,C123,S
144,0,3,"Burke, Mr. Jeremiah",male,19,0,0,365222,6.75,,Q
147,1,3,"Andersson, Mr. August Edvard (""Wennerstrom"")",male,27,0,0,350043,7.7958,,S
150,0,2,"Byles, Rev. Thomas Roussel Davids",male,42,0,0,244310,13,,S
173,1,3,"Johnson, Miss. Eleanor Ileen",female,1,1,1,347742,11.1333,,S
176,0,3,"Klasen, Mr. Klas Albin",male,18,1,1,350404,7.8542,,S
182,0,2,"Pernot, Mr. Rene",male,,0,0,SC/PARIS 2131,15.05,,C
229,0,2,"Fahlstrom, Mr. Arne Jonas",male,18,0,0,236171,13,,S
241,0,3,"Zabour, Miss. Thamine",female,,1,0,2665,14.4542,,C
245,0,3,"Attalah, Mr. Sleiman",male,30,0,0,2694,7.225,,C
258,1,1,"Cherry, Miss. Gladys",female,30,0,0,110152,86.5,B77,S
263,0,1,"Taussig, Mr. Emil",male,52,1,1,110413,79.65,E67,S
271,0,1,"Cairns, Mr. Alexander",male,,0,0,113798,31,,S
274,0,1,"Natsch, Mr. Charles H",male,37,0,1,PC 17596,29.7,C118,C
283,0,3,"de Pelsmaeker, Mr. Alfons",male,16,0,0,345778,9.5,,S
290,1,3,"Connolly, Miss. Kate",female,22,0,0,370373,7.75,,Q
299,1,1,"Saalfeld, Mr. Adolphe",male,,0,0,19988,30.5,C106,S
309,0,2,"Abelson, Mr. Samuel",male,30,1,0,P/PP 3381,24,,C
310,1,1,"Francatelli, Miss. Laura Mabel",female,30,0,0,PC 17485,56.9292,E36,C
311,1,1,"Hays, Miss. Margaret Bechstein",female,24,0,0,11767,83.1583,C54,C
320,1,1,"Spedden, Mrs. Frederic Oakley (Margaretta Corning Stone)",female,40,1,1,16966,134.5,E34,C
337,0,1,"Pears, Mr. Thomas Clinton",male,29,1,0,113776,66.6,C2,S
346,1,2,"Brown, Miss. Amelia ""Mildred""",female,24,0,0,248733,13,F33,S
352,0,1,"Williams-Lambert, Mr. Fletcher Fellows",male,,0,0,113510,35,C128,S
359,1,3,"McGovern, Miss. Mary",female,,0,0,330931,7.8792,,Q
363,0,3,"Barbara, Mrs. (Catherine David)",female,45,0,1,2691,14.4542,,C
367,1,1,"Warren, Mrs. Frank Manley (Anna Sophia Atkinson)",female,60,1,0,110813,75.25,D37,C
386,0,2,"Davies, Mr. Charles Henry",male,18,0,0,S.O.C. 14879,73.5,,S
388,1,2,"Buss, Miss. Kate",female,36,0,0,27849,13,,S
403,0,3,"Jussila, Miss. Mari Aina",female,21,1,0,4137,9.825,,S
404,0,3,"Hakkarainen, Mr. Pekka Pietari",male,28,1,0,STON/O2. 3101279,15.85,,S
406,0,2,"Gale, Mr. Shadrach",male,34,1,0,28664,21,,S
416,0,3,"Meek, Mrs. Thomas (Annie Louise Rowley)",female,,0,0,343095,8.05,,S
424,0,3,"Danbom, Mrs. Ernst Gilbert (Anna Sigrid Maria Brogren)",female,28,1,1,347080,14.4,,S
426,0,3,"Wiseman, Mr. Phillippe",male,,0,0,A/4. 34244,7.25,,S
429,0,3,"Flynn, Mr. James",male,,0,0,364851,7.75,,Q
430,1,3,"Pickard, Mr. Berk (Berk Trembisky)",male,32,0,0,SOTON/O.Q. 392078,8.05,E10,S
431,1,1,"Bjornstrom-Steffansson, Mr. Mauritz Hakan",male,28,0,0,110564,26.55,C52,S
435,0,1,"Silvey, Mr. William Baird",male,50,1,0,13507,55.9,E44,S
440,0,2,"Kvillner, Mr. Johan Henrik Johannesson",male,31,0,0,C.A. 18723,10.5,,S
453,0,1,"Foreman, Mr. Benjamin Laventall",male,30,0,0,113051,27.75,C111,C
454,1,1,"Goldenberg, Mr. Samuel L",male,49,1,0,17453,89.1042,C92,C
457,0,1,"Millet, Mr. Francis Davis",male,65,0,0,13509,26.55,E38,S
467,0,2,"Campbell, Mr. William",male,,0,0,239853,0,,S
469,0,3,"Scanlan, Mr. James",male,,0,0,36209,7.725,,Q
471,0,3,"Keefe, Mr. Arthur",male,,0,0,323592,7.25,,S
474,1,2,"Jerwan, Mrs. Amin S (Marie Marthe Thuillard)",female,23,0,0,SC/AH Basle 541,13.7917,D,C
478,0,3,"Braund, Mr. Lewis Richard",male,29,1,0,3460,7.0458,,S
480,1,3,"Hirvonen, Miss. Hildur E",female,2,0,1,3101298,12.2875,,S
488,0,1,"Kent, Mr. Edward Austin",male,58,0,0,11771,29.7,B37,C
490,1,3,"Coutts, Master. Eden Leslie ""Neville""",male,9,1,1,C.A. 37671,15.9,,S
508,1,1,"Bradley, Mr. George (""George Arthur Brayton"")",male,,0,0,111427,26.55,,S
527,1,2,"Ridsdale, Miss. Lucy",female,50,0,0,W./C. 14258,10.5,,S
538,1,1,"LeRoy, Miss. Bertha",female,30,0,0,PC 17761,106.425,,C
570,1,3,"Jonsson, Mr. Carl",male,32,0,0,350417,7.8542,,S
588,1,1,"Frolicher-Stehli, Mr. Maxmillian",male,60,1,1,13567,79.2,B41,C
599,0,3,"Boulos, Mr. Hanna",male,,0,0,2664,7.225,,C
617,0,3,"Danbom, Mr. Ernst Gilbert",male,34,1,1,347080,14.4,,S
626,0,1,"Sutton, Mr. Frederick",male,61,0,0,36963,32.3208,D50,S
630,0,3,"O'Connell, Mr. Patrick D",male,,0,0,334912,7.7333,,Q
633,1,1,"Stahelin-Maeglin, Dr. Max",male,32,0,0,13214,30.5,B50,C
653,0,3,"Kalvik, Mr. Johannes Halvorsen",male,21,0,0,8475,8.4333,,S
655,0,3,"Hegarty, Miss. Hanora ""Nora""",female,18,0,0,365226,6.75,,Q
672,0,1,"Davidson, Mr. Thornton",male,31,1,0,F.C. 12750,52,B71,S
683,0,3,"Olsvigen, Mr. Thor Anderson",male,20,0,0,6563,9.225,,S
697,0,3,"Kelly, Mr. James",male,44,0,0,363592,8.05,,S
709,1,1,"Cleaver, Miss. Alice",female,22,0,0,113781,151.55,,S
719,0,3,"McEvoy, Mr. Michael",male,,0,0,36568,15.5,,Q
723,0,2,"Gillespie, Mr. William Henry",male,34,0,0,12233,13,,S
735,0,2,"Troupiansky, Mr. Moses Aaron",male,23,0,0,233639,13,,S
738,1,1,"Lesurer, Mr. Gustave J",male,35,0,0,PC 17755,512.3292,B101,C
739,0,3,"Ivanoff, Mr. Kanio",male,,0,0,349201,7.8958,,S
748,1,2,"Sinkkonen, Miss. Anna",female,30,0,0,250648,13,,S
774,0,3,"Elias, Mr. Dibo",male,,0,0,2674,7.225,,C
786,0,3,"Harmer, Mr. Abraham (David Lishin)",male,25,0,0,374887,7.25,,S
790,0,1,"Guggenheim, Mr. Benjamin",male,46,0,0,PC 17593,79.2,B82 B84,C
805,1,3,"Hedman, Mr. Oskar Arvid",male,27,0,0,347089,6.975,,S
806,0,3,"Johansson, Mr. Karl Johan",male,31,0,0,347063,7.775,,S
824,1,3,"Moor, Mrs. (Beila)",female,27,0,1,392096,12.475,E121,S
829,1,3,"McCormack, Mr. Thomas Joseph",male,,0,0,367228,7.75,,Q
832,1,2,"Richards, Master. George Sibley",male,0.83,1,1,29106,18.75,,S
833,0,3,"Saad, Mr. Amin",male,,0,0,2671,7.2292,,C
846,0,3,"Abbing, Mr. Anthony",male,42,0,0,C.A. 5547,7.55,,S
849,0,2,"Harper, Rev. John",male,28,0,1,248727,33,,S
850,1,1,"Goldenberg, Mrs. Samuel L (Edwiga Grabowska)",female,,1,0,17453,89.1042,C92,C
879,0,3,"Laleff, Mr. Kristo",male,,0,0,349217,7.8958,,S
881,1,2,"Shelley, Mrs. William (Imanita Parrish Hall)",female,25,0,1,230433,26,,S
;
run;
proc print data=titanic1;
run;





/* If propTrain + propValid = 1, then no observation is assigned to testing */
%let propTrain = 0.6;         /* proportion of trainging data */
%let propValid = 0.3;         /* proportion of validation data */
%let propTest = %sysevalf(1 - &propTrain - &propValid); /* remaining are used for testing */
 
/* Randomly assign each observation to a role; _ROLE_ is indicator variable */
data RandOut;
   array p[2] _temporary_ (&propTrain, &propValid);
   array labels[3] $ _temporary_ ("Train", "Validate", "Test");
   set titanic1;
   call streaminit(123);         /* set random number seed */
   /* RAND("table") returns 1, 2, or 3 with specified probabilities */
   _k = rand("Table", of p[*]); 
   _ROLE_ = labels[_k];          /* use _ROLE_ = _k if you prefer numerical categories */
   drop _k;
run;
 
proc freq data=RandOut order=freq;
   tables _ROLE_ / nocum;
run;

/*proc print data=RandOut;
run;*/




/*create new tables*/
data train;
set RandOut (where=(_ROLE_ = 'Train'));
run;
/*proc print data=train;
run;
*/


data validate;
set RandOut (where=(_ROLE_ = 'Validate'));
run;

data test;
set RandOut (where=(_ROLE_ = 'Test'));
run;



/* Checking the frequency of the Target Variable Survived of the Train set */ 
proc freq data=work.train; table Survived; 
run;



proc logistic data=train;
class Embarked Parch Pclass Sex SibSp Survived;
model Survived(event='1') = Age Fare Embarked Parch Pclass Sex SibSp /
selection=stepwise expb stb lackfit;
output out = temp p=new;
store titanic_logistic_step;
run;



proc logistic data=train;
class Embarked Parch Pclass Sex SibSp Survived;
model Survived(event='1') = Age Fare Embarked Parch Pclass Sex SibSp /
selection=forward expb stb lackfit;
output out = temp p=new;
store titanic_logistic_forw;
run;



proc logistic data=train;
class Embarked Parch Pclass Sex SibSp Survived;
model Survived(event='1') = Age Fare Embarked Parch Pclass Sex SibSp /
selection=backward expb stb lackfit;
output out = temp p=new;
store titanic_logistic_back;
run;


/* 
based on the original dataset sex, pclass, and age are the only predictors 
that are suggested to be kept using forward, backward, and stepwise selection.
*/



/* Testing with model titanic_logistic_step */
proc plm source=titanic_logistic_step;
score data=validate out=validate1_scored predicted=p / ilink;
run;


data validate1_scored;
set validate1_scored;
if p > 0.5 then Survived_predict = 1;
else Survived_predict = 0;
keep PassengerId Survived Survived_predict;
run;
/*proc print data=validate1_scored;
run;*/



data validate1_scored;
set validate1_scored;
if Survived = 1 and Survived_predict = 1 then Success = 'True';
else if Survived = 0 and Survived_predict = 0 then Success = 'True';
else Success = 'Fail';
run;
proc print data=validate1_scored;
run;

proc freq data=validate1_scored order=freq;
   tables Success / nocum;
run;



/*
Our success rate is about 52%. This is no better than random guess.

*/















/* Checking the missing value and Statistics of the dataset */
proc means data=work.titanic1 N Nmiss mean std min P1 P5 P10 P25 P50 P75 P90 P95 P99 max;
run;

/*Checking for categorical variables: */
title "Frequency tables for categorical variables in the training set";
proc freq data=work.titanic1 nlevels;
tables Survived; tables Sex; tables Pclass; tables SibSp; tables Parch; tables Embarked; tables Cabin;
run;


/*
There is a 177 missing age values that their observations were removed from the regression.
This could have a huge effect on the end predictions.
I will impute the missing values by using the mean.
Based on the previous stepwise, the only significant variables were sex, age, and pclass.
pclass will most likely be a better predictor of getting the mean age as there s 3
categories vs 2 categories.

The Cabin has 687 missing values. There is no way to impute this. I had noticed the huge
amount of missing values when iporting the dataset and excluded the cabin from the 
regression.

*/



/* Pclass and Age for creating boxplot */
proc sort data=work.titanic1 out=sorted;
by Pclass descending Age;
run;
title "Box Plot for Age vs Class";
proc boxplot data=sorted;
plot Age*Pclass;
run;

/*
The wealthier passengers in the higher classes tend to be older, 
which logically makes sense. 
These average age values will be used to impute.
*/

/* Imputing Mean value for the age column */
data work.train2;
set work.train;
if age = '.' and Pclass = 1 then age = 37;
else if age = '.' and Pclass = 2 then age = 29;
else if age = '.' and Pclass = 3 then age = 24;
run;


data work.validate2;
set work.validate;
if age = '.' and Pclass = 1 then age = 37;
else if age = '.' and Pclass = 2 then age = 29;
else if age = '.' and Pclass = 3 then age = 24;
run;



proc logistic data=work.train2;
class Embarked Parch Pclass Sex SibSp Survived;
model Survived(event='1') = Age Fare Embarked Parch Pclass Sex SibSp /
selection=stepwise expb stb lackfit;
output out = temp p=new;
store titanic_logistic_step2;
run;



proc logistic data=work.train2;
class Embarked Parch Pclass Sex SibSp Survived;
model Survived(event='1') = Age Fare Embarked Parch Pclass Sex SibSp /
selection=forward expb stb lackfit;
output out = temp p=new;
store titanic_logistic_forw2;
run;



proc logistic data=work.train2;
class Embarked Parch Pclass Sex SibSp Survived;
model Survived(event='1') = Age Fare Embarked Parch Pclass Sex SibSp /
selection=backward expb stb lackfit;
output out = temp p=new;
store titanic_logistic_back2;
run;



/* 
Nothing changed; sex, pclass, and age are the only predictors 
that are suggested to be kept using forward, backward, and stepwise selection.
*/




/* Testing with model titanic_logistic_step2 */
proc plm source=titanic_logistic_step2;
score data=validate2 out=validate2_scored predicted=p / ilink;
run;


data validate2_scored;
set validate2_scored;
if p > 0.5 then Survived_predict = 1;
else Survived_predict = 0;
keep PassengerId Survived Survived_predict;
run;
/*proc print data=validate2_scored;
run;*/



data validate2_scored;
set validate2_scored;
if Survived = 1 and Survived_predict = 1 then Success = 'True';
else if Survived = 0 and Survived_predict = 0 then Success = 'True';
else Success = 'Fail';
run;
proc print data=validate2_scored;
run;

proc freq data=validate2_scored order=freq;
   tables Success / nocum;
run;



/*
Our success rate is about 78%. This is a lot better. With the
imputing of age we have raised the accuracy of the validation set to about
3/4 accuracy.

*/





/* Testing with model titanic_logistic_step2 using the test set*/
proc plm source=titanic_logistic_step2;
score data=test out=test_scored predicted=p / ilink;
run;


data test_scored;
set test_scored;
if p > 0.5 then Survived_predict = 1;
else Survived_predict = 0;
keep PassengerId Survived Survived_predict;
run;




data test_scored;
set test_scored;
if Survived = 1 and Survived_predict = 1 then Success = 'True';
else if Survived = 0 and Survived_predict = 0 then Success = 'True';
else Success = 'Fail';
run;
proc print data=test_scored;
run;

proc freq data=test_scored order=freq;
   tables Success / nocum;
run;

/* The test set is about the same accuracy as the validation set for
the age imputed model.




/* Exporting the output into csv file */
/*proc export data=test_scored
file="C:/dev/projects/sas/pracdata/Result.csv" replace;
run;

*/



