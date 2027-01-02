-- 640 600
local A=ars; A.cx,A.cy=320,352; local f=string.format
A.stelle(30,640,210); A.isola(212,212,{fondo=90,seme=29}); A.prato(198,198,34,{seme=27,no={{0,0,110}}})
-- the god undone, beside the overturned tub
local q=A.giacente{x=-14,y=10,s=2.9,dir='-y',veste='c',t=0.9,chioma='e',corona=true}
A.tornio(70,-16,0,{{18,0},{26,10},{28,26}},'e',{t=0.2,orli={2,3}}); do local X,Y=A.P(70,-16,26); A.item(160,f('\\path[fill=c3,draw=c4,line width=1] (%.1f,%.1f) ellipse (34 and 19);',X,Y)) end
A.acqua({{70,10},{110,10},{120,50},{86,66},{52,40}},{tinta='c3'})
-- what came out of him: rays, and at their ends the animals
for i,p in ipairs{{-150,-60},{-60,-160},{60,-150},{160,-60},{150,90},{40,150},{-80,150},{-165,60}} do A.item(-5e5,'\\path[draw=c4,line width=1.1,opacity=0.55,dash pattern=on 2 off 5] '..A.tikzpath{{-10,0,0.5},{p[1]*0.82,p[2]*0.82,0.5}}..';') end
A.capra{x=-150,y=-50,s=1.5,dir='-x',t=0.4}; A.leone{x=-50,y=-160,s=1.35,dir='-y'}; A.tigre{x=70,y=-150,s=1.25,dir='-y'}; A.bue{x=160,y=-50,s=1.5,dir='+x',t=1}; A.cavallo{x=150,y=86,s=1.35,dir='+x',corsa=true}; A.capra{x=44,y=150,s=1.45,dir='+y',m='p',t=2}; A.cane{x=-84,y=148,s=1.5,dir='+y',m='p',t=0.4}
-- barley and rice
for i=0,8 do local x,y=-176+(i%3)*13,40+math.floor(i/3)*15; A.nastro({{x,y,0},{x+1,y,20},{x+4,y+3,34}},0.7,'p',{t=2}); A.foglia({x+3,y+2,30},{x+7,y+5,46},2.6,'p5',{d=x+y+40}) end
-- the eagle, which was his courage
A.uccello{x=10,y=-60,z=130,s=2.2,dir='-y',m='e',t=0.4,ali=true,zampe=false,d=500}
A.flush(); A.fine()
