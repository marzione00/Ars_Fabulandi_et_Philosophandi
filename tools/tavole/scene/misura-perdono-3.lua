-- 640 515
local A=ars; A.cx,A.cy=300,330
local L,W,H=190,92,158
-- a long house, clean and silent
A.box(-L,-W,-14,2*L,2*W,14,'p',{dz=-9e5}); A.box(-L-9,-W-9,-14,9,2*W+9,H+14,'p',{dz=-8e5}); A.box(-L,-W-9,-14,2*L,9,H+14,'p',{dz=-8e5})
for i=1,9 do local t=-L+2*L*i/10; A.item(-7e5,'\\path[draw=linea,line width=0.5,opacity=0.5] '..A.tikzpath({{t,-W,0},{t,W,0}})..';') end for i=1,4 do local t=-W+2*W*i/5; A.item(-7e5,'\\path[draw=linea,line width=0.5,opacity=0.5] '..A.tikzpath({{-L,t,0},{L,t,0}})..';') end
local function buco(x,z) local t={} for i=0,23 do local a=i*math.pi/12; t[#t+1]={x+17*math.cos(a),-W,z+17*math.sin(a)} end A.item(-6e5,'\\path[fill=p1,draw=linea,line width=1.2] '..A.tikzpath(t,true)..';') end
-- the serpent has settled within the walls
local B={{-92,112},{-40,66},{24,108},{84,58}}; for _,b in ipairs(B) do buco(b[1],b[2]) end
local function arco(a,b,w) A.nastro({{a[1],-W+2,a[2]},{a[1]+(b[1]-a[1])*0.25,-W+26,(a[2]+b[2])/2+(a[2]-b[2])*0.2-14},{a[1]+(b[1]-a[1])*0.75,-W+26,(a[2]+b[2])/2-(a[2]-b[2])*0.2-18},{b[1],-W+2,b[2]}},w,'c',{t=0.3,d=-5e5}) end
arco(B[2],B[3],11); A.nastro({{84,-W+2,58},{100,-W+22,40},{124,-W+26,46},{140,-W+20,30},{158,-W+24,18}},function(u) return 10*(1-0.85*u) end,'c',{t=0.3,d=-5e5+1})
do local p={{-92,-W+2,112},{-94,-W+30,112},{-97,-W+46,138},{-102,-W+52,172},{-112,-W+62,190},{-124,-W+72,180}}
  A.nastro(p,function(u) if u<0.45 then return 12 end local t=(u-0.45)/0.55; return 12+17*math.sin(math.pi*t)^1.5-3*t end,'c',{t=0.4,d=200})
  A.uovo(-129,-W+77,175,18,12,10,'c',{dir=135,su=-32,t=1.2,d=210}); local X,Y=A.P(-129,-W+77,175)
  A.item(211,string.format('\\begin{scope}[shift={(%.1f,%.1f)}]\\path[fill=accento,draw=chiaro,line width=0.8] (-5,-4) circle (3.4);\\path[fill=p1] (-5,-4) ellipse (1 and 2.6);\\path[draw=accento,line width=1.3,line cap=round,line join=round] (-17,10) .. controls (-21,14) and (-23,14) .. (-25,19) (-25,19) -- (-31,20) (-25,19) -- (-25,26);\\end{scope}',X,Y)) end
-- the master on his seat
A.box(-L+8,-34,0,70,68,8,'p',{dz=-60,t=1}); A.trono(-L+40,0,8,1.5,'+x')
A.persona{x=-L+42,y=0,z=26,s=2.2,dir=0,veste='e',t=0.6,capo='corona',posa='seduto',dx={13,8,38},sx={12,-6,30},fascia='p',d=0}
-- the friends go, and the money too
A.porta(L-8,0,0,1.7,'+x',{})
local k=A.persona{x=100,y=22,s=1.8,dir=0,veste='p',t=1.5,capo='turbante',chioma='c',dx={5,10,24}}; local b=k(5,12,15); A.uovo(b[1],b[2],b[3],11,11,13,'e',{t=0.9,d=260}); A.nastro({k(5,11,24),b},3.4,'e',{t=0.9,d=259})
for i,c in ipairs{{58,40},{36,26},{10,34},{-16,20},{-44,30}} do local X,Y=A.P(c[1],c[2],0); A.item(-6e5+5,string.format('\\path[fill=stella,draw=accento,line width=0.9] (%.1f,%.1f) ellipse (4.4 and 2.6);',X,Y)) end
A.persona{x=34,y=58,s=1.8,dir=0,veste='c',t=0.3,capo='lunghi',dx={10,6,34},fascia='e'}
A.flush(); A.fine()
