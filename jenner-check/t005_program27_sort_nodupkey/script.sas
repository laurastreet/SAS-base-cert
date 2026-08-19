/* Adapted from program27.sas (laurastreet/SAS-base-cert)
   Original reads cert.input27 from a SAS Base Certification study libname
   that isn't shipped in this repo. Here the same shape is seeded inline via
   DATALINES: country/state/Postal_Code/employee_ID rows mixing US and
   non-US countries (so the WHERE=(upcase(country)='US') subset in the first
   sort has something real to filter) and a repeated Postal_Code (so
   NODUPKEY/DUPOUT on the second sort actually routes a row to dupes). */

data cert_input27;
	length country $2 state $2;
	input country $ state $ Postal_Code employee_ID;
	datalines;
US CA 90001 501
US NY 10001 502
US TX 73301 503
CA ON 90210 504
US CA 90001 505
US WA 98101 506
MX DF 10001 507
US TX 75001 508
;
run;

proc print data=cert_input27(obs=10);
run;

proc sort data=cert_input27 out=output27a(where=(upcase(country)='US'));
	by state descending Postal_Code employee_ID;
run;

proc sort data=cert_input27 out=output27b nodupkey dupout=dupes;
	by descending Postal_Code;
run;

proc print data=output27a;
run;

proc print data=output27b;
run;

proc print data=dupes;
run;
