-- 640 548
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,350
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
-- before the sun
for k=3,1,-1 do A.raw(string.format('\\path[fill=e4,opacity=%.2f] (480,226) ellipse (%.1f and %.1f);',0.06+0.02*(4-k),46+34*k,40+30*k)) end
A.stelle(34,460,200); A.luna(92,84,28,{fase=0.4})
A.isola(208,204,{fondo=96,seme=19})
-- the swept court: the marks of the broom
local t='' for k=0,8 do for j=0,2 do local a0=-0.5+j*0.95+k*0.11; local r=92+13*k; local p={} for i=0,8 do local a=a0+0.7*i/8; local x,y=-58+r*cos(a),-58+r*sin(a); if math.abs(x)^2.6+math.abs(y)^2.6<184^2.6 then p[#p+1]={x,y,0.4} end end if #p>2 then t=t..A.tikzpath(p)..' ' end end end A.item(-8e5,'\\path[draw=e3,line width=1,line cap=round,opacity=0.9] '..t..';')
A.capanna(-88,-88,0,3,{luce=true,porta=45})
-- Fortune stands at the door of the house
local sx,sy=-26,-26; local X,Y=A.P(sx,sy,78); for k=0,2 do A.item(-20+k,string.format('\\path[draw=accento,line width=%.1f,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',1.2-0.25*k,0.9-0.25*k,X,Y,40+11*k)) end A.item(-21,string.format('\\path[fill=chiaro,opacity=0.16] (%.1f,%.1f) circle (40);',X,Y))
A.persona{x=sx,y=sy,s=2.1,dir=45,veste='c',t=1.3,capo='tiara',dx={10,8,38},sx={10,-8,38},fascia='e',d=0}
-- somebody sweeps, everybody eats in company
local at=A.persona{x=132,y=-64,s=1.9,dir=128,veste='e',t=0.4,capo='velo',chioma='c',dx={12,4,34},sx={13,-3,27}}
A.nastro({at(8,2,44),at(19,1,9)},1.9,'p',{t=2,d=300,curva=false}); for i=-3,3 do A.foglia(at(18.6,1,11),at(24+math.abs(i)*-0.4,1+i*2.1,0.5),2.2,'e5',{d=301+i*0.01,line='linea'}) end
local cx,cy=6,122; A.tornio(cx,cy,0,{{10,0},{24,7},{28,15},{26,18}},'p',{t=1.6,orli={3},d=cx+cy+18}); A.item(cx+cy+19,'\\path[fill=e5,draw=linea,line width=0.6] '..A.tikzpath(A.ring(cx,cy,17,23,0,360,24),true)..';')
A.persona{x=cx-52,y=cy-8,s=1.75,dir=8,veste='p',t=1.2,capo='turbante',chioma='e',posa='seduto',dx={15,4,29},sx={12,-5,29}}
A.persona{x=cx-4,y=cy-58,s=1.75,dir=85,veste='c',t=0.2,capo='capelli',posa='seduto',dx={12,5,31},sx={14,-4,29}}
A.persona{x=cx+54,y=cy-18,s=1.75,dir=165,veste='e',t=-0.2,capo='velo',chioma='p',tc=1,posa='seduto',dx={14,4,30},sx={12,-5,29}}
-- the milk, covered
A.vaso(150,58,0,2.7,{m='c',pieno='c4',t=0.2}); A.tornio(150,58,47,{{16,0},{17,2},{12,7},{3,10},{3.4,14},{0,16}},'e',{t=1,orli={1,2},d=262})
A.vaso(184,16,0,1.5,{m='e',pieno='e2'}); A.tornio(184,16,26,{{9,0},{9.4,1.5},{5,4},{1.6,6},{0,8}},'c',{t=1,orli={1,2},d=262})
A.cedro(-60,-186,0,1.7); A.cespo(-176,10,0,1.6); A.cespo(-172,48,0,1.2)
A.flush(); A.fine()
