/* options obs=100; cap input rows for the captured run */
options obs=100;

/* Mock CTN51.FND and CTN30.T_FRASL4 shaped like the real CTN0094
   Fagerstrom Test for Nicotine Dependence (FND) extracts read by
   1_ FND.sas. Values mirror the CTN51 FND item response codes
   (1 = yes/endorsed, 0 = no) and the CTN30 ASI-Lite "past 30 days"
   nicotine item (D36A = number of days used, 0 = none). This is
   synthetic data built to match the column shapes only -- no real
   trial participant records are used anywhere in this bundle. */
libname ctn51 (work);
libname ctn30 (work);

data ctn51.fnd;
	length patid $12 site $4;
	input patid $ site $ fnsmoke fnfirst fnforbdn fngiveup fnnoday fnfreq fnsick;
	datalines;
0102-15-1001 0102 1 0 1 1 0 0
0102-15-1002 0102 1 1 1 1 1 1
0102-15-1003 0105 0 . . . . .
0102-15-1004 0105 1 0 0 1 0 0
0102-15-1005 0105 1 1 1 0 1 0
0102-15-1006 0102 1 1 0 1 1 1
0102-15-1007 0102 0 . . . . .
0102-15-1008 0105 1 0 1 0 0 1
0102-15-1009 0105 1 1 1 1 1 1
0102-15-1010 0102 1 0 0 0 0 0
;
run;

data ctn30.t_frasl4;
	length patientnumber $12;
	input patientnumber $ d36a;
	datalines;
0201-08-2001 0
0201-08-2002 5
0201-08-2003 30
0201-08-2004 0
0201-08-2005 12
0201-08-2006 0
0201-08-2007 20
0201-08-2008 0
;
run;
