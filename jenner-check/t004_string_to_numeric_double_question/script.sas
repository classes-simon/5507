* import-string-to-numeric.sas
  written by Steve Simon
  2019-07-03;

* Import data and convert a string to missing;
options papersize=(8in 4in) nonumber nodate;

libname module01 ".";

********* ********* ********* *********
Instead use the data step because on 
the input statement, you can designate
x as string, y and z as numeric. Since
some of the values for z may not look
numeric, warn SAS so that SAS doesn't
go bonkers with flags and warnings.

You do this with a double question mark.

Also, since the data starts with
variable names, you have to tell SAS to
skip the first line and start reading
at the second line. This is what the
firstobs=2 option does.
********* ********* ********* *********;

data module01.string_to_numeric;
  infile datalines delimiter=" " firstobs=2;
  input
    x $
    y 
    z ??;
datalines;
name x y
Alpha 4 8
Bravo 8 NA
Charlie 12 24
Delta 16 32
Echo 24 48
;
run;

proc print
    data=module01.string_to_numeric(obs=3);
  title1 "First three rows of data";
run;

********* ********* ********* *********;