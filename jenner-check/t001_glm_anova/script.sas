/* Adapted from "tensile strength code.sas" (mayatemkar/SAS-TENSILE-STRENGTH).
   Same dataset and PROC GLM step as the original (ANOVA with interaction
   terms + Tukey post-hoc means comparison). The original wrote output to
   ODS PDF FILE="/home/u63929176/tensile strenght.PDF"; that absolute local
   path is dropped here so the step runs standalone. */

/*ID: Identifier for each sample
Formulation: Type of formulation(e.g., different ratios or additives)
Thickness: Thickness of the plastic sample
Temperature: Temperature during the experiment
Humidity:Humidity during the experiment
TensileStrength:Measured tensile strength of the plastic*/

/* Example dataset */
data tensile_strength;
    input ID $ Formulation $ Thickness Temperature Humidity TensileStrength;
    datalines;
    1 F1 0.5 25 60 12.5
    2 F1 0.6 25 60 14.0
    3 F1 0.7 25 60 13.8
    4 F2 0.5 30 55 15.2
    5 F2 0.6 30 55 16.0
    6 F2 0.7 30 55 15.5
    7 F3 0.5 35 50 14.8
    8 F3 0.6 35 50 15.0
    9 F3 0.7 35 50 14.5
    10 F4 0.5 25 70 12.0
    11 F4 0.6 25 70 12.3
    12 F4 0.7 25 70 12.2
    ;
run;

/* Perform analysis of variance (ANOVA) to determine factors affecting tensile strength*/
/* If you want to include interactions */
proc glm data=tensile_strength;
    class Formulation;
    model TensileStrength = Formulation Thickness Temperature Humidity Thickness*Temperature Thickness*Humidity Temperature*Humidity;
    means Formulation / tukey; /* Post-hoc test to compare means */
run;
quit;
