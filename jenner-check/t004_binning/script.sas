Title 'Custome Bining';
data clean.projectsample5; 
     set clean.projectsample; 
     format reviews_per_month_bin2 $15.; 
     
     if  reviews_per_month gt .5 and reviews_per_month lt .8  then reviews_per_month_bin2= '1';
     else if reviews_per_month <1 then reviews_per_month_bin2 = '2';
     else if reviews_per_month<2.5 then reviews_per_month_bin2= '3';
     else                  reviews_per_month_bin2 = '4' ; 
     
run; 
proc sgplot data=clean.projectsample5;
vbar reviews_per_month_bin2;
run;

Title 'new data set';
data clean.projectsample; 
     set clean.projectsample(where=(reviews_per_month gt .5)); 
     format reviews_per_month_bin2 $15.; 
     
     if  reviews_per_month gt .5 and reviews_per_month lt .8  then reviews_per_month_bin2= '1';
     else if reviews_per_month <1 then reviews_per_month_bin2 = '2';
     else if reviews_per_month<2.5 then reviews_per_month_bin2= '3';
     else                  reviews_per_month_bin2 = '4' ; 
     
run; 

 data clean.projectsample; 
     set clean.projectsample; 
     format cal_host_list_count_bin $15.; 
     if calculated_host_listings_count <2 then cal_host_list_count_bin = '1';
      else  if  calculated_host_listings_count ge 2 and calculated_host_listings_count le 14  then cal_host_list_count_bin= '2';
     else                  cal_host_list_count_bin = '3' ; 
     
run; 

