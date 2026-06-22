proc import out = dataset
datafile = "C:/Users/giova/Giogiò/Universita/Modelli Lineari/donne.txt"
replace;
delimiter=" ";
run;

data dataset;
set dataset;
total=using+notusing;
run;

proc genmod data=dataset;
class age education wantsmore;
model using/total = age education wantsmore;
output out=risultati_logit pred=pre_logit LOWER=inf_med UPPER=sup_med; 
run;

proc genmod data=dataset;
class age education wantsmore;
model using/total = age education wantsmore /link=probit;
output out=risultati_probit pred=pre_probit LOWER=inf_med UPPER=sup_med; 
run;

proc genmod data=dataset;
class age education wantsmore;
model using/total = age education wantsmore  / link=cloglog;
output out=risultati_CLL pred=pre_CLL STDRESCHI=res_st LOWER=inf_med UPPER=sup_med;
run;

proc logistic data=dataset;
class age education wantsmore / param=ref; 
model using/total = age education wantsmore /link=logit;
run;

proc logistic data=dataset;
class age education wantsmore / param=effect;
model using/total = age education wantsmore /link=logit;
run;


