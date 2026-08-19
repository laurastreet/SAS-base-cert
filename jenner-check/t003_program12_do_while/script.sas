/* Adapted from program12.sas (laurastreet/SAS-base-cert)
   Original reads cert.input12 from a SAS Base Certification study libname
   that isn't shipped in this repo. Here the same shape is seeded inline via
   DATALINES: a small set of starting salaries below the 500000 DO WHILE
   ceiling, chosen so the 5.65% compounding loop runs a handful of
   iterations per id (rather than 1 or 200+) and OUTPUT fires more than once. */

data cert_input12;
	input id salary;
	datalines;
1 200000
2 350000
3 480000
;
run;

data results_output12;
	set cert_input12;
	do while(salary<=500000);
		salary+(salary*0.0565);
		year+1;
		output;
	end;
run;

proc print data=results_output12;
run;
