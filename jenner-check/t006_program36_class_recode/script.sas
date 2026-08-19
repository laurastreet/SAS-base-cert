/* Adapted from program36.sas (laurastreet/SAS-base-cert)
   Original reads cert.input36 from a SAS Base Certification study libname
   that isn't shipped in this repo. Here the same shape is seeded inline via
   DATALINES: group in mixed case including values outside A/B (so
   upcase(group) + the "if group in('A','B')" subset actually drops rows)
   and Kilograms including values <=40 and >=200 (so the recode DO block
   that pins outliers to 79/89 by group has something real to fire on). */

data cert_input36;
	length group $1;
	input group $ Kilograms;
	datalines;
a 65
A 30
b 210
B 88
c 72
a 205
B 45
A 90
b 38
A 150
;
run;

proc print data=cert_input36(obs=10);
run;

data cleandata36;
	set cert_input36;
	group=upcase(group);
	if group in('A','B');
run;

proc means data=work.cleandata36 median;
	class group;
	var Kilograms;
run;

data output36;
	set cleandata36;
	if Kilograms le 40 or Kilograms ge 200 then do;
		if group='A' then kilograms=79;
		else kilograms=89;
	end;
run;

proc means data=output36;
	class group;
run;
