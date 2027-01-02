-- 640 610
local A=ars; A.cx,A.cy=320,420; local f=string.format
A.stelle(30,640,260); A.luna(96,92,26,{fase=0.45})
A.isola(200,200,{fondo=84,seme=9}); A.monte(-60,-60,0,140,210,{seme=5,n=12,d=-700}); A.monte(-170,40,0,48,70,{seme=8,d=-690}); A.monte(60,-175,0,54,86,{seme=3,d=-695})
-- the fortresses on the ridges
A.mura(-62,-62,196,0.62,{porta='y'}); A.mura(-34,44,84,0.46,{}); A.mura(54,-40,76,0.46,{porta='x'})
-- Śambara falls from the height
A.giacente{x=34,y=30,z=158,s=1.5,dir=20,veste='e',t=-0.2,chioma='e',d=900}; for i=0,3 do local X,Y=A.P(20+i*8,18+i*4,186+i*12); A.item(899,f('\\path[draw=accento,line width=1.1,opacity=0.7] (%.1f,%.1f) -- (%.1f,%.1f);',X,Y,X-3,Y-26)) end
-- Indra on the chariot at the foot of the mountain
A.carro(70,120,0,1.5,'-x'); A.cavallo{x=8,y=112,s=1.25,dir='-x',corsa=true}; local a=A.persona{x=72,y=122,z=20,s=1.8,dir='-x',veste='c',t=0.9,capo='corona',fascia='e',dx={3,11,55},sx={12,-5,36},d=260}; A.folgore(a(3,12,47),a(3,12,70),3,265)
A.prato(180,180,26,{seme=8,no={{70,120,60},{0,110,50}}})
A.flush(); A.fine()
