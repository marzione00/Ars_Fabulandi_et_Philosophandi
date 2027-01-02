-- 640 560
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,342
A.nuvola(110,76,0.9); A.nuvola(540,66,1); A.stormo(330,54,0.9,5)
A.isola(212,212,{fondo=92,seme=52}); A.monte(-150,-150,0,60,104,{neve=true,seme=5,d=-900}); A.monte(-60,-196,0,44,66,{seme=2,d=-899}); A.monte(78,-196,0,36,48,{seme=6,d=-898})
A.prato(196,196,40,{seme=14,no={{0,0,90},{0,90,90},{0,170,80},{-110,30,60}}})
-- the bed left dry, as far as the rim
local function bordo(y,k) return k*(56+6*sin(y*0.03+k)) end
do local L,R={}, {} for i=0,24 do local y=-26+238*i/24; local a,b=bordo(y,-1),bordo(y,1); if A.orlo(a,y) then L[#L+1]={a,y,0.3} end if A.orlo(b,y) then R[#R+1]={b,y,0.3} end end local p={} for _,q in ipairs(L) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end A.item(-8e5,'\\path[fill=p2,draw=c4,line width=1.1] '..A.tikzpath(p,true)..';')
  for i=1,26 do local x,y=-44+((i*37.7)%88),-8+((i*53.1)%196); if A.dentro(x,y*1.06) then if i%4==0 then A.sasso(x,y,0,4+(i%3),{t=0.6}) else local X,Y=A.P(x,y,0.4); A.item(-7.9e5,f('\\path[draw=%s,line width=1,line cap=round,opacity=0.8] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',i%3==0 and 'c4' or 'tenue',X-8,Y+3,X,Y-3,X+8,Y+1)) end end end
  A.acqua({{-20,118},{-4,110},{8,120},{-2,132}},{tinta='c3'}); A.acqua({{24,40},{38,36},{40,48},{28,52}},{tinta='c3'}) end
-- the river held still: it heaps up behind a wall of water
local function h(y) return 8+128*((y+206)/182)^1.9 end
local yw=-24; local top,bot={}, {}; local w1,w2=-58,58
do local t={} for i=0,20 do local y=-200+(yw+200)*i/20; t[#t+1]={w2,y,h(y)} end local p={} for _,q in ipairs(t) do p[#p+1]=q end p[#p+1]={w2,yw,0}; p[#p+1]={w2,-200,0}; A.item(-60,'\\path[fill=c3,draw=ciano,line width=1] '..A.tikzpath(p,true)..';')
  local u={} for i=0,20 do local y=-200+(yw+200)*i/20; u[#u+1]={w1,y,h(y)} end local s={} for _,q in ipairs(t) do s[#s+1]=q end for i=#u,1,-1 do s[#s+1]=u[i] end A.item(-61,'\\path[fill=c4,draw=ciano,line width=0.9] '..A.tikzpath(s,true)..';')
  for k=1,4 do local l={} for i=2,20 do local y=-200+(yw+200)*i/20; l[#l+1]={w1+(w2-w1)*k/5+3*sin(i*0.8+k),y,h(y)+0.5} end A.item(-59,'\\path[draw=c5,line width=1,opacity=0.8] '..A.tikzpath(l)..';') end
  for k=1,4 do local l={} for i=3+k*2,20 do local y=-200+(yw+200)*i/20; l[#l+1]={w2,y,h(y)*(1-k*0.19)+2*sin(i+k)} end A.item(-59,'\\path[draw=c4,line width=1,opacity=0.9] '..A.tikzpath(l)..';') end end
-- the face of the wall, with its crest of foam and the fishes inside
do local H=h(yw); local p={{w1,yw,0}}; for i=0,24 do local u=i/24; p[#p+1]={w1+(w2-w1)*u,yw+5+3*sin(i*1.3),H+7*math.abs(sin(u*pi*4))} end p[#p+1]={w2,yw,0}; A.item(-30,'\\path[fill=c3,draw=ciano,line width=1.2] '..A.tikzpath(p,true)..';')
  for k=1,9 do local x=w1+(w2-w1)*k/10; local l={} for i=0,8 do l[#l+1]={x+3*sin(i*0.9+k*1.7),yw,6+(H-14)*i/8} end A.item(-29,'\\path[draw='..(k%3==0 and 'c5' or 'c4')..',line width='..(k%2==0 and 2.2 or 1.1)..',line cap=round,opacity=0.75] '..A.tikzpath(l)..';') end
  for i=0,7 do local u=(i+0.5)/8; local X,Y=A.P(w1+(w2-w1)*u,yw+6,H+2+6*math.abs(sin(u*pi*4))); A.item(-28,f('\\path[fill=chiaro,opacity=0.9] (%.1f,%.1f) circle (%.1f) (%.1f,%.1f) circle (%.1f);',X,Y,5+(i%3),X+6,Y+5,3.4)) end end
for _,q in ipairs{{-26,40,1,'e'},{20,78,0.85,'c'},{-8,104,0.75,'e'}} do A.pesce{x=q[1],y=yw+2,z=q[2]*0.98,s=0.95*q[3],dir='+x',m=q[4],t=1,d=-27} end
-- Indra holds the current
local at=A.persona{x=-130,y=30,s=2.75,dir=-40,veste='c',t=0.9,capo='corona',fascia='e',dx={17,5,50},sx={16,-6,46},d=40}
do local p=at(20,0,49); local X,Y=A.P(p[1],p[2],p[3]); for k=1,4 do A.item(39,f('\\path[draw=ciano,line width=1.3,line cap=round,opacity=%.2f] (%.1f,%.1f) ++(-34:%d) arc[start angle=-34,end angle=34,radius=%d];',0.95-0.18*k,X-6,Y,8+10*k,8+10*k)) end end
-- the two who could not swim
A.persona{x=-22,y=74,s=1.75,dir='+x',veste='e',t=0.9,capo='capelli',fascia='c',dx={11,5,32},sx={9,-6,40}}; A.persona{x=38,y=70,s=1.8,dir='+x',veste='p',t=1.2,capo='turbante',chioma='e',fascia='e',dx={12,4,36},sx={12,-5,44}}
A.cedro(128,30,0,1.8); A.cespo(112,96,0,1.5); A.sasso(96,120,0,8); A.cespo(-120,110,0,1.5)
A.flush(); A.fine()
