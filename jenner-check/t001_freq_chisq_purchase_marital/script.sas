/* sample rows standing in for khanproj.marriedbuyer (the original library lives on the author's desktop) */
libname khanproj ".";
data khanproj.marriedbuyer;
 input PURCHASE MARITAL AMOUNT INCOME EDLEVEL RACE;
 datalines;
1 1 700 9000 4 1
1 1 1200 11000 4 2
1 0 300 6500 3 3
1 0 900 7500 2 1
0 1 0 7000 4 1
0 0 0 4000 2 2
0 1 0 8000 3 2
0 0 0 5000 1 3
1 1 1500 12000 4 2
0 0 0 3000 2 1
;
run;

* martial_status variable against purchase (y/m) variable; 

proc freq data = khanproj.marriedbuyer;
tables PURCHASE*MARITAL
/chisq 
;
run;
