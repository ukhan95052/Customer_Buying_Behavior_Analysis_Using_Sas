/* sample rows standing in for khanproj.project1 (the original library lives on the author's desktop) */
libname khanproj ".";
data khanproj.project1;
 input PURCHASE SEX $ MARITAL AMOUNT INCOME HOMEVAL AGE EDLEVEL RACE JOB;
 datalines;
0 female 0 0 4000 90000 25 2 1 1
0 male 1 0 6000 120000 31 3 2 2
0 female 1 0 7000 150000 45 4 1 3
0 male 0 0 5000 80000 38 1 3 2
0 female 1 0 8000 170000 52 3 2 1
0 male 0 0 3000 60000 29 2 1 3
1 female 1 700 9000 200000 41 4 1 2
1 male 1 1200 11000 240000 47 4 2 1
1 female 0 300 6500 110000 33 3 3 3
1 male 0 900 7500 130000 36 2 1 2
1 female 1 1500 12000 260000 55 4 2 1
1 male 1 600 8500 180000 43 3 1 3
;
run;

PROC CONTENTS DATA = khanproj.project1;
RUN;

* Separating the femaleonly;
PROC SQL; 
CREATE table femaleonly  AS
select * from khanproj.project1 where SEX='female';
quit;

* Separating the maleonly ;
PROC SQL; 
CREATE table maleonly AS
select * from khanproj.project1 where SEX='male';
quit;

* Separating the nomarriedbuyer;
PROC SQL; 
CREATE table nomarriedbuyer AS
select * from khanproj.project1 where marital=0 AND PURCHASE=1;
quit;

* Separating the buyer ;
PROC SQL; 
CREATE table buyer AS
select * from khanproj.project1 where Purchase=1;
quit;

* Separating buyer  males;
PROC SQL;
CREATE table buyermale AS
select * from buyer where SEX = 'male';
quit;

PROC UNIVARIATE DATA = buyermale;
 VAR INCOME;
RUN;

proc FREQ data = buyermale ;
tables JOB RACE ;
run;

proc FREQ data = khanproj.project1;
tables race; 
by PURCHASE;
run;
