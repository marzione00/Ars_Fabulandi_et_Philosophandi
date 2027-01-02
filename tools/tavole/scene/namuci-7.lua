-- 640 560
local A=ars; A.cx,A.cy=320,322; local f=string.format
A.sole(106,86,24); A.nuvola(520,72,0.8)
A.isola(210,210,{fondo=86,seme=27}); A.prato(195,195,34,{seme=23,no={{0,0,140}}}); A.albero(-130,-150,0,2.0,{}); A.cedro(-160,140,0,1.3)
-- the enclosure: a low fence of posts
for i=0,9 do local t=-130+i*28; A.nastro({{-130,t,0},{-130,t,20}},2,'e',{t=-0.4,curva=false}); A.nastro({{t,-130,0},{t,-130,20}},2,'e',{t=-0.4,curva=false}) end
A.nastro({{-130,122,15},{-130,-130,15}},1.1,'e',{t=0.2,curva=false,d=-240}); A.nastro({{-130,-130,15},{122,-130,15}},1.1,'e',{t=0.2,curva=false,d=-239})
A.fuoco(-10,-30,0,1.7); A.ciotola(26,-50,0,1.3,{pieno='c4'}); A.cesta(-46,-6,0,1.1,{pieno='p'})
-- the guests in a half circle; one place is empty, and one guest is not what he seems
for i,g in ipairs{{-100,70,'p'},{-100,24,'c'},{-86,-76,'e'},{-36,-100,'c'},{74,-96,'p'}} do A.persona{x=g[1],y=g[2],s=1.35,dir=(i<=2) and '+x' or '+y',veste=g[3],t=g[3]=='p' and 1.4 or 1,capo=(i==3) and 'turbante' or 'tiara',posa='seduto',dx={12,5,29},sx={12,-5,29}} end
do local X,Y=A.P(14,-100,0.4); A.item(-4e5,f('\\path[fill=e2,draw=accento,line width=1,dash pattern=on 4 off 3] (%.1f,%.1f) ellipse (25 and 14);',X,Y)) end
-- the daughter-in-law looks towards the entrance, her husband beside the fire
A.persona{x=176,y=12,s=1.95,dir='+x',veste='e',t=1,capo='velo',chioma='c',tc=0.4,dx={6,6,56},sx={12,-5,30}}
A.persona{x=44,y=104,s=2.0,dir='-y',veste='c',t=0.9,capo='crocchia',barba='c',fascia='e',dx={13,6,36},sx={12,-5,32}}
A.flush(); A.fine()
