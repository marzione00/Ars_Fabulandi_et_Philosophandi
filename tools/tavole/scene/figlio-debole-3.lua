-- 640 606
local A=ars; A.cx,A.cy=320,410; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.isola(210,210,{fondo=90,seme=9,tinta='p2'}); local dentro=A.dentro
-- Indra above the bank of clouds lets the rain fall
local function nube(t0,d,t) local l={} for i,q in ipairs(t0) do local x,y=G(q[1],q[2]); l[i]={x,y,0,q[3]/1.2247} end A.chioma(l,'c',{t=t,line='c4',d=d}) end
nube({{60,120,38},{120,92,46},{196,104,44},{452,104,46},{528,90,48},{592,120,40}},-9e5+1,-1.6)
local ix,iy=G(320,176); A.persona{x=ix,y=iy,s=2.25,dir=45,veste='e',t=0.6,capo='corona',fascia='c',dx={7,17,35},sx={7,-17,35},d=-8.99e5}
nube({{40,150,32},{100,142,38},{168,150,40},{238,154,38},{318,162,40},{396,152,40},{470,148,42},{544,144,38},{604,152,30}},-8.98e5,-1.0)
-- the rain, behind the figures
do local t={} for i=1,230 do local X=14+(i*67.3)%616; local Y=186+(i*41.9)%390; local l=12+(i%4)*4; t[#t+1]=f('(%.0f,%.0f) -- (%.0f,%.0f)',X,Y,X-l*0.3,Y+l) end A.item(-5e5,'\\path[draw=c4,line width=1,line cap=round,opacity=0.75] '..table.concat(t,' ')..';') end
-- the furrows are already mud and water
for k=-6,6 do local t={} for i=0,40 do local y=-200+i*10; local x=k*28+3*sin(i*0.9+k); if dentro(x,y) then t[#t+1]={x,y,0.2} end end if #t>1 then A.item(-8e5,'\\path[draw=p1,line width=5,line cap=round] '..A.tikzpath(t)..';\\path[draw=c3,line width=1.6,line cap=round] '..A.tikzpath(t)..';') end end
local function pozza(X,Y,a,b) local q=a*0.15 local t={} local x,y=G(X,Y); for i=0,11 do local u=i*pi/6; local r=1+0.13*sin(3*u+X); t[#t+1]={x+a*r*cos(u),y+b*r*sin(u)} end A.acqua(t,{d=-7e5}); A.item(-6.9e5,f('\\path[draw=c5,line width=0.9,opacity=0.8] (%.1f,%.1f) ellipse (%.1f and %.1f) (%.1f,%.1f) ellipse (%.1f and %.1f);',X+q,Y,a*0.55,a*0.27,X+q,Y,a*0.25,a*0.12)) end
pozza(246,496,34,24); pozza(372,536,30,20); pozza(196,410,22,15); pozza(330,392,20,14)
-- the plough left in the middle of the field
local ax,ay=G(286,452); A.foglia({ax,ay+14,-4},{ax,ay-34,12},9,'c4',{nervo='c5',d=ax+ay-10}); A.nastro({{ax,ay+118,8},{ax,ay+40,20},{ax,ay-22,8}},4.6,'p',{t=2,curva=false,d=ax+ay}); A.nastro({{ax,ay-10,4},{ax+2,ay-42,44},{ax+2,ay-54,82}},4.4,'p',{t=2,d=ax+ay+1}); A.nastro({{ax-44,ay+112,9},{ax+44,ay+124,9}},5,'e',{t=1,curva=false,d=ax+ay+40})
-- the two oxen, free, under the tree: the weak one lies down
local tx,ty=G(508,392); A.albero(tx,ty,0,3.1,{storto=-4,t=-1})
local bx,by=G(456,430); A.bue{x=bx,y=by,s=2.25,dir='+y',m='e',t=-0.1}
local x1,y1=G(494,500); local s=2.5; local D=x1+y1+60; local function at(a,l,u) return {x1+s*l,y1+s*a,s*u} end
local function uo(a,l,u,p,q,r,d,o) o=o or {}; o.dir='+y'; o.t=o.t or 1; o.d=D+d; local c=at(a,l,u); A.uovo(c[1],c[2],c[3],p*s,q*s,r*s,'c',o) end
local function na(pts,w,d,o) o=o or {}; o.t=o.t or 1; o.d=D+d; local r={} for i,q in ipairs(pts) do r[i]=at(q[1],q[2],q[3]) end A.nastro(r,type(w)=='function' and function(u) return s*w(u) end or w*s,o.m or 'c',o) end
uo(0,0,8,19,7.6,7.4,0); na({{-18,1,9},{-23,6,4},{-20,10,1}},0.9,1); na({{13,-4,4},{20,-6,2},{14,-8,1.3}},1.7,0.5,{t=0}); na({{-11,6,6},{-4,11,2},{-13,12,1.4}},function(u) return 3-1.2*u end,2); na({{11,5,5},{18,9,2},{9,10,1.3}},function(u) return 2.2-0.7*u end,2)
for k=0,4 do local a=-5+k*3.6; na({{a,5.2,12.6},{a+0.8,7.5,8.6},{a,7.2,4.6}},0.4,1.5,{t=-2,line=false}) end
na({{14,0,11},{19,0,16},{23,0,18}},function(u) return 5-1.4*u end,3); uo(27,0,17,7,3.9,4.1,4,{su=-26}); uo(21.6,5,17.6,1.5,3.4,1.4,5,{t=0.4}); na({{24,-2,20},{24,-6,24},{26,-6,29}},function(u) return 1.2-0.8*u end,3.5,{m='p',t=3}); na({{24,2,20},{24,6,24},{26,6,29}},function(u) return 1.2-0.8*u end,6,{m='p',t=3})
-- the peasant runs to his hut
local hx,hy=G(106,372); A.capanna(hx,hy,0,2.0,{luce=true,porta=25})
local px,py=G(196,452); A.persona{x=px,y=py,s=2.0,dir=170,veste='p',t=1.9,capo='turbante',chioma='e',fascia='e',dx={12,7,50},sx={14,-4,34}}
A.flush(); A.pioggia(10,632,210,560,46); A.fine()
