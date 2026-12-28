title "Estimate of gsk";
proc arima data = gsk
	plots= all;
	identify var=Close(1);
	estimate p=(1) q=(1) method=ML outstat = resultsgsk;
	forecast lead=30 back=10 alpha=0.05 id=Attributes interval=day;
run;
quit;
proc print data=resultsgsk; *print out SSE;
run;
