options obs=100; /* cap input rows for the captured run */

/* small stand-in input datasets for the libname the script reads */
libname mk "./input";
data mk.dm; length usubjid $8 sex $1; input usubjid $ sex $; datalines;
S001 F
S002 M
;
run;
data mk.qsmd; length usubjid $8 qstestcd $8 qsstresc $8; input usubjid $ qstestcd $ qsstresc $ qsstresn; datalines;
S001 PAIN1 3 3
S002 PAIN1 . .
S002 PAIN2 5 5
;
run;
data mk.ex; length usubjid $8 extrt $10; input usubjid $ extrt $; datalines;
S001 DRUGA
S002 .
;
run;
data mk.ft; length usubjid $8 fttestcd $8 ftstat $10 ftstresc $8; input usubjid $ fttestcd $ ftstat & $10. ftstresc $ ftstresn; datalines;
S001 GRIP DONE  12 12
S002 GRIP Not done  . .
S002 PINCH DONE  . .
;
run;
data mk.sc; length usubjid $8 sctestcd $8; input usubjid $ sctestcd $; datalines;
S001 EDU
S002 EDU
;
run;
data mk.qsop; length usubjid $8 qstestcd $8 qsstresc $8; input usubjid $ qstestcd $ qsstresc $ qsstresn; datalines;
S001 OPI1 2 2
S002 OPI1 . .
;
run;
