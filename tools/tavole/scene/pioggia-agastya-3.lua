-- 640 610
local A=ars; A.cx,A.cy=320,390
local function G(u,v) return v+u/1.732, v-u/1.732 end
A.stelle(24,640,330)
for i=1,5 do A.raw(string.format('\\path[draw=accento,line width=0.8,opacity=%.2f] (320,300) ellipse (%d and %d);',0.75-0.11*i,90+i*40,70+i*34)) end
A.nuvola(128,232,1.35,{tinta='c3'}); A.nuvola(236,130,1.25,{tinta='c3'}); A.nuvola(428,138,1.25,{tinta='c3'})
A.isola(204,204,{fondo=96,seme=13}); A.prato(186,186,8,{no={{0,0,110},{60,60,90}}})
-- the fire, and Agastya who calls
local x,y=G(0,104); A.box(x-20,y-20,0,40,40,9,'e',{dz=-20}); A.fuoco(x,y,9,1.9)
x,y=G(0,40); A.persona{x=x,y=y,s=2.5,dir=45,veste='e',t=0.5,capo='crocchia',barba='p',dx={5,14,58},sx={5,-14,58},fascia='p'}
-- what comes by itself: nymphs, a musician, the tree of the Uttarakurus, the gold, the Law in person
local function aria(X,Y,o) local z=170; local u,v=X-A.cx,Y-A.cy+z; o.x,o.y=G(u,v); o.z=z; o.d=-5e5+Y; return A.persona(o) end
aria(236,126,{s=1.55,dir=20,veste='e',t=0.6,capo='tiara',dx={8,8,58},sx={4,-10,40}})
aria(428,134,{s=1.55,dir=80,veste='c',t=0.9,capo='tiara',dx={6,10,50},sx={8,-9,57}})
local m=aria(128,228,{s=1.55,dir=10,veste='p',t=1.5,capo='capelli',dx={11,3,26},sx={12,-5,38}})
A.nastro({m(4,8,18),m(12,2,30),m(17,-6,44)},2.2,'e',{t=1.6,d=-4e5,curva=false}); local q=m(5,8,19); A.palla(q[1],q[2],q[3],8,'e',{t=0.6,d=-4e5+1}); q=m(17,-6,43); A.palla(q[1],q[2],q[3],5,'e',{t=1,d=-4e5+1})
x,y=G(-196,10); A.albero(x,y,0,1.9,{m='e',t=0.4,storto=3}); for _,k in ipairs{{-14,92},{12,100},{2,76},{24,82},{-26,78}} do local X,Y=A.P(x,y,k[2]); A.item(x+y+200,string.format('\\path[fill=stella] (%.1f,%.1f) circle (2.6);',X+k[1],Y)) end
x,y=G(182,-2); local X,Y=A.P(x,y,128); for i=1,3 do A.item(-6e5,string.format('\\path[draw=ciano,line width=1,opacity=%.2f] (%.1f,%.1f) circle (%d);',1-0.22*i,X,Y,18+i*9)) end
A.persona{x=x,y=y,s=2.35,dir=110,veste='c',t=1.3,capo='corona',dx={13,4,34},sx={11,-5,32},fascia='e'}
for i,k in ipairs{{-78,-34,1.5},{82,-40,1.6}} do x,y=G(k[1],k[2]); A.vaso(x,y,0,k[3],{m='e',t=0.9,pieno='stella'}) end
-- the priests touch nothing
x,y=G(-104,112); A.persona{x=x,y=y,s=1.55,dir=-90,veste='c',t=0.2,capo='capelli'}
x,y=G(104,112); A.persona{x=x,y=y,s=1.55,dir=180,veste='p',t=1.4,capo='crocchia'}
A.flush(); A.fine()
