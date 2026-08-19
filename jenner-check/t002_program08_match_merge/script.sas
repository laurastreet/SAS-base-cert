/* Adapted from program08.sas (laurastreet/SAS-base-cert)
   Original reads cert.input08a / cert.input08b from a SAS Base Certification
   study libname that isn't shipped in this repo. Here the same shapes are
   seeded inline via DATALINES: input08a carries id/name/dept, input08b
   carries id plus two "ex"-prefixed columns (exbonus/exrating) so the
   drop=ex: clause in the original MERGE step has something real to drop.
   IDs partially overlap so both the match and nomatch outputs are exercised. */

data cert_input08a;
	input id name $ dept $;
	datalines;
101 Anders Sales
102 Berit Finance
103 Carl Sales
104 Dina IT
105 Erik Finance
;
run;

data cert_input08b;
	input id exbonus exrating;
	datalines;
101 500 4
103 750 5
106 300 3
;
run;

proc print data=cert_input08a(obs=5);
run;

proc sort data=cert_input08a out=sortedA;
	by id;
run;

proc sort data=cert_input08b out=sortedB;
	by id;
run;

data match08 nomatch08(drop=ex:);
	merge sortedA(in=inA) sortedB(in=inB);
	by id;
	if inA and inB then
		output match08;
	else
		output nomatch08;
run;

proc print data=match08;
run;

proc print data=nomatch08;
run;
