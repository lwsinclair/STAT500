/* Two-way ANOVA: effect of copper level and zinc level on protein yield.
   From STAT 500 Lab 9 (protein.sas).
   Data: 2x3 factorial design with 3 replications per cell. */

data protein;
  input trt copper zinc protein;
datalines;
1 1 1 72
2 1 1 68
3 1 1 75
4 1 2 61
5 1 2 58
6 1 2 64
7 1 3 80
8 1 3 77
9 1 3 83
10 2 1 55
11 2 1 51
12 2 1 58
13 2 2 70
14 2 2 66
15 2 2 73
16 2 3 48
17 2 3 44
18 2 3 51
;
run;

/* compute two-way ANOVA table */
proc glm data=protein;
  class copper zinc;
  model protein = copper zinc copper*zinc;
run;

/* marginal means for each factor, cell means, pairwise comparisons */
proc glm data=protein;
  class copper zinc;
  model protein = copper zinc copper*zinc /
             solution p clm alpha=.05;

  lsmeans copper zinc /stderr pdiff adjust = tukey;
  lsmeans copper*zinc / stderr pdiff adjust = tukey;
  means copper zinc /tukey;

  estimate 'copper diff.' copper 1 -1;
  contrast 'copper diff.' copper 1 -1;

  estimate 'Zinc L1-L2' zinc 1 -1 0;
  estimate 'Zinc L1/2-L3' zinc 0.5 0.5 -1;

  output out = setr r = resid p = yhat;
run;

/* Residual plot */
proc sgplot data=setr;
  scatter x=yhat y=resid /
     markerattrs=(size=12 symbol=CircleFilled color=black);
  yaxis label="Residuals"
           labelattrs=(size=17) valueattrs=(size=15);
  xaxis label="Estimated Means"
           labelattrs=(size=17) valueattrs=(size=15);
  run;
