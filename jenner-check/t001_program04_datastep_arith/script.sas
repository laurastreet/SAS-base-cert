/* Adapted from program04.sas (laurastreet/SAS-base-cert)
   Original reads cert.input04 from a SAS Base Certification study libname
   that isn't shipped in this repo. Here the same shape is seeded inline via
   DATALINES: VAR1/VAR2 (rounded then multiplied into VAR3) and VAR12-VAR19
   (summed into VAR20), matching the columns program04.sas expects. */

data cert_input04;
	input VAR1 VAR2 VAR12-VAR19;
	datalines;
12.4 3.6 1 2 3 4 5 6 7 8
7.8 9.1 10 11 12 13 14 15 16 17
20.5 1.2 0 0 5 5 10 10 15 15
3.3 3.7 2 4 6 8 10 12 14 16
15.9 2.1 1 1 1 1 1 1 1 1
;
run;

data results_output04;
	set cert_input04;
	VAR3=round(VAR1)*round(VAR2);
	VAR20=sum(of VAR12-VAR19);
run;

proc print data=results_output04;
run;
