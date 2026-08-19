/* Adapted from program13.sas (laurastreet/SAS-base-cert)
   Original reads cert.input13 from a SAS Base Certification study libname
   that isn't shipped in this repo. Here the same shape is seeded inline via
   DATALINES: date1 as a numeric SAS date value (formatted date9. on read so
   PUT(date1,date9.) has something meaningful to reformat) and Charnum as a
   dollar-formatted character string (so INPUT(Charnum,dollar10.) has a real
   currency string to parse back to numeric). */

data cert_input13;
	format date1 date9.;
	input date1 Charnum $12.;
	datalines;
15021 $1,234.50
15100 $987.25
15200 $10,500.00
15300 $45.00
15400 $2,310.75
;
run;

proc print data=cert_input13(obs=10);
run;

data results_output13;
	set cert_input13;
	Chdate=put(date1,date9.);
	num1=input(Charnum,dollar10.);
run;

proc means data=results_output13;
run;
