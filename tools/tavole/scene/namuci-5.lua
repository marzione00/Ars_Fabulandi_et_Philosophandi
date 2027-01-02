-- 640 640
local A=ars; A.cx,A.cy=320,470; local f=string.format
A.stelle(44,640,420); A.disco(320,250,210,{op=0.28}); A.luna(540,90,24,{fase=0.35}); A.sole(98,100,24)
-- the earth is small under him
A.isola(120,120,{fondo=70,seme=5}); A.prato(108,108,24,{seme=3,no={{0,0,58}}}); A.monte(-88,-60,0,26,36,{seme=3}); A.monte(70,-84,0,24,30,{seme=6}); A.cedro(-92,20,0,0.8); A.cedro(-80,48,0,0.7); A.capanna(20,92,0,0.5,{}); A.capanna(60,76,0,0.45,{})
-- Indra, filled with soma, goes beyond the sky and the earth; he holds the earth and wonders where to put it
local a=A.persona{x=0,y=0,s=5.6,dir=45,veste='c',t=0.9,capo='corona',fascia='e',dx={7,14,44},sx={6,-14,40}}
local p=a(7,15,45.5); A.ciotola(p[1],p[2],p[3],2.3,{pieno='c5',d=600})
local q=a(6,-15,43); A.palla(q[1],q[2],q[3]+6,19,'p',{t=1,d=600}); local X,Y=A.P(q[1],q[2],q[3]+6); A.item(640,f('\\path[draw=c4,line width=1,opacity=0.9] (%.1f,%.1f) ellipse (34 and 10);',X,Y))
for i=0,5 do local X,Y=A.P(p[1],p[2],p[3]+18); local b=(-0.9+i*0.36); A.item(590,f('\\path[fill=c5] (%.1f,%.1f) circle (%.1f);',X+46*math.sin(b),Y-10-30*math.cos(b),2.2+(i%2))) end
A.flush(); A.fine()
