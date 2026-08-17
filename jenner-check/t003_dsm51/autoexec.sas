/* options obs=100; cap input rows for the captured run */
options obs=100;

/* Mock CTN51.DSM, shaped like the real CTN0094 DSM-IV severity-score
   extract read by "2_2_ DSM_51.sas". DSOPISCO/DSALCSCO/DSAMPSCO/
   DSTHCSCO/DSCOCSCO/DSSEDSCO hold the 1=Severe .. 4=None severity
   scale per substance class. Values are synthetic and shaped to
   match the columns only -- no real trial participant data is used
   anywhere in this bundle. */
libname ctn51 (work);

data ctn51.dsm;
	length patid $12;
	input patid $ dsopisco dsalcsco dsampsco dsthcsco dscocsco dssedsco;
	datalines;
0301-02-3001 1 4 4 3 4 4
0301-02-3002 4 2 4 4 4 4
0301-02-3003 2 4 3 4 1 4
0301-02-3004 4 4 4 4 4 4
0301-02-3005 3 3 4 2 4 3
0301-02-3006 4 4 4 4 4 1
0301-02-3007 1 1 4 4 4 4
0301-02-3008 4 4 4 4 4 4
;
run;
