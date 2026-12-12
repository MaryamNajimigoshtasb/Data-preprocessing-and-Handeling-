/* cap input rows for the captured run */
options obs=100;

/* the CLEAN library, kept in WORK for this run */
libname clean "%sysfunc(pathname(work))";

/* small stand-in for the Airbnb sample that the script reads from clean.Projectsample */
data clean.Projectsample;
  infile datalines;
  length name $ 20 host_name $ 12 neighbourhood_group $ 14 neighbourhood $ 14 room_type $ 24;
  input id host_id name $ host_name $ neighbourhood_group $ neighbourhood $ room_type $
        latitude longitude price minimum_nights number_of_reviews last_review
        reviews_per_month calculated_host_listings_count availability_365;
  array c[*] name host_name neighbourhood_group neighbourhood room_type;
  do k=1 to dim(c);
    c[k]=translate(c[k],' ','_');
    if c[k]='.' then c[k]=' ';
  end;
  drop k;
  format last_review date9.;
datalines;
1 1013 Cozy_place_1 Host1 Manhattan Harlem Private_room 40.67314 -73.9942 150 2 50 17598 0.42 5 0
2 1026 Cozy_place_2 Host2 Queens Astoria Shared_room 40.61814 -73.95755 340 3 4 17676 2.01 1 45
3 1039 Cozy_place_3 Host3 Bronx Mott_Haven Entire_home/apt 40.71711 -73.99504 1500 1 28 18791 2.86 1 365
4 1052 Cozy_place_4 Host4 Staten_Island St._George Private_room 40.62885 -73.98822 99 1 71 . 3.88 2 180
5 1065 Cozy_place_5 Host5 Manhattan Midtown Shared_room 40.67448 -73.94523 120 2 13 18691 . 5 45
6 . Cozy_place_6 Host6 Brooklyn Bushwick Entire_home/apt 40.75545 -73.95344 60 1 79 17921 2.28 5 180
7 1091 Cozy_place_7 Host7 Brooklyn Williamsburg Private_room 40.61637 -73.96998 250 5 38 18008 3.6 20 45
8 1104 Cozy_place_8 . Manhattan Harlem Shared_room 40.62361 -73.95819 250 5 93 . 2.07 5 0
9 1117 . Host9 Queens Astoria Entire_home/apt 40.75291 -73.9427 95 5 19 18501 1.96 20 0
10 1130 Cozy_place_10 Host10 Bronx Mott_Haven Private_room 40.71598 -73.95438 150 5 88 18217 . 5 180
11 1143 Cozy_place_11 Host0 Staten_Island St._George Shared_room 40.72943 -73.90069 60 4 60 17633 0.37 20 90
12 . Cozy_place_12 Host1 Manhattan Midtown Entire_home/apt 40.60451 -73.95383 250 4 91 . 1.8 20 90
13 1169 Cozy_place_13 Host2 Brooklyn Bushwick Private_room 40.74767 -73.96021 75 1 63 17620 1.06 2 45
14 1182 Cozy_place_14 Host3 Brooklyn Williamsburg Shared_room 40.76386 -73.9136 250 1 21 18419 1.87 2 45
15 1195 Cozy_place_15 Host4 Manhattan Harlem Entire_home/apt 40.6166 -73.98487 120 7 45 18279 . 1 45
16 1208 Cozy_place_16 . Queens Astoria Private_room 40.65255 -73.99959 35 3 1 . 2.23 5 45
17 1221 Cozy_place_17 Host6 Bronx Mott_Haven Shared_room 40.79004 -73.9345 200 5 78 18659 1.5 1 365
18 . . Host7 Staten_Island St._George Entire_home/apt 40.62071 -73.93657 80 1 58 18645 1.83 3 180
19 1247 Cozy_place_19 Host8 Manhattan Midtown Private_room 40.72015 -73.98976 45 3 8 17927 2.04 1 90
20 1260 Cozy_place_20 Host9 Brooklyn Bushwick Shared_room 40.72275 -73.99297 1500 2 68 . . 1 90
21 1273 Cozy_place_21 Host10 Brooklyn Williamsburg Entire_home/apt 40.67283 -73.98772 99 7 19 18799 1.21 2 365
22 1286 Cozy_place_22 Host0 Manhattan Harlem Private_room 40.74993 -73.92596 250 30 61 18490 1.47 1 0
23 1299 Cozy_place_23 Host1 Queens Astoria Shared_room 40.62932 -73.94568 250 2 66 17547 1.0 5 90
24 . Cozy_place_24 . Bronx Mott_Haven Entire_home/apt 40.70368 -73.90917 45 4 82 . 3.9 20 90
25 1325 Cozy_place_25 Host3 Staten_Island St._George Private_room 40.72729 -73.93868 150 3 68 18609 . 5 90
26 1338 Cozy_place_26 Host4 Manhattan Midtown Shared_room 40.63998 -73.95072 95 3 103 17990 3.7 20 45
27 1351 . Host5 Brooklyn Bushwick Entire_home/apt 40.7913 -73.95528 80 1 3 18072 2.18 1 365
28 1364 Cozy_place_28 Host6 Brooklyn Williamsburg Private_room 40.69402 -73.96623 80 5 46 . 0.45 1 45
29 1377 Cozy_place_29 Host7 Manhattan Harlem Shared_room 40.78196 -73.92177 250 1 61 18204 3.62 1 0
30 . Cozy_place_30 Host8 Queens Astoria Entire_home/apt 40.61735 -73.90538 95 3 61 17865 . 3 90
;
run;
