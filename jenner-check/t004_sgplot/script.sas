/* Adapted from "tensile strength code.sas" (mayatemkar/SAS-TENSILE-STRENGTH).
   Same dataset and PROC SGPLOT step as the original (scatter + regression
   line of TensileStrength vs Thickness, grouped by Formulation). */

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

/* Visualization */
proc sgplot data=tensile_strength;
    scatter x=Thickness y=TensileStrength / group=Formulation;
    reg x=Thickness y=TensileStrength / group=Formulation;
run;
