-- 640 520
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,334
A.sole(560,82,30); A.nuvola(420,60,0.8); A.nuvola(70,130,0.8); A.nuvola(214,74,0.6)
A.isola(204,196,{fondo=90,seme=15}); A.prato(194,186,22,{no={{10,50,120},{130,-110,50}}})
A.capanna(-90,-130,0,2.3,{luce=true,porta=50});
-- he who speaks first, and those who turn to him
A.persona{x=6,y=46,s=2.35,dir=45,veste='c',t=0.6,capo='capelli',dx={5,17,45},sx={5,-17,45},fascia='e'}
for k=1,3 do local p={} for i=0,40 do local u=i*pi/20; p[#p+1]={6+(20+17*k)*cos(u),46+(20+17*k)*sin(u),0.4} end A.item(-7.8e5,'\\path[draw=accento,line width='..(1.8-0.35*k)..',opacity='..(0.85-0.2*k)..'] '..A.tikzpath(p,true)..';') end
local gente={{-82,66,'e','capelli',-12},{-70,140,'p','turbante',-50},{20,148,'e','velo',-95},{118,34,'e','turbante',170},{10,-72,'p','velo',80}}
for i,g in ipairs(gente) do A.persona{x=g[1],y=g[2],s=1.55,dir=g[5],veste=g[3],t=g[3]=='p' and 1.1 or 0.1,capo=g[4],chioma=(g[4]=='velo' or g[4]=='turbante') and ((i%2==0) and 'c' or 'c') or 'e',dx={12,6,40},sx={12,-6,40}} end
-- the gift made with bad grace
A.tornio(128,-120,0,{{30,0},{32,5},{30,9}},'p',{t=1.5,orli={1,2}}); A.vaso(118,-132,9,1.3,{m='c',pieno='c5'}); A.vaso(142,-124,9,1.2,{m='e',pieno='e5'}); A.vaso(124,-106,9,1.1,{m='e',pieno='chiaro'})
local at=A.persona{x=98,y=-88,s=1.9,dir=-35,veste='e',t=-0.5,capo='corona',largo=1.2,dx={-13,10,33},sx={3,-8,22},fascia='c'}; local m=at(-15,11,31); A.vaso(m[1],m[2],m[3],0.8,{m='c',pieno='c5'})
A.flush(); A.fine()
