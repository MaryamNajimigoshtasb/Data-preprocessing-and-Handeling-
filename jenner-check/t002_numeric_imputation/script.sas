title2 'checking for missing , invalid value, Extreme Values and errors';
Title3 'Checking for Missing values';
proc means data=clean.projectsample nmiss n ;
var _numeric_;
run;

title4' Host Id has missing values we try put random id for them as we dont want remove the records just becuase the ids are missing';
title5' as the host id or host name is not important in this analysis we put random id numbers for them';
data clean.projectsample;
set clean.Projectsample;
array host[*] host_id;
do i=1 to dim(host);
b=round(1000*ranuni(123)+100);
if missing(host[i]) then host[i]=b;
end;
drop i b;
run;
proc means data=clean.projectsample nmiss n ;
var _numeric_;
run;

data clean.projectsample;
set clean.Projectsample;

i='23jun2019'd;
if missing(Last_review) then Last_review=i;
format i mmddyy10.;
drop i;
run;

proc means data=clean.projectsample nmiss;
var _numeric_;
run;

title9 ' updating created drived variable';
data clean.Projectsample;
set clean.Projectsample;
Year= year(last_review);
run;

title1' data are highly right skewed';
proc means data=clean.Projectsample  min max mean median nmiss ;
var reviews_per_month;
run;

title2' replace with median as it is right skewed';
%let median=0.71;
data clean.projectsample;
set clean.Projectsample;
if missing(reviews_per_month) then reviews_per_month=&median;
run;
proc means data=clean.Projectsample  min max mean median nmiss ;
var reviews_per_month;
run;

proc means data=clean.projectsample nmiss;
var _numeric_;
run;

