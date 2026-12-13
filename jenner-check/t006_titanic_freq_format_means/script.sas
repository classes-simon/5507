* lecture-example-code-04.sas (steps 3 to 15)
  written by Steve Simon
  October 22, 2018;

options papersize=(8in 4in) nodate;

libname intro ".";

data intro.titanic;
  infile datalines dlm='09'x dsd truncover;
  length Name $60 PClass $3 Age $4 Sex $6;
  input Name PClass Age Sex Survived;
datalines;
"Allen, Miss Elisabeth Walton"	1st	29	female	1
"Brady, Mr John Bertram"	1st	41	male	0
"Colley, Mr Edward Pomeroy"	1st	NA	male	0
"Fortune, Miss Alice Elizabeth"	1st	24	female	1
"Harris, Mrs Henry Birkhardt (Irene Wallach)"	1st	36	female	1
"Lingrey, Mr Edward"	1st	NA	male	0
"Payne, Mr Vivian Ponsonby"	1st	22	male	0
"Simonius-Blumer, Col Alfons"	1st	56	male	1
"Thorne, Mr George (alias of: Mr George Rosenshine)"	1st	46	male	0
"Daniels, Ms Sarah"	1st	NA	female	1
"Baimbrigge, Mr Charles R"	2nd	23	male	0
"Carter, Mrs Ernest Courtenay (Lillian Hughes)"	2nd	44	female	0
"Drew, Mrs James Vivian (Lulu Thorne Christian)"	2nd	34	female	1
"Harris, Mr George"	2nd	30	male	1
"Jerwan, Mrs Amin S (Marie Thuillard)"	2nd	23	female	1
"Matthews, Mr William John"	2nd	30	male	0
"Pengelly, Mr Frederick"	2nd	20	male	0
"Sobey, Mr Hayden"	2nd	25	male	0
"Wilkinson, Mrs Elizabeth Anne"	2nd	NA	female	1
"Andersson, Miss Ellis Anna Maria"	3rd	2	female	0
"Baclini, Mrs Solomon (Latifa)"	3rd	NA	female	1
"Buckley, Miss Katherine"	3rd	20	female	0
"Conlin, Mr Thomas Henry"	3rd	31	male	0
"Davison, Mrs Thomas Henry (Mary Finck)"	3rd	NA	female	1
"Elias, Mr Joseph"	3rd	NA	male	0
"Goodwin, Mrs Frederick (Augusta)"	3rd	43	female	0
"Heikkinen, Miss Laina"	3rd	26	female	1
"Johansson, Oscar L"	3rd	26	male	1
"Kennedy, Mr John"	3rd	24	male	0
"Lefebre, Miss Mathilde"	3rd	NA	female	0
"Mannion, Miss Margareth"	3rd	NA	female	1
"Mocklare, Miss Helen Mary"	3rd	NA	female	1
"Nancarrow, Mr William Henry"	3rd	NA	male	0
"Olsen, Mr Ole M"	3rd	NA	male	0
"Pekoniemi, Mr Edvard"	3rd	NA	male	1
"Robins, Mrs Alexander A"	3rd	NA	female	0
"Sandstrom, Miss Beatrice Irene"	3rd	1.5	female	0
"Somerton, Mr Francis William"	3rd	NA	male	0
"Todoroff, Mr Lalio"	3rd	NA	male	0
"Wazli, Mr Yousif"	3rd	NA	male	0
;
run;

********* ********* ********* *********
3. First ten lines, proc print

If you look at the first few rows of
data, you will see that the import went
reasonably well. It is not always this
easy. Do take notice that age is left
justified. It is caused by a number of
"NA" codes for missing values. You 
don't see it here, but if you print a
few more observations, you can see the
"NA" values. It would have been easier
to anticipate these ahead of time, but
We'll fix things up after the fact.
********* ********* ********* *********;

proc print
    data=intro.titanic(obs=10);
  title1 " ";
run;

********* ********* ********* *********
4. Counts, proc freq

For any categorical variables, your 
first step is to get frequency counts.
********* ********* ********* *********;

proc freq
    data=intro.titanic;
  tables PClass Sex Survived;
run;

********* ********* ********* *********
5. Convert string to numeric, data step

For the one continuous variable (age)
you need to convert the code "NA" to 
the SAS missing value code, which is a
dot. The easiest way to do this is to
force the data to numeric with a simple
arithmetic equation like adding a zero.
But you get a warning message for each
occurence of NA, which can get tedious.
The input function with two question
marks avoids this issue.
********* ********* ********* *********;

data intro.titanic;
  set intro.titanic;
  age_c = input(age, ?? 8.);
run;

proc means
    n nmiss mean std min max
    data=intro.titanic;
  var age_c;
run;

********* ********* ********* *********
6. Using proc format to code categorical data

For variables like Survived which are
numbers, but the numbers represent a
particular category, you can document
this using a format statement.
********* ********* ********* *********;

proc format;
  value f_survived
    0 = "No"
	1 = "Yes";
run;

proc freq
    data=intro.titanic;
  tables Survived;
  format Survived f_survived.;
run;

********* ********* ********* *********
7. Bar charts, proc sgplot

I don't normally like bar charts, but
they do have their uses.
********* ********* ********* *********;

proc sgplot
    data=intro.titanic;
  vbar Survived;
  format Survived f_survived.;
run;

********* ********* ********* *********
8. Percentages for bar chart

Getting percentages is a bit tricky. You
have to run proc freq and output the 
results to a new data file, pct_survived.
I am using the noprint option, because
I only want the percentages for internal
use. It wouldn't have hurt anything to 
print out a bit extra, but I want to 
encourage you to limit the amount of
output that you present to a consulting
client.

Note the yaxis maxx=100 statement which
expands the upper limit of the y axis 
to 100%.
********* ********* ********* *********;

proc freq
    data=intro.titanic;
  tables Survived / noprint out=pct_survived;
run;

proc print
    data=pct_survived;
  format Survived f_survived.;
run;

proc sgplot
    data=pct_survived;
  vbar Survived / response=Percent;
  yaxis max=100;
  format Survived f_survived.;
run;

********* ********* ********* *********
9. Crosstabulation

To examine relationships among 
categorical variables use a two 
dimensional crosstabulation.
********* ********* ********* *********;

proc freq
    data=intro.titanic;
  tables Sex*Survived / nocol nopercent;
  format Survived f_survived.;
run;

********* ********* ********* *********
10. Converting a continuous variable to categorical

If you want to create categories from a
continuous variable, use a series of

  if - then - else
  
statements
********* ********* ********* *********;

data age_categories;
  set intro.titanic;
  if age_c = .
    then age_cat = "missing ";
  else if age_c < 6 
    then age_cat = "toddler ";
  else if age_c < 13
    then age_cat = "pre-teen";
  else if age_c < 21
    then age_cat = "teenager";
  else age_cat   = "adult   ";
run;

********* ********* ********* *********
11. Quality check

Always cross check your results against
the original variable.
********* ********* ********* *********;

proc sort
    data=age_categories;
  by age_cat;
run;

proc means
    min max
    data=age_categories;
  by age_cat;
  var age_c;
run;

********* ********* ********* *********
12. Controlling the display order

Notice that the order for age_cat is 
alphabetical, which is probably not
what you want. You can control the 
order by using number codes and 
formats.
********* ********* ********* *********;

data age_codes;
  set intro.titanic;
  if age_c = .
    then age_cat = 9;
  else if age_c < 6 
    then age_cat = 1;
  else if age_c < 13
    then age_cat = 2;
  else if age_c < 21
    then age_cat = 3;
  else age_cat = 4;
run;

********* ********* ********* *********
13. With number codes, use proc format

Once  you have the number codes, assign
an interpretable label using proc 
format.
********* ********* ********* *********;

proc format;
  value f_age
    1 = "toddler"
  	2 = "pre-teen"
  	3 = "teenager"
  	4 = "adult"
  	9 = "unknown";
run;

********* ********* ********* *********
14. Quality check

Here's the quality check again.
********* ********* ********* *********;

proc sort
    data=age_codes;
  by age_cat;
run;

proc means
    min max
    data=age_codes;
  by age_cat;
  var age_c;
  format age_cat f_age.;
run;

********* ********* ********* *********
15. Modifying a categorical variable

Here's another example where you 
compare First Class passengers to
Second and Third class passengers 
combined.
********* ********* ********* *********;

data first_class;
  set intro.titanic;
  if PClass = "1st"
    then first_class = "Yes";
	else first_class = "No";
run;

proc freq
    data=first_class;
  table PClass*first_class / 
    norow nocol nopercent;
run;

