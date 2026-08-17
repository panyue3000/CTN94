/* options obs=100; cap input rows for the captured run */
options obs=100;

/* Mock CTN27.T_FRUDSAB, CTN30.T_FRUDS, and CTN51.UDS, shaped like the
   real CTN0094 urine-drug-screen temperature check extracts read by
   "4 URINE TEMPERATURE.sas". UDS003 / UDTEMP1 hold the urine sample
   temperature reading (99 = not assessed / missing sentinel);
   UDADULT1 flags an invalid/unclear test read. Values are synthetic
   and shaped to match the columns only -- no real trial participant
   data is used anywhere in this bundle. */
libname ctn27 (work);
libname ctn30 (work);
libname ctn51 (work);

data ctn27.t_frudsab;
	length patientnumber $12 visit $10;
	input patientnumber $ visit $ uds003;
	datalines;
0102-15-1001 BASELINE 97
0102-15-1002 BASELINE 94
0102-15-1003 BASELINE 99
0102-15-1004 WEEK4 91
0102-15-1005 BASELINE 96
;
run;

data ctn30.t_fruds;
	length patientnumber $12 visit $10;
	input patientnumber $ visit $ uds003;
	datalines;
0201-08-2001 BL 95
0201-08-2002 BL 99
0201-08-2003 BL 93
0201-08-2004 FU1 90
;
run;

data ctn51.uds;
	length patid $12 visno $10 udadult1 $1;
	input patid $ visno $ udtemp1 udadult1 $;
	datalines;
0301-02-3001 00 96 0
0301-02-3002 00 99 1
0301-02-3003 00 92 0
0301-02-3004 01 89 0
0301-02-3005 00 . .
;
run;
