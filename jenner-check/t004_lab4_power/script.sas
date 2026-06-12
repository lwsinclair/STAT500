options nodate formdlim = '-';

/* compute sample size for desired power, 2 sample t-test  */

proc power;
  twosamplemeans
	meandiff=4
    alpha = 0.05
    power=0.80
	stddev=5
	npergroup=. ;
  run;

  /* compute sample sizes for a range of powers */
proc power;
  twosamplemeans
 	meandiff=4
    power= 0.80 to 0.95 by 0.05
	stddev=5
	npergroup=. ;
    run;

/* compute power for a range of sample sizes */
proc power;
  twosamplemeans
 	meandiff=4
    power= .
	stddev=5
	npergroup= 10 to 50 by 10 ;
    run;

/* sample size for desired power, one sample t-test (or paired) */
proc power;
  onesamplemeans
    power=0.8
    stddev=9
    mean=6
    ntotal=.;
run;

proc power;
twosamplemeans
	alpha = 0.05
	meandiff = 12.0
	stddev= 9.18
	npergroup = 18
	power = .;
run;
