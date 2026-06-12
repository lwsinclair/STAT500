/* Rat running experiment: compare running times between
   control group (trt=1) and drug group (trt=2).
   From STAT 500 Lab 2. */

data set1;
  input trt time;
datalines;
1 9
1 12
1 14
1 17
2 18
2 21
2 23
2 26
;
run;

/* Sort the data file by the levels
   of the treatment variable  */
proc sort data=set1; by trt; run;

/* Printing the data set to the output window */
proc print data=set1; run;

/* Assign labels to the levels of the
   treatment variable  */
proc format;
  value trt 1='control'
            2='drug';
run;

/* Two-sample t-test comparing running times between control and drug */
proc ttest data=set1;
  class trt;
  var time;
  format trt trt.;
  title 't test: Control vs Drug';
run;

/* Summary statistics by group */
proc means data=set1 n mean std stderr min max;
  by trt;
  var time;
  format trt trt.;
  title 'Summary Statistics by Treatment';
run;

/* Box plot of running time by treatment */
proc sgplot data=set1;
  hbox time / category=trt nofill;
  format trt trt.;
  title 'Box plot of Running time for each trt';
  xaxis label="Running time"  valueattrs=(size=15)
                  labelattrs=(size=20);
  yaxis label="Treatment" valueattrs=(size=15)
                   labelattrs=(size=20);
  run;
