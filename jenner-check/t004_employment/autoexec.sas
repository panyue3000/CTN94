/* options obs=100; cap input rows for the captured run */
options obs=100;

/* Mock CTN30.t_frASL2 / T_FRASL3 / T_FRASL9 and CTN51.ASE / ASF,
   shaped like the real CTN0094 employment/income/housing-stability
   extracts read by "5_ Employment.sas". E10 / AEUSEMPL hold the
   ASI employment-status code (1=full time .. 8=other, 97=refused);
   E12 / AEEMPMNY hold reported income; F4 / AFLIVARR hold the
   living-arrangement code used to derive IS_LIVINGSTABLE. Values
   are synthetic and shaped to match the columns only -- no real
   trial participant data is used anywhere in this bundle. */
libname ctn30 (work);
libname ctn51 (work);

data ctn30.t_frasl2;
	length patientnumber $12 visit $10;
	input patientnumber $ visit $ e10;
	datalines;
0201-08-2001 BL 1
0201-08-2002 BL 2
0201-08-2003 BL 4
0201-08-2004 BL 7
0201-08-2005 BL 5
0201-08-2006 FU1 1
;
run;

data ctn30.t_frasl3;
	length patientnumber $12;
	input patientnumber $ e12;
	datalines;
0201-08-2001 2400
0201-08-2002 800
0201-08-2003 0
0201-08-2004 0
0201-08-2005 1200
0201-08-2006 2600
;
run;

data ctn30.t_frasl9;
	length patientnumber $12 f4 $1;
	input patientnumber $ f4 $;
	datalines;
0201-08-2001 3
0201-08-2002 9
0201-08-2003 1
0201-08-2004 9
0201-08-2005 5
0201-08-2006 2
;
run;

data ctn51.ase;
	length patid $12 visno $10;
	input patid $ visno $ aeusempl aeempmny;
	datalines;
0301-02-3001 00 1 2200
0301-02-3002 00 3 900
0301-02-3003 00 7 0
0301-02-3004 00 6 1500
0301-02-3005 01 1 2300
;
run;

data ctn51.asf;
	length patid $12 visno $10 aflivarr $1;
	input patid $ visno $ aflivarr $;
	datalines;
0301-02-3001 00 4
0301-02-3002 00 9
0301-02-3003 00 2
0301-02-3004 00 9
0301-02-3005 01 6
;
run;
