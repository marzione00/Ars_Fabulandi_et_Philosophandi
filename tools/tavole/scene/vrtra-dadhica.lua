-- 640 560
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,340
A.sole(540,104,34); A.nuvola(110,96,0.9); A.nuvola(330,60,0.6)
A.isola(200,200,{fondo=100,seme=8})
-- the Sarasvatī crosses the near corner
A.acqua({{-176,112},{-112,100},{-20,122},{80,102},{178,76},{176,116},{90,142},{-10,164},{-104,146},{-160,150}},{tinta='c3'}); A.onde(0,122,150,9,{keep=function(x,y) return y>108+10*sin(x*0.03) and y<134 and math.abs(x)<150 end})
A.prato(188,188,46,{no={{-60,-50,70},{40,40,60},{0,128,46},{-100,128,46},{100,110,46}}})
A.capanna(-130,-40,0,1.7,{porta=30}); A.albero(34,-150,0,2.3,{storto=-4}); A.albero(128,-120,0,1.8,{storto=4,t=-0.5}); A.palma(-160,60,0,1.3)
-- Dadhīca, in his own light
local X,Y=A.P(-50,-50,52); for k=3,1,-1 do A.item(-120,string.format('\\path[draw=stella,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',0.75-0.17*k,X,Y,40+k*17)) end
for i=0,15 do local a=i*pi/8; A.item(-119,string.format('\\path[draw=accento,line width=1,line cap=round,opacity=0.7] (%.1f,%.1f) -- (%.1f,%.1f);',X+62*cos(a),Y+62*sin(a),X+(84+(i%2)*14)*cos(a),Y+(84+(i%2)*14)*sin(a))) end
A.persona{x=-50,y=-50,s=2.5,dir=45,veste='p',t=2.2,tp=2.2,capo='crocchia',chioma='c',tc=0.6,barba='c',posa='seduto',dx={12,5,29},sx={12,-5,29}}
-- the gods bow
A.persona{x=42,y=42,s=1.6,dir='-x',veste='c',t=0.4,capo='corona',posa='ginocchio',dx={9,2,38},sx={9,-2,38},fascia='e'}
A.persona{x=-38,y=82,s=1.45,dir='-y',veste='e',t=0.2,capo='tiara',dx={9,1,36},sx={9,-1,36}}
A.persona{x=92,y=-30,s=1.5,dir='-x',veste='c',t=-0.2,capo='corona',oro='c',dx={9,1,36},sx={9,-1,36}}
A.persona{x=112,y=34,s=1.45,dir='-x',veste='e',t=-0.4,capo='velo',chioma='c',dx={9,1,36},sx={9,-1,36}}
A.cervo{x=-20,y=-170,s=1.0,dir='+x',d=-250}; A.uccello{x=164,y=-50,z=0,s=1.3,dir='+y',m='c',cresta=true}
A.flush(); A.fine()
