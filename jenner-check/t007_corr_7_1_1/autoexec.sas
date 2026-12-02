options obs=100; /* cap input rows for the captured run */
libname c '.';
/* Data/students.txt from this repo, inlined so the bundle is self-contained */
data c.students;
 infile datalines dsd truncover;
 input no height weight sex;
 datalines;
1,197,93,1
2,165,59,1
3,179,71,1 
4,191,78,1
5,177,72,1
6,153,61,1
7,169,72,1
8,178,29,1
9,184,85,1
10,177,75,1 
11,167,59,2
12,176,70,2
13,161,57,2
14,168,60,2
15,164,66,2
16,181,67,2
17,182,71,2
18,143,46,2
19,169,53,2
20,175,66,2
;
run;
data students; set c.students; run;
