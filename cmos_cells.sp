* Illustrative level-1 models. Replace with foundry PDK models for signoff.
.model NM NMOS (LEVEL=1 VTO=0.45 KP=120u LAMBDA=0.04)
.model PM PMOS (LEVEL=1 VTO=-0.45 KP=50u LAMBDA=0.04)
.subckt inv out a vp vn
Mp out a vp vp PM W=2.4u L=0.18u
Mn out a vn vn NM W=1.2u L=0.18u
.ends inv
.subckt nand out a b vp vn
Mp1 out a vp vp PM W=2.4u L=0.18u
Mp2 out b vp vp PM W=2.4u L=0.18u
Mn1 out a mid vn NM W=2.4u L=0.18u
Mn2 mid b vn vn NM W=2.4u L=0.18u
.ends nand
.subckt nor out a b vp vn
Mp1 mid a vp vp PM W=4.8u L=0.18u
Mp2 out b mid vp PM W=4.8u L=0.18u
Mn1 out a vn vn NM W=1.2u L=0.18u
Mn2 out b vn vn NM W=1.2u L=0.18u
.ends nor
.subckt buf1 out a vp vn
X1 mid a vp vn inv
X2 out mid vp vn inv
.ends buf1
