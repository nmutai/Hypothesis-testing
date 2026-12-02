options obs=100; /* cap input rows for the captured run */
libname c '.';
/* Data/crop.txt from this repo, inlined so the bundle is self-contained */
data c.crop;
 infile datalines dsd truncover;
 input no kg house fertiliser;
 datalines;
1,0.51,1,1
2,0.25,1,2
3,0.64,1,3
4,0.22,1,4
5,1.05,1,5
6,0.99,2,1
7,0.40,2,2
8,0.94,2,3
9,0.06,2,4
10,0.42,2,5
11,1.13,3,1
12,0.43,3,2
13,0.22,3,3
14,0.25,3,4
15,1.81,3,5
;
run;
data crop; set c.crop; run;
