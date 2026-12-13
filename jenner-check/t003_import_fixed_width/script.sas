* import-fixed-width.sas
  written by Steve Simon
  2019-07-01;

********* ********* ********* ********* *********;
* A simple program to import a fixed width
  file into SAS;

libname module01 ".";
data module01.fixed_width;
  infile datalines delimiter=",";
  input 
    x 1-2
    y 3-4
    z 5-7;
datalines;
 4 8 40
 816 80
1224120
1632160
2448240
;
run;

proc print
    data=module01.fixed_width(obs=2);
  title1 "First two rows of data";
run;

