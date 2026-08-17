/* options obs=100; cap input rows for the captured run */
options obs=100;

/* Mock CTN27.T_FRDSM, shaped like the real CTN0094 DSM-IV checklist
   extract read by "2_0_ DSM_27.sas". DSMOPI/DSMAL/DSMAM/DSMCA/DSMCO/
   DSMSE hold the per-substance DSM-IV diagnosis code (1=Dependence,
   2=Abuse, 3=No diagnosis) for opiates, alcohol, amphetamines,
   cannabis, cocaine, and sedatives respectively. Values are
   synthetic and shaped to match the columns only -- no real trial
   participant data is used anywhere in this bundle. */
libname ctn27 (work);

data ctn27.t_frdsm;
	length patientnumber $12 site $4;
	input patientnumber $ site $ dsmopi dsmal dsmam dsmca dsmco dsmse;
	datalines;
0102-15-1001 0102 1 3 3 2 3 3
0102-15-1002 0102 3 1 3 3 3 3
0102-15-1003 0105 2 3 3 1 3 3
0102-15-1004 0105 3 3 2 3 3 1
0102-15-1005 0102 1 1 3 3 2 3
0102-15-1006 0105 3 3 3 3 3 3
0102-15-1007 0102 2 3 1 3 3 3
;
run;
