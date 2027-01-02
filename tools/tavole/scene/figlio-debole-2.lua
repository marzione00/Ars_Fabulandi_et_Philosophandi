-- 640 536
local A=ars; A.cx,A.cy=320,330; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.sole(120,112,42); A.nuvola(292,66,0.7)
A.isola(212,212,{fondo=90,seme=14}); local dentro=A.dentro
-- furrows: the ploughed half is turned earth, the other half still has its grass
for k=-8,1 do local t,r={}, {} for i=0,40 do local y=-200+i*10; local x=k*21; if dentro(x,y) and (k<1 or y<-40) then t[#t+1]={x,y,0.2}; r[#r+1]={x+5,y,0.2} end end if #t>1 then A.item(-8e5,'\\path[draw=p1,line width=6,line cap=round] '..A.tikzpath(t)..';\\path[draw=p5,line width=1.6,line cap=round] '..A.tikzpath(r)..';') end end
A.prato(200,200,70,{seme=5,no={{-110,0,112},{-100,110,100},{-100,-110,100},{26,20,70},{26,90,60},{10,-110,60}}})
local tx,ty=G(560,290); A.albero(tx,ty,0,2.1,{storto=5,t=-1}); 
-- the strong ox
local s=3.0; local y0=36
A.bue{x=-34,y=y0,s=s,dir='+y',m='e',t=-0.1,d=-20}
-- the weak one has fallen on its knees: only its veins can be seen
local x1,y1=34,y0+4; local function at(a,l,u) return {x1+s*l,y1+s*a,s*u} end local m,t='c',1.0
local function uo(a,l,u,p,q,r,d,o) o=o or {}; o.dir='+y'; o.t=o.t or t; o.d=d; local c=at(a,l,u); A.uovo(c[1],c[2],c[3],p*s,q*s,r*s,m,o) end
local function na(pts,w,d,o) o=o or {}; o.t=o.t or t; o.d=d; local r={} for i,q in ipairs(pts) do r[i]=at(q[1],q[2],q[3]) end A.nastro(r,type(w)=='function' and function(u) return s*w(u) end or w*s,o.m or m,o) end
na({{-14,-5,18},{-16,-5,10},{-14,-5,1.5}},1.7,100,{t=0}); na({{12,-4,12},{18,-5,3},{8,-5,1.4}},1.6,100,{t=0})
uo(0,0,15.5,19,6.2,6.6,110,{su=-20}); na({{-18,0,22},{-21,1,14},{-20,2,6}},0.9,111)
na({{-14,4,18},{-16,5,10},{-14,5,1.5}},function(u) return 2.5-0.9*u end,112); na({{12,4,12},{19,5,3},{8,5,1.5}},function(u) return 2.1-0.6*u end,112)
for k=0,5 do local a=-9+k*3.6; local z=15.5-a*0.36; na({{a,4.2,z+4.2},{a+0.9,6.1,z+0.4},{a-0.3,5.2,z-3.6}},0.42,113,{m='c',t=-2,line=false}) end
na({{14,0,12},{20,0,10.5},{25,0,8}},function(u) return 4.6-1.2*u end,114); uo(29,0,6.4,7,3.8,4,115,{su=-24}); uo(23.5,4.6,8.5,1.5,3.4,1.4,116,{t=0.4})
na({{26,-2,10},{26,-6,14},{28,-6,19}},function(u) return 1.2-0.8*u end,114.5,{m='p',t=3}); na({{26,2,10},{26,6,14},{28,6,19}},function(u) return 1.2-0.8*u end,117,{m='p',t=3})
-- yoke, beam and plough
A.nastro({{-58,y0+50,96},{0,y0+50,72},{58,y0+50,46}},5,'p',{t=1.9,d=118,curva=false}); A.nastro({{0,y0+48,70},{0,-40,22},{0,-74,4}},4,'p',{t=1.6,d=60,curva=false}); A.nastro({{0,-62,2},{2,-92,40},{2,-104,78}},4,'p',{t=1.6,d=61}); A.foglia({0,-34,-4},{0,-84,10},9,'c4',{d=59,nervo='c5'})
-- the peasant
local pt=A.persona{x=6,y=-130,s=2.75,dir='+y',veste='p',t=1.7,capo='turbante',chioma='c',fascia='e',dx={2,12,60},sx={10,-3,31},d=-60}
A.nastro({pt(1,12,57),pt(5,12.6,70)},1.9,'p',{t=1,d=200,curva=false}); A.nastro({pt(5,12.6,70),pt(13,14,93),pt(31,15,92),pt(43,14,64),pt(45,12.5,27)},function(u) return 1.8-1.2*u end,'e',{t=2,d=201})
A.flush(); A.fine()
