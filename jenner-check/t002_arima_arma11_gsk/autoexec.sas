/* cap input rows for the captured run */
options obs=100;

/* stand-in daily close series (the repo's CSV files are not included) */
data gsk;
  format Attributes date9.;
  retain Close 50;
  do i=0 to 99;
    Attributes='02JAN2020'd+i;
    Close = Close + sin(i/5)*0.8 + mod(i*7,5)*0.1 - 0.2;
    output;
  end;
  drop i;
run;
