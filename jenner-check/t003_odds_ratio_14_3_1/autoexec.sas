options obs=100; /* cap input rows for the captured run */
libname c '.';
/* Data/malfunction.txt from this repo, inlined so the bundle is self-contained */
data c.malfunction;
 infile datalines dsd truncover;
 input no company :$20. malfunction;
 datalines;
1,A,1
2,A,1
3,A,0
4,A,1
5,A,0
6,A,1
7,A,0
8,A,1
9,A,0
10,A,1
11,A,0
12,A,0
13,A,1
14,A,0
15,A,0
16,A,1
17,A,1
18,A,1
19,A,0
20,A,1
21,B,0
22,B,0
23,B,0
24,B,0
25,B,1
26,B,0
27,B,0
28,B,0
29,B,0
30,B,0
31,B,1
32,B,0
33,B,1
34,B,1
35,B,0
36,B,0
37,B,0
38,B,0
39,B,0
40,B,0
;
run;
data malfunction; set c.malfunction; run;
