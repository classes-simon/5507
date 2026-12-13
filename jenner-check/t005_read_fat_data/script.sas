**** comments below **** **** **** **** **** ****

  This program shows how to analyze data with 
  mostly continuous variables. It uses a dataset
  with measurements of body fat. You can measure
  body fat accurately using hydrostatic weighing,
  a complex process where you weigh someone will
  submersed in a tank of water. In addition, you
  have measures of circumference at various body
  locations. Measuring circumference is a lot 
  faster and easier. Can these easy measures
  predict body fat as measured by hydrostatic
  weighing?
  
  A brief description of this file is available
  at

www.amstat.org/publications/jse/datasets/fat.txt

  Here is the program header and an option that
  is only needed for me so that my SAS output
  will fit easily on a PowerPoint slide.

**** comments above **** **** sas code below ****;

* code-03-01-read-fat-data.sas
  written by Steve Simon
  2020-09-28;

**** sas code above **** **** **** **** **** ****;

options papersize=(8in 4in) nodate;


**** comments below **** **** **** **** **** ****

  Before you start any serious SAS programming,
  tell SAS where everything belongs
  
  The filename statement tells SAS where you 
  have placed your raw data file.                     

  The libname statement tells SAS where you want
  it to place any permanent SAS data files.
  
  You should also include an ods statement to
  store your output as a pdf file.
  
  VERY IMPORTANT! You need to turn off ODS at the 
  completion of your program or none of the 
  output gets saved.
  
**** comments above **** **** sas code below ****;


libname intro ".";

**** sas code above **** **** comments below ****

  The data statement creates a new data set. If 
  you want a permanent data set, specify a two part
  name. The part before the period is the libname
  and tells SAS where to store your file. The part
  after the period gives the name of the file. By
  default, all SAS files use the extension .sas7bdat  
  
  This data set did not have a header, a line
  at the very top of the file that lists 
  variable names. For files with a header, you
  should consider using the import procedure.

  The infile statement tells SAS where to find the
  raw data. The delimiter option tells SAS how to
  tell when one number stops and when another
  begins. In this example, spaces are delimiters.     
  
  The input statement tells SAS what the names are
  for the variables you are reading in.
  
  I'm using the variable names provided but if
  you create your own names, use brief (but 
  descriptive) name for EVERY variable in your
  data set. There's no precise rule, but names
  should be around 8 characters long. Longer 
  variable names make your typing tedious and 
  much shorter variable names makes your code 
  terse and cryptic.

  I'm a bit more terse with these variable names
  than I normally would be just to reduce the 
  amount of typing you have to do.

  You should avoid special symbols in your 
  variable names especially symbols that are 
  likely to cause confusion (the dash symbol,
  for example, which is also the symbol for 
  subtraction). You should also avoid blanks.
  These rules are pretty much universal across
  most statistical software packages.

  There are times when you'd like to have a 
  blank in your variable name and you can use
  two special symbols in SAS (and most other 
  statistical pacakges):

  * the underscore symbol (above the minus key
    on most keyboards) and
  * the dot (period).

  These symbols create some artificial spacing
  that mimics the blanks. Another approach is 
  "CamelCase" which is the mixture of upper and
  lower case within a variable name with each 
  uppercase designating the beginning of a new "word".

  The label statement provides descriptive labels
  for your variables. You can use special characters
  like parentheses, slashes, and dashes that would
  not be allowed in a variable name. The variable
  label provides you with the opportunity to give
  a more detailed description of your variable,
  including the units of measurement. The variable
  labels will appear on some of the SAS output,
  which helps you clarify what the tables and
  graphs are representing.  
  
  The run statement tells SAS that you are ready
  to go and there is nothing more to input or 
  manipulate.                                         

**** comments above **** **** sas code below ****;

data intro.fat;
  infile datalines delimiter=' ';
  input 
    case
    fat_b
    fat_s
    dens
    age
    wt
    ht
    bmi
    ffw
    neck
    chest
    abdomen
    hip
    thigh
    knee
    ankle
    biceps
    forearm
    wrist;

**** sas code above **** **** comments below ****

The label statemet is optional, but strongly
recommended. It attaches descrptive labels to
your variables. These labels are used in some 
(but not all) of the SAS output.

**** comments above **** **** sas code below ****;

  label
    case="Case number"
    fat_b="Percent body fat, Brozek's equation"
    fat_s="Percent body fat, Siri's equation"
    dens="Density"
    age="Age (yrs)"
    wt="Weight (lbs)"
    ht="Height (inches)"
    bmi="Adiposity index (kg/m^2)"
    ffw="Fat Free Weight"
    neck="Neck circumference (cm)"
    chest="Chest circumference (cm)"
    abdomen="Abdomen circumference (cm)"
    hip="Hip circumference (cm)"
    thigh="Thigh circumference (cm)"
    knee="Knee circumference (cm)"
    ankle="Ankle circumference (cm)"
    biceps="Extended biceps circumference (cm)"
    forearm="Forearm circumference (cm)"
    wrist="Wrist circumference (cm)"  
  ;
datalines;
  1      12.6    12.3  1.0708      23  154.25   67.75    23.7   134.9    36.2   93.1    85.2    94.5     59      37.3    21.9    32      27.4    17.1
  2      6.9     6.1   1.0853      22  173.25   72.25    23.4   161.3    38.5   93.6    83      98.7     58.7    37.3    23.4    30.5    28.9    18.2
  3      24.6    25.3  1.0414      22  154      66.25    24.7   116      34     95.8    87.9    99.2     59.6    38.9    24      28.8    25.2    16.6
  4      10.9    10.4  1.0751      26  184.75   72.25    24.9   164.7    37.4   101.8   86.4    101.2    60.1    37.3    22.8    32.4    29.4    18.2
  5      27.8    28.7  1.034       24  184.25   71.25    25.6   133.1    34.4   97.3    100     101.9    63.2    42.2    24      32.2    27.7    17.7
  6      20.6    20.9  1.0502      24  210.25   74.75    26.5   167      39     104.5   94.4    107.8    66      42      25.6    35.7    30.6    18.8
  7      19      19.2  1.0549      26  181      69.75    26.2   146.6    36.4   105.1   90.7    100.3    58.4    38.3    22.9    31.9    27.8    17.7
  8      12.8    12.4  1.0704      25  176      72.5     23.6   153.6    37.8   99.6    88.5    97.1     60      39.4    23.2    30.5    29      18.8
  9      5.1     4.1   1.09        25  191      74       24.6   181.3    38.1   100.9   82.5    99.9     62.9    38.3    23.8    35.9    31.1    18.2
  10     12      11.7  1.0722      23  198.25   73.5     25.8   174.4    42.1   99.6    88.6    104.1    63.1    41.7    25      35.6    30      19.2
  11     7.5     7.1   1.083       26  186.25   74.5     23.6   172.3    38.5   101.5   83.6    98.2     59.7    39.7    25.2    32.8    29.4    18.5
  12     8.5     7.8   1.0812      27  216      76       26.3   197.7    39.4   103.6   90.9    107.7    66.2    39.2    25.9    37.2    30.2    19
  13     20.5    20.8  1.0513      32  180.5    69.5     26.3   143.5    38.4   102     91.6    103.9    63.4    38.3    21.5    32.5    28.6    17.7
  14     20.8    21.2  1.0505      30  205.25   71.25    28.5   162.5    39.4   104.1   101.8   108.6    66      41.5    23.7    36.9    31.6    18.8
  15     21.7    22.1  1.0484      35  187.75   69.5     27.4   147      40.5   101.3   96.4    100.1    69      39      23.1    36.1    30.5    18.2
  16     20.5    20.9  1.0512      35  162.75   66       26.3   129.3    36.4   99.1    92.8    99.2     63.1    38.7    21.7    31.1    26.4    16.9
  17     28.1    29    1.0333      34  195.75   71       27.3   140.8    38.9   101.9   96.4    105.2    64.8    40.8    23.1    36.2    30.8    17.3
  18     22.4    22.9  1.0468      32  209.25   71       29.2   162.5    42.1   107.6   97.5    107      66.9    40      24.4    38.2    31.6    19.3
  19     16.1    16    1.0622      28  183.75   67.75    28.2   154.3    38     106.8   89.6    102.4    64.2    38.7    22.9    37.2    30.5    18.5
  20     16.5    16.5  1.061       33  211.75   73.5     27.6   176.8    40     106.2   100.5   109      65.8    40.6    24      37.1    30.1    18.2
  21     19      19.1  1.0551      28  179      68       27.3   145.1    39.1   103.3   95.9    104.9    63.5    38      22.1    32.5    30.3    18.4
  22     15.3    15.2  1.064       28  200.5    69.75    29.1   169.8    41.3   111.4   98.8    104.8    63.4    40.6    24.6    33      32.8    19.9
  23     15.7    15.6  1.0631      31  140.25   68.25    21.2   118.2    33.9   86      76.4    94.6     57.4    35.3    22.2    27.9    25.9    16.7
  24     17.6    17.7  1.0584      32  148.75   70       21.4   122.6    35.5   86.7    80      93.4     54.9    36.2    22.1    29.8    26.7    17.1
  25     14.2    14    1.0668      28  151.25   67.75    23.2   129.8    34.5   90.2    76.3    95.8     58.4    35.5    22.9    31.1    28      17.6
  26     4.6     3.7   1.0911      27  159.25   71.5     21.9   151.9    35.7   89.6    79.7    96.5     55      36.7    22.5    29.9    28.2    17.7
  27     8.5     7.9   1.0811      34  131.5    67.5     20.3   120.3    36.2   88.6    74.6    85.3     51.7    34.7    21.4    28.7    27      16.5
  28     22.4    22.9  1.0468      31  148      67.5     22.9   114.9    38.8   97.4    88.7    94.7     57.5    36      21      29.2    26.6    17
  29     4.7     3.7   1.091       27  133.25   64.75    22.4   127      36.4   93.5    73.9    88.5     50.1    34.5    21.3    30.5    27.9    17.2
  42     31.7    32.9  1.025       44  205      29.5     29.9   140.1    36.6   106     104.3   115.5    70.6    42.5    23.7    33.6    28.7    17.4
;
run;

**** sas code above **** **** comments below ****

  It's always a good idea to print out a small 
  piece of your data to make sure everything
  is okay.
  
  The data option tells SAS what data set you
  want to print. If you omit this, SAS will
  print the most recently created data set.
  
  The obs=10 option limits the number of rows 
  printed to the first 10. For large data sets,
  you should always take advantage of this 
  option.
  
  The var statement limits the variables that
  you print to those that you specify. Again,
  
  The title statement tells SAS to provide
  a descriptive title at the top of the page
  of output.
  
  The run statement says you're done with the
  procedure.
  
**** comments above **** **** sas code below ****;

proc print
    data=intro.fat(obs=10);
  var case fat_b fat_s dens age;
  title1 "The first ten rows and five columns";
  title2 "of the fat data set";
run;

**** sas code above **** **** footnote below ****

  The output from this procedure shows the first
  ten rows and five columns of the fat data.

**** footnote above **** **** comments below ****

  The means procedure will produce descriptive 
  statistics for your data. By default, it will
  produce the count of non-missing values, the 
  mean, the standard deviation, and the minimum
  and maximum values, but I am listing them
  explicitly here, just for show.
  
  The data option tells SAS which data set you
  want descriptive statistics on, and the var
  statement tells SAS which variable(s) you
  want descriptive statistics on.

  This data set did not have a header, a line
  at the very top of the file that lists 
  variable names. For files with a header, you
  should consider using the import procedure,
  which I will describe later.

**** comments above **** **** **** **** **** ****;

* Note: This ods statement below is needed for my
  PowerPoint slides. You should not include this
  in your work.;


**** **** **** **** **** **** sas code below ****;

proc means
    n mean std min max
    data=intro.fat;
  var ht;
  title1 "Simple descriptive statistics for ht";
  title2 "Notice the unusual minimum value";
run;

**** sas code above **** **** footnote below ****

  There is an unusual data value for ht, 29.5
  inches. While this is not totally outside the
  realm of possibility, you should always ask
  when you see something unusual like this.

**** footnote above **** **** **** **** **** ****;

* Note: This odcs statement below is needed for my
  PowerPoint slides. You should not include this
  in your work.;


**** **** **** **** **** **** comments below ****

  To investigate further, sort the data and print
  the first observation.

**** comments above **** **** sas code below ****;

proc sort
    data=intro.fat;
  by ht;
run;

proc print
    data=intro.fat(obs=1);
  title1 "The row with the smallest ht";
run;

**** sas code above **** **** footnote below ****

  Clearly something is wrong. There's no way that a
  person with such a small height would have such a
  big weight.


**** footnote above **** **** comments below ****

