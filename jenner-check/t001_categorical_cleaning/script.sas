/* Freq Distribution */

proc freq data=clean.Projectsample;
table neighbourhood_group room_type;
run;

proc freq data=clean.Projectsample;
table room_type*neighbourhood_group ;
run;





/* Check Missing in Categorical Variables */
proc freq data=clean.Projectsample;
tables _character_ /missing nocum nopercent;
run;

/* Replace Missing values with Not Available or Unknown */

data clean.Projectsample_1;
set clean.Projectsample;
if missing(name) then name='Not Available';
if missing(host_name) then host_name= 'Unknown';
run;

proc print data = clean.projectsample_1 n;
var host_name;
where host_name= 'Unknown' ;
run;

proc print data = clean.projectsample_1 n;
var name;
where name= 'Not Available' ;
run;


/* Creating Derived Variable*/
data clean.Projectsample_1;
set clean.Projectsample_1;

Year= year(last_review);
run;

proc print data= clean.projectsample_1 (obs=10);
var last_review Year;
run;

proc freq data=clean.projectsample_1 order=freq;
table last_review;
run;

/* Correcting errors */

proc print data= clean.projectsample_1 (obs=10);
var room_type Year;
where room_type = 'Entire home/apt';
run;

data clean.Projectsample_2;
format room_type $ 24.;
set clean.Projectsample_1;

if findc(room_type, '/apt', 'i') then
   room_type = 'Entire home/Apartment';
run;

proc datasets library=clean;
delete projectsample_1 ;
run;
proc datasets library=clean;
delete projectsample ;
run;
proc datasets library=clean;
change projectsample_2=projectsample;
run;

