/*CTN27*/
/*DSM-IV Checklist*/
/*2. Opiates: (CTN0027CDD:t_frDSM.DSMOPI)*/
/*[1] Dependence [2] Abuse [3] No diagnosis*/
/*3. Alcohol: (CTN0027CDD:t_frDSM.DSMAL)*/
/*[1] Dependence [2] Abuse [3] No diagnosis*/
/*4. Amphetamines: (CTN0027CDD:t_frDSM.DSMAM)*/
/*[1] Dependence [2] Abuse [3] No diagnosis*/
/*5. Cannabis: (CTN0027CDD:t_frDSM.DSMCA)*/
/*[1] Dependence [2] Abuse [3] No diagnosis*/
/*6. Cocaine: (CTN0027CDD:t_frDSM.DSMCO)*/
/*[1] Dependence [2] Abuse [3] No diagnosis*/
/*7. Sedatives:*/
/*[1] Dependence [2] Abuse [3] No diagnosis*/
PROC SQL;
   CREATE TABLE DSM_2701 AS
   SELECT
   		  "27" AS PROJECT,
		  t1.PATIENTNUMBER AS WHO,
          t1.SITE,
          t1.DSMOPI,
          t1.DSMAL,
          t1.DSMAM,
          t1.DSMCA,
          t1.DSMCO,
          t1.DSMSE
      FROM CTN27.T_FRDSM t1;
QUIT;

PROC FREQ DATA=DSM_2701;
TABLES    DSMOPI
          DSMAL
          DSMAM
          DSMCA
          DSMCO
          DSMSE
;
RUN;
