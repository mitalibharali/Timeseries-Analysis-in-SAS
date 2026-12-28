title "Differencing of jny";
proc arima data=jnj;
  identify var=Close(1) stationarity=(adf=1);
run;
******random walk model for nvo and nvs*********;
title "Random Walk - nvs";
proc arima data = nvs
	plots(only) = (series(corr crosscorr) residual(corr normal) forecast(forecastonly));
	identify var=Close(1);
	estimate p=(0) q=(0) method=ML outstat = resultsnvs;
	forecast lead=30 back=10 alpha=0.05 id=Attributes interval=day;
	outlier;
run;
proc print data=resultsnvs;
run;
quit;
