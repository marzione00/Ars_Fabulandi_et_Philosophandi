-- 640 600
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,330
A.stelle(90,640,330); A.raw('\\path[draw=ciano,line width=0.9,opacity=0.55,dash pattern=on 3 off 4] (486,92) circle (38);')
A.isola(200,200,{fondo=110,seme=12,tinta='p2'})
A.monte(-150,-120,0,60,96,{seme=5,n=9,d=-400}); A.cedro(-100,-160,0,1.5); A.cedro(-60,-172,0,1.2); A.albero(150,-130,0,1.7)
A.acqua({{-170,60},{-130,40},{-96,60},{-104,96},{-146,104}},{tinta='c3'})
-- drops of the moon in the grass and in the pool
local s='' for i=1,64 do local x,y=-178+((i*83.3)%356),-178+((i*131.7)%356); if A.dentro(x,y) and not ((x+60)^2+(y+70)^2<60^2) then local X,Y=A.P(x,y,2); s=s..string.format('(%.1f,%.1f) circle (%.1f) ',X,Y,1.5+(i%3)*0.9) end end A.item(-6.5e5,'\\path[fill=ciano] '..s..';')
A.prato(184,184,60,{no={{-60,-70,70},{-130,70,46}}})
-- the house of one night: Agni and Indra by the fire
A.capanna(-70,-96,0,1.9,{luce=true,porta=52}); A.fuoco(-6,-34,0,1.2)
A.persona{x=-44,y=-8,s=1.35,dir='-y',veste='p',t=0.9,capo='corona',posa='seduto',dx={11,4,30},sx={11,-4,30}}
A.persona{x=30,y=-62,s=1.45,dir='-x',veste='e',t=0.9,capo='crocchia',chioma='e',posa='seduto',dx={13,4,33},sx={12,-4,30}}
-- the cows
A.bue{x=36,y=70,s=1.75,dir='+x',m='c',t=1.1,testa=13}; A.bue{x=-70,y=112,s=1.45,dir='-y',m='p',t=1.2,testa=13}; A.bue{x=130,y=6,s=1.4,dir='+y',m='e',t=0.5,testa=13}; A.bue{x=112,y=128,s=1.25,dir='-x',m='c',t=0.6}
A.flush(); A.fine()
