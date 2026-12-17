// Gmsh project created on Tue Oct 05 16:01:42 2021
SetFactory("OpenCASCADE");

//+
r1=0.35;
//+
R=3.0;
//+
lc=6.0;
//+
a=2.0;
//+
Point(1) = {-R, 0,r1 , lc};
//+
Point(2) = {-R+r1,0, r1, lc};
//+
Point(3) = {-R+r1,0, 0.0, lc};
//+
Point(4) = {R-r1,0, 0, lc};
//+
Point(5) = {R-r1, 0,r1, lc};
//+
Point(6) = {R,0, r1, lc};
//+
Point(7) = {R, 0,a, lc};
//+
Point(8) = {0, 0,R, lc};
//+
Point(9) = {-R, 0,a, lc};
//+
Point(10) = {0, 0,a, lc};
//+
Ellipse(2) = {9, 10, 7, 8};
//+
Ellipse(3) = {7, 10, 9, 8};
//+
Line(1) = {9, 1};
//+
Line(4) = {7, 6};
//+
Line(5) = {4, 3};
//+
Circle(6) = {1, 2, 3};
//+
Circle(7) = {6, 5, 4};
//+
Curve Loop(1) = {2, -3, 4, 7, 5, -6, -1};
//+
Plane Surface(1) = {1};
//+
Extrude {0, 30, 0} {
  Curve{6}; Curve{1}; Curve{2}; Curve{5}; Curve{3}; Curve{4}; Curve{7}; Surface{1}; 
}
//+
r2=0.35;
//+
R2=1.5;
//+
a2=2.0;
//+
Point(26) = {0, 15+R2-r2, 0, 1.0};
//+
Point(27) = {0, 15-R2+r2, 0, 1.0};
//+
Point(28) = {0, 15-R2, r2, 1.0};
//+
Point(29) = {0, 15+R2, r2, 1.0};
//+
Point(30) = {0, 15-R2+r2, r2, 1.0};
//+
Point(31) = {0, 15+R2-r2, r2, 1.0};
//+
Point(32) = {0, 15, a2, 1.0};
//+
Point(33) = {0, 15-R2, a2, 1.0};
//+
Point(34) = {0, 15+R2, a2, 1.0};
//+
Point(35) = {0, 15, 2*R2, 1.0};
//+
Ellipse(36) = {34, 32, 33, 35};
//+
Ellipse(37) = {33, 32, 34, 35};
//+
Line(38) = {34, 29};
//+
Line(39) = {33, 28};
//+
Line(40) = {27, 26};
//+
Circle(42) = {26, 31, 29};
//+
Circle(43) = {27, 30, 28};
//+
Curve Loop(17) = {38, -42, -40, 43, -39, 37, -36};
//+
Plane Surface(17) = {17};

// ---------------------------------------------------------------------------
// Orientation of the PRECODE step faces.
// The PRECODE axis (extrude vectors) and the Bedretto tunnel stay exactly as before.
// Only the start face (Surface 17) is rotated by phi = 15 deg clockwise (seen from +z, in the
// frame before the 43 deg global rotation) about the vertical axis through (x=0, y=15).
// All following faces are extruded from it, so every step face is tilted by the same angle
// (with 20 deg the faces would be perpendicular to the PRECODE axis; with 15 deg they stay 5 deg short of that).
// Use phi = -15*Pi/180 to tilt the faces counter-clockwise instead.
// ---------------------------------------------------------------------------
phi = 15*Pi/180;
//+
Rotate {{0, 0, 1}, {0, 15, 0}, -phi} { Surface{17}; }
//+
Extrude {-3.95, 1.4364846, 0} {
  Surface{17}; }
//first excavation of 3.1 m (with 3.2 m being a distance between the mid point of bedretto and the sidewall of bedretto)
//+
Extrude {-0.94, 0.342020143, 0} {
  Surface{25}; }
//+
Extrude {-1.03, 0.376222158, 0} {
  Surface{33}; }
//+
Extrude {-0.56, 0.205212086, 0} {
  Surface{41}; }
//+
Extrude {-1.13, 0.410424172, 0} {
  Surface{49}; }
//+
Extrude {-1.13, 0.410424172, 0} {
  Surface{57}; }
//+
Extrude {-1.13, 0.410424172, 0} {
  Surface{65}; }
//+
Extrude {-1.13, 0.410424172, 0} {
  Surface{73}; }
//+
Extrude {-1.41, 0.513030215, 0} {
  Surface{81}; }
//+
// Extrude{x1,y1, 0} where x1 is calculated as length of the excavated section*cos(20); y1 is calculated as this is calculated as x1*tg(20) where 20 deg is the rotation angle and x1 is the hypotenuse of the precode tunnel (i.e., 180-20-90=70 deg; 70 deg is the angle between precode and bedretto tunnel)
//+
BooleanDifference{ Volume{2};Volume{3};Volume{4};Volume{5};Volume{6};Volume{7};Volume{8};Volume{9};Volume{10}; Delete; }{ Volume{1}; }
//+
Recursive Delete {
  Point{10}; Point{31}; Point{30}; Point{32}; Point{2}; Point{5}; 
}
//+
Rotate {{0, 0, 1}, {0, 15, 1.5}, 0.750491578} {
    Volume{1}; Volume{2}; Volume{3}; Volume{4}; Volume{5}; Volume{6}; Volume{7}; Volume{8}; Volume{9}; Volume{10};
    Surface{1}; Surface{2}; Surface{3}; Surface{4}; Surface{5}; Surface{6}; Surface{7}; Surface{8}; Surface{9}; Surface{10}; 
    Surface{11}; Surface{12}; Surface{13}; Surface{14}; Surface{15}; Surface{16}; Surface{25}; Surface{26}; Surface{27}; 
    Surface{28}; Surface{29}; Surface{30}; Surface{31}; Surface{32}; Surface{33}; Surface{34}; Surface{35}; Surface{36}; 
    Surface{37}; Surface{38}; Surface{39}; Surface{40}; Surface{41}; Surface{42}; Surface{43}; Surface{44}; Surface{45}; 
    Surface{46}; Surface{47}; Surface{48}; Surface{49}; Surface{50}; Surface{51}; Surface{52}; Surface{53}; Surface{54}; 
    Surface{55}; Surface{56}; Surface{57}; Surface{58}; Surface{59}; Surface{60}; Surface{61}; Surface{62}; Surface{63}; 
    Surface{64}; Surface{65}; Surface{66}; Surface{67}; Surface{68}; Surface{69}; Surface{70}; Surface{71}; Surface{72}; 
    Surface{73}; Surface{74}; Surface{75}; Surface{76}; Surface{77}; Surface{78}; Surface{79}; Surface{80}; Surface{81}; 
    Surface{82}; Surface{83}; Surface{84}; Surface{85}; Surface{86}; Surface{87}; Surface{88}; Surface{89}; Surface{90}; 
    Surface{91}; Surface{92}; Surface{93}; Surface{94}; Surface{95}; Surface{96}; Surface{97}; Surface{98}; Surface{99};
}
//Tunnel azimuth is assumed as 317deg (360deg-43deg); SHmax azi is 292deg (180deg+112deg); the angle between the tunnel and SHmax is then 25 deg (317deg-292deg); we rotate clockwise 43 deg to allign with north
//+
Coherence;
//+
Box(11) = {-160, -155, -101, 320, 340, 205};
//+
BooleanIntersection{ Volume{11}; }{ Volume{1};Volume{2};Volume{3};Volume{4};Volume{5};Volume{6};Volume{7};Volume{8}; Volume{9}; Volume{10}; }
//+
BooleanDifference{ Volume{11}; }{ Volume{1};Volume{2};Volume{3};Volume{4};Volume{5};Volume{6};Volume{7};Volume{8}; Volume{9}; Volume{10}; }
//+
Coherence;
//+
Physical Surface("z_rock_bottom", 386) = {200};
//+
Physical Surface("z_rock_top", 387) = {201};
//+
Physical Surface("x_rock_west", 388) = {196};
//+
Physical Surface("x_rock_east", 389) = {197};
//+
Physical Surface("y_rock_north", 390) = {199};
//+
Physical Surface("y_rock_south", 391) = {198};
//+
Physical Surface("y_bedretto_entrance", 392) = {194};
//+
Physical Surface("y_bedretto_furka", 393) = {195};
//+
Physical Volume("rock_volume", 394) = {12};
//+
Physical Volume("bedretto_volume", 395) = {1};
//+
Physical Surface("bedretto", 396) = {110, 115, 116, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193};
//+
Physical Volume("precode_step1_volume", 397) = {2};
//+
Physical Volume("precode_step2_volume", 398) = {3};
//+
Physical Volume("precode_step3_volume", 399) = {4};
//+
Physical Volume("precode_step4_volume", 400) = {5};
//+
Physical Volume("precode_step5_volume", 401) = {6};
//+
Physical Volume("precode_step6_volume", 402) = {7};
//+
Physical Volume("precode_step7_volume", 403) = {8};
//+
Physical Volume("precode_step8_volume", 404) = {9};
//+
Physical Volume("precode_step9_volume", 405) = {10};
//+
Physical Surface("precode_step1", 406) = {109, 111, 112, 113, 114, 117, 118, 119};
//+
Physical Surface("precode_step2", 407) = {120, 121, 122, 123, 124, 125, 126, 127};
//+
Physical Surface("precode_step3", 408) = {128, 129, 130, 131, 132, 133, 134, 135};
//+
Physical Surface("precode_step4", 409) = {136, 137, 138, 139, 140, 141, 142, 143};
//+
Physical Surface("precode_step5", 410) = {144, 145, 146, 147, 148, 149, 150, 151};
//+
Physical Surface("precode_step6", 411) = {152, 153, 154, 155, 156, 157, 158, 159};
//+
Physical Surface("precode_step7", 412) = {160, 161, 162, 163, 164, 165, 166, 167};
//+
Physical Surface("precode_step8", 413) = {168, 169, 170, 171, 172, 173, 174, 175};
//+
Physical Surface("precode_step9", 414) = {176, 177, 178, 179, 180, 181, 182, 183};
//+
Point(415) = {-8.403, 19.747, 2.404, 1}; 
// borehole mouth
//+
Point(416) = {-9.807, 17.168, 2.127, 1}; 
// int 3 at 2.95 m from borehole mouth
//+
Point(417) = {-11.107, 14.783, 1.870, 1}; 
// int 2 at 5.68 m from borehole mouth
//+
Point(418) = {-12.386, 12.443, 1.617, 1}; 
// int 1 at 8.36 m from borehole mouth
//+
Point(419) = {-12.453, 12.307, 1.604, 1}; 
// borehole end
//+
Line(420) = {415, 416};
//+
Line(421) = {416, 417};
//+
Line(422) = {417, 418};
//+
Line(423) = {418, 419};
//PWP (BPR_08) borehole
//+
Physical Point("Int3", 424) = {416};
//+
Physical Point("Int2", 425) = {417};
//+
Physical Point("Int1", 426) = {418};
//+
Physical Curve("PWP", 427) = {420,421,422,423};
//+
//BPR_05 borehole
Point(428) = {-5.193,16.117,0.304, 1}; 
// BPR_05 borehole mouth
//+
Point(429) = {-22.753,3.037,-1.896, 1}; 
// BPR_05 borehole end
//+
Line(430) = {428, 429};
//+
Physical Curve("BPR05", 431) = {430};
//+
Field[1] = Distance;
//+
Field[1].SurfacesList = {110, 115, 116, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193};
//+
Background Field = 1;
//+
Field[2] = Threshold;
//+
Field[2].DistMax = 10;
//+
Field[2].DistMin = 0.1;
//+
Field[2].SizeMax = 6;
//+
Field[2].SizeMin = 0.04;
//+
Field[2].InField = 1;
//+
Background Field = 2;
//+

Field[3] = Distance;
//+
Field[3].SurfacesList = {109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182};
//+
Background Field = 3;
//+
Field[4] = Threshold;
//+
Field[4].DistMax = 5;
//+
Field[4].DistMin = 2;
//+
Field[4].SizeMax = 2;
//+
Field[4].SizeMin = 0.02;
//+
Field[4].InField = 3;
//+
Background Field = 4;
//+


Field[5] = Distance;
//+
Field[5].PointsList = {415, 416, 417, 418, 419};
//+
Background Field = 5;
//+
Field[6] = Threshold;
//+
Field[6].DistMax = 6;
//+
Field[6].DistMin = 3;
//+
Field[6].SizeMax = 2;
//+
Field[6].SizeMin = 0.02;
//+
Field[6].InField = 5;
//+
Background Field = 6;
//+


Field[7] = Distance;
//+
Field[7].CurvesList = {430};
//+
Background Field = 7;
//+
Field[8] = Threshold;
//+
Field[8].DistMax = 2;
//+
Field[8].DistMin = 2;
//+
Field[8].SizeMax = 2;
//+
Field[8].SizeMin = 0.5;
//+
Field[8].InField = 7;
//+
Background Field = 8;
//+


Field[9] = Min;
//+
Field[9].FieldsList = {2, 4,6,8};
//+
Background Field = 9;
//+

