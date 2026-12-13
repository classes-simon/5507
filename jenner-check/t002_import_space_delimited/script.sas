* import-space-delimited.sas
  written by Steve Simon
  2019-07-01;

********* ********* ********* ********* *********;
* A simple program to import a space delimited
  file into SAS;

libname module01 ".";

data module01.space_delimited;
  infile datalines delimiter=" ";
  input x y z;
datalines;
4 8 40
8 16 80
12 24 120
16 32 160
24 48 240
;
run;

proc print
    data=module01.space_delimited(obs=2);
  title1 "First two rows of data";
run;
