-- 640 566
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,338
A.sole(84,88,28); A.nuvola(246,62,0.8); A.nuvola(70,250,0.6)
-- the field of the one who toils
A.isola(128,124,{fondo=90,seme=5,x=6,y=176,z=0})
for i=0,4 do local y=112+i*31; A.item(-8e5+i,'\\path[draw=p1,line width=4,opacity=0.6,line cap=round] '..A.tikzpath{{-66,y,0.3},{84,y,0.3}}..'; \\path[draw=linea,line width=0.9,line cap=round] '..A.tikzpath{{-66,y-5,0.3},{84,y-5,0.3}}..';') end
local function spina(x,y,h) A.nastro({{x,y,0},{x+3,y-3,h*0.5},{x-4,y+4,h}},1.5,'p',{t=2}); for k=1,5 do local z=h*k/5.4; local sg=(k%2==0) and 1 or -1; A.foglia({x,y,z},{x+8*sg,y-8*sg,z+7},1.7,'p5',{}) end end
for _,p in ipairs{{-58,142,30},{-36,172,28},{-62,204,26},{-20,236,30},{24,240,26},{70,236,28},{84,174,26},{92,126,28},{50,110,22},{-10,116,24}} do spina(p[1],p[2],p[3]) end
local at=A.persona{x=14,y=168,s=2.35,dir=10,veste='c',t=-0.2,capo='turbante',chioma='e',dx={17,4,50},sx={17,-3,58},fascia='e'}
A.nastro({at(24,1,40),at(20,1,58),at(13,1,86)},2.2,'e',{t=0.2,d=900,curva=false}); A.foglia(at(10,1,86),at(33,1,80),11,'c5',{line='chiaro',w=0.9,d=901,piega=3})
-- the house of the one who does nothing, and Fortune at the door
A.isola(134,130,{fondo=90,seme=3,x=68,y=-88,z=40})
A.albero(56,-184,40,2.2,{d=-200}); A.capanna(-4,-42,40,2.3,{luce=true,porta=50,d=-100})
A.persona{x=150,y=-128,z=40,s=1.7,dir=70,veste='p',t=1,capo='capelli',posa='seduto',dx={10,5,27},sx={10,-5,27},fascia='c'}
local bt=A.persona{x=92,y=-24,z=40,s=1.9,dir=160,veste='e',t=0.8,capo='tiara',dx={13,4,46},sx={11,-5,30},fascia='c'}
local l=bt(15,4,49); A.loto(l[1],l[2],l[3],0.75)
for i,c in ipairs{{120,-30},{128,-46},{142,-38},{150,-56},{164,-50},{136,-62},{168,-72},{154,-80},{178,-60}} do local X,Y=A.P(c[1],c[2],42); A.item(-1e5+c[1]+c[2],string.format('\\path[fill=e3,draw=accento,line width=0.6] (%.1f,%.1f) ellipse (7.4 and 4.4); \\path[fill=e5,draw=accento,line width=0.6] (%.1f,%.1f) ellipse (7.4 and 4.4); \\path[draw=e3,line width=0.7] (%.1f,%.1f) ellipse (4.2 and 2.4);',X,Y+2,X,Y,X,Y)) end
A.flush(); A.fine()
