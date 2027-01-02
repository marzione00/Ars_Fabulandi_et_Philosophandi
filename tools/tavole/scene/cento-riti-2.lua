-- 640 620
local A=ars; A.cx,A.cy=320,350
local function G(u,v) return v+u/1.732, v-u/1.732 end
local function orlo(r,sd) return function(u,v) local x,y=G(u,v); local a=math.atan2(y,x); local c,s=math.abs(math.cos(a)),math.abs(math.sin(a)); local m=r*(c^2.6+s^2.6)^(-1/2.6)*(1+0.05*math.sin(3*a+sd)+0.035*math.sin(7*a+sd*2.3)+0.02*math.sin(13*a+sd*5)); local q=math.sqrt(x*x+y*y); if q>m then x,y=x*m/q,y*m/q end return x,y end end
A.sole(470,92,38); A.nuvola(150,80,1); A.nuvola(310,62,0.6)
A.isola(210,210,{fondo=100,seme=8})
local x,y=G(-40,-196); A.monte(x,y,0,60,110,{neve=true,seme=3,d=-420}); x,y=G(48,-200); A.monte(x,y,0,46,74,{seme=5,d=-410})
-- the river winds down the whole plain and falls from the edge
local L={{-10,-178,10},{38,-142,13},{70,-106,17},{36,-68,22},{-42,-34,28},{-66,8,36},{-20,56,46},{8,104,54},{10,150,58},{15,230,89}}
local K=orlo(210,8); local l,r={}, {} for i,q in ipairs(L) do l[i]={q[1]-q[3],q[2]}; r[i]={q[1]+q[3],q[2]} end l=A.liscia(l,8); r=A.liscia(r,8)
do local p={} for i=1,#l do local x,y=K(l[i][1],l[i][2]); p[#p+1]={x,y} end for i=0,8 do local x,y=K(-74+178*i/8,230); p[#p+1]={x,y} end for i=#r,1,-1 do local x,y=K(r[i][1],r[i][2]); p[#p+1]={x,y} end A.acqua(p,{tinta='c2',curva=false}) end
do local t,f={},{} for i=0,10 do local x,y=K(-74+178*i/10,230); t[#t+1]={A.P(x,y,0)} end for i,q in ipairs(t) do f[#f+1]=string.format('(%.1f,%.1f)',q[1],q[2]) end for i=#t,1,-1 do f[#f+1]=string.format('(%.1f,%.1f)',t[i][1],t[i][2]+48+((i*37)%19)) end A.item(-8e5,'\\path[fill=c2,draw=c4,line width=0.7] '..table.concat(f,' -- ')..' -- cycle;')
  for i=2,#t-1 do A.item(-8e5+1,string.format('\\path[draw=ciano,line width=0.9,line cap=round,opacity=0.75] (%.1f,%.1f) -- (%.1f,%.1f);',t[i][1],t[i][2]+6,t[i][1],t[i][2]+28+((i*13)%14))) end end
for i,q in ipairs{{40,-140},{60,-104},{20,-60},{-52,-24},{-70,14},{-40,36}} do local X,Y=A.P(G(q[1],q[2])); local w=5+i*1.5; A.item(-8e5+2,string.format('\\path[draw=ciano,line width=1,line cap=round,opacity=0.8] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-w,Y,X-w/3,Y-3,X+w/3,Y+3,X+w,Y)) end
-- extinguished altars on both banks
local function bordo(list,v) for i=1,#list-1 do local a,b=list[i],list[i+1]; if a[2]<=v and b[2]>=v then return a[1]+(b[1]-a[1])*(v-a[2])/(b[2]-a[2]+1e-6) end end end
for i=0,8 do local v=-158+i*29+i*i*0.35; local s=0.52+0.085*i; for k=-1,1,2 do if not (k==1 and i>6) and not (k==-1 and i>7) then local u=bordo(k<0 and l or r,v)+k*(15*s+7); local x,y=G(u,v); A.box(x-9*s,y-9*s,0,18*s,18*s,9*s,'e',{dz=-4*s}); A.box(x-6*s,y-6*s,9*s,12*s,12*s,2*s,'p',{}) local X,Y=A.P(x,y,12*s)
  if (i+k)%3==0 then A.item(x+y+30,string.format('\\path[draw=grigio,line width=1.1,line cap=round,opacity=0.8] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X,Y,X-9*s,Y-14*s,X+10*s,Y-24*s,X-2*s,Y-42*s)) end end end end
-- Balarāma bathes, to the waist in the water
x,y=G(4,84); A.persona{x=x,y=y,z=-50,s=2.7,dir=35,veste='c',t=1.4,capo='capelli',dx={9,1,40},sx={9,-1,40},fascia='e',d=x+y}
local X,Y=A.P(x,y,0); A.item(x+y+1,string.format('\\path[fill=c2] (%.1f,%.1f) ellipse (46 and 15) (%.1f,%.1f) rectangle (%.1f,%.1f); \\path[draw=ciano,line width=1,line cap=round,opacity=0.9] (%.1f,%.1f) arc (172:8:30 and 10) (%.1f,%.1f) arc (165:15:43 and 15);',X,Y+11,X-46,Y+11,X+46,Y+74,X-29.7,Y+5,X-41.5,Y+10))
-- the guide shows the water
x,y=G(142,66); A.persona{x=x,y=y,s=2.0,dir=150,veste='e',t=0.4,capo='turbante',chioma='c',dx={14,6,34},sx={6,-8,24}}
-- clothes and food for those who wait on the bank
x,y=G(-166,84); A.persona{x=x,y=y,s=1.6,dir=-30,veste='p',t=1.2,capo='velo',posa='ginocchio',dx={12,4,34},sx={12,-4,34}}
x,y=G(-110,100); A.box(x-12,y-12,0,24,24,6,'c',{}); A.box(x-11,y-11,6,22,22,6,'e',{}); A.box(x-10,y-10,12,20,20,5,'c',{}); x,y=G(-86,122); A.vaso(x,y,0,1,{m='e',pieno='stella'})
A.flush(); A.fine()
