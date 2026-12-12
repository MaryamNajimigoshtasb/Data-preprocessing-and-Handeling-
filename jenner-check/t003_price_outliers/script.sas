title "Using PROC SGPLOT to Create a Box Plot";
proc sgplot data=clean.projectsample(keep=id price);
   hbox price ;
run;
proc means data= clean.projectsample;
var price; 
output out=price_range Q1= Q3=   QRange= / autoname;
run;

data clean.price_outliers;
   file print;
   set Clean.projectsample (keep=id price);
   if _n_ = 1 then set price_range;
   if price le price_Q1 - 1.5*price_QRange and not missing(price) or
      price ge price_Q3 + 1.5*price_QRange then
      put "Possible Outlier for id " id "Value of price is " price;
run;
*this showing us upper bound is 1050;
data clean.projectsapmle_price;
set Clean.projectsample;
if _n_=1 then set clean.price_outliers; 
if price ge price_Q1 - 1.5*price_QRange  and
      price le price_Q3 + 1.5*price_QRange;
      price_log= log(price);
price_root= (price+2)**.25;
run;

