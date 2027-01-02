-- 640 562
local A=ars; A.cx,A.cy=320,372; local f=string.format
A.sole(112,110,30); A.nuvola(520,80,0.9); A.nuvola(232,62,0.6)
A.isola(205,205,{fondo=90,seme=7,tinta='c2',roccia='p'})
A.monte(-110,-110,0,120,220,{neve=true,seme=3,n=11,m='c',d=-600}); A.monte(-175,-10,0,62,104,{neve=true,seme=6,n=9,m='c',d=-590}); A.monte(0,-170,0,66,120,{neve=true,seme=9,n=9,m='c',d=-595}); A.monte(95,-180,0,42,64,{neve=true,seme=2,m='c',d=-580})
A.cedro(150,-70,0,1.5); A.cedro(178,-20,0,1.2); A.cedro(-150,110,0,1.5)
-- the place where the being was: an empty ring of light, and in it the daughter of the mountain
local X,Y=A.P(30,-30,0); for k=1,4 do A.item(-5e5+k,f('\\path[draw=stella,line width=1,opacity=%.2f] (%.1f,%.1f) ellipse (%.1f and %.1f);',0.9-0.18*k,X,Y,34+k*18,(34+k*18)*0.577)) end
A.persona{x=30,y=-30,s=2.7,dir='+y',veste='e',t=1,capo='tiara',chioma='e',fascia='c',dx={11,7,34},sx={12,-6,40}}
A.persona{x=34,y=118,s=2.2,dir='-y',veste='c',t=0.9,capo='corona',fascia='e',dx={9,2,36},sx={9,-2,36}}
-- footprints behind him
for i=1,6 do local a,b=A.P(36+(i%2)*9,150+i*9,0); A.item(-4e5,f('\\path[fill=c1] (%.1f,%.1f) ellipse (3.6 and 2);',a,b)) end
A.flush(); A.fine()
