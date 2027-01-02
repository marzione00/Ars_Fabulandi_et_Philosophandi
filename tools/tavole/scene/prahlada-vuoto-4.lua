-- 640 532
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,338
A.sole(526,142,62); A.nuvola(110,80,0.9); A.nuvola(330,60,0.6)
-- the kingdom, far and high, that stays with the god
A.isola(70,70,{fondo=60,seme=9,x=70,y=-170,z=128})
A.tempio(56,-184,128,1.25)
for _,t in ipairs{{112,-160,1},{96,-120,0.8},{24,-136,0.9},{118,-196,0.9}} do A.tornio(t[1],t[2],128,{{9*t[3],0},{8*t[3],34*t[3]},{11*t[3],36*t[3]},{10*t[3],42*t[3]},{0,62*t[3]}},'c',{t=0.5,orli={3,4}}) end
A.isola(204,180,{fondo=110,seme=8}); A.prato(190,170,40,{no={{-60,30,100},{60,10,70},{130,-50,50}}})
-- the empty house
A.box(-178,-34,0,104,120,104,'p',{}); A.box(-186,-42,104,120,136,10,'e',{dz=60})
A.face({{-74,-10,0},{-74,58,0},{-74,58,88},{-74,-10,88}},'p1',{line='linea',dz=40}); A.box(-74,-14,0,44,76,7,'p',{dz=-20})
A.persona{x=-46,y=24,z=7,s=2.2,dir=8,veste='e',t=0.3,capo='capelli',posa='seduto',dx={13,4,34},sx={12,-5,29},fascia='c',d=60}
A.persona{x=62,y=18,s=2.3,dir=172,veste='c',t=0.5,capo='corona',posa='ginocchio',dx={10,1,36},sx={10,-1,36},fascia='e'}
for _,n in ipairs{{138,-36,22,0.84},{152,-96,58,0.7},{128,-146,94,0.54}} do A.nube(n[1],n[2],n[3],n[4],{t=-0.5}) end
A.flush(); A.fine()
