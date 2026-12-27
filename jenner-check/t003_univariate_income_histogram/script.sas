/* sample rows standing in for khanproj.marriedbuyer (the original library lives on the author's desktop) */
libname khanproj ".";
data khanproj.marriedbuyer;
 input PURCHASE MARITAL AMOUNT INCOME EDLEVEL RACE;
 datalines;
1 1 700 9000 4 1
1 1 1200 11000 4 2
1 1 300 6500 3 3
1 1 900 7500 2 1
1 1 1500 12000 4 2
1 1 800 10000 3 1
1 1 650 8200 2 2
1 1 1100 9800 4 3
;
run;

proc univariate data = khanproj.marriedbuyer noprint;
histogram INCOME
/ 
normal ( 
   mu = est
   sigma = est
   color = blue
   w = 2.5 
)
barlabel = percent
midpoints = 6000 to 12000 by 4000;
run;

PROC UNIVARIATE DATA = khanproj.marriedbuyer;
 VAR INCOME;
RUN;
