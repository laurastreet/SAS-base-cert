/* Adapted from program44.sas (laurastreet/SAS-base-cert)
   Original reads cert.input44 from a SAS Base Certification study libname
   that isn't shipped in this repo. Here the same shape is seeded inline via
   DATALINES: synthetic (not real-patient) cholesterol readings spanning all
   three chol_status bands plus one missing value (so the "cholesterol ne ."
   guard actually matters), and dummy bp_status/weight_status/smoking_status
   columns so the DROP statement has real columns to remove. */

data cert_input44;
	length bp_status $6 weight_status $6 smoking_status $8;
	input cholesterol bp_status $ weight_status $ smoking_status $;
	datalines;
185 Normal Normal Never
210 High Over Former
250 High Over Current
199 Normal Normal Never
239 High Normal Former
. Normal Normal Never
300 High Over Current
150 Normal Under Never
;
run;

proc print data=cert_input44(obs=10);
run;

data out;
	set cert_input44;
	drop bp_status weight_status smoking_status;
	length chol_status $ 15;
	if cholesterol ne . and cholesterol < 200 then chol_status='Safe';
	else if cholesterol ne . and cholesterol <= 239 then chol_status='High-Borderline';
	else if cholesterol ne . and cholesterol >= 240 then chol_status='High';
run;

proc contents data=out;
run;

proc freq data=out;
	table chol_status;
run;
