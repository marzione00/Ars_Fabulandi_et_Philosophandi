-- 640 530
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,326
A.sole(92,82,30); A.luna(548,82,28)
A.isola(216,216,{fondo=70,seme=5,tinta='c2'}); A.onde(0,0,210,60,{keep=function(a,b) return A.orlo(a*1.06,b*1.06) and a*a+b*b>186^2 end})
A.isola(176,176,{fondo=14,seme=8,z=6,x=0,y=0,ruvido=0.07}); A.prato(160,160,26,{z=6,seme=4,no={{0,0,80},{114,70,50}}})
-- the middle of the world
A.monte(-14,-14,6,64,176,{neve=true,seme=4,n=11,d=-60}); A.monte(34,-54,6,36,74,{seme=6,d=-52}); A.monte(20,26,6,24,36,{seme=9,n=7,d=-20})
-- the altars, one where the peg fell each time
local R=134; local function pos(g) local a=g*pi/180; return R*cos(a),R*sin(a) end
local G={100,132,164,196,228,262,296,326,354}
for i,g in ipairs(G) do local x,y=pos(g); A.box(x-11,y-11,6,22,22,6,'e',{dz=-14}); A.box(x-7.5,y-7.5,12,15,15,4,'e',{dz=-4}); local X,Y=A.P(x,y,16); local d=x+y+20
  A.item(d,f('\\path[fill=e3,draw=accento,line width=0.9] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;\\path[fill=chiaro] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',X,Y,X-10,Y-1,X-6,Y-12,X+1,Y-25,X+3,Y-14,X+11,Y-4,X,Y-1,X-4,Y-1,X-3,Y-7,X,Y-13,X+2,Y-7,X+4,Y-2)) end
-- the leaps of the peg round the earth
local function salto(a,b,hh,op) local t={} for i=0,18 do local u=i/18; local x,y=pos(a+(b-a)*u); t[#t+1]={x,y,30+hh*4*u*(1-u)} end return t end
for i=1,#G-1 do local a,b=G[i],G[i+1]; if b<a then b=b+360 end local t=salto(a,b,26); local m=(a+b)/2*pi/180; A.item(R*(cos(m)+sin(m))+30,'\\path[draw=accento,line width=1.3,dash pattern=on 3pt off 5pt,line cap=round] '..A.tikzpath(t)..';') end
-- Bali throws it again
local bx,by=114,70; A.item(-5e5,'\\path[fill=p4,draw=linea,line width=0.7] '..A.tikzpath((function() local t={} for i=0,23 do local a=i*pi/12; t[#t+1]={bx+34*cos(a),by+34*sin(a),6.4} end return t end)(),true)..';')
local at=A.persona{x=bx,y=by,z=6,s=2.75,dir=138,veste='e',t=0.9,capo='corona',oro='c',fascia='c',dx={15,6,50},sx={-7,-10,34},d=320}
do local P={at(4,-7,40.5),at(7,-4,34),at(8.5,0,30),at(7.5,5,32),at(3,9,40.5)}; A.ghirlanda(P,5,'c',{d=321,n=3}) end
do local p=at(18,6,52); local PX,PY=A.P(p[1],p[2],p[3]); local e1,e2=pos(100); local EX,EY=A.P(e1,e2,46); local L=A.liscia({{PX,PY},{PX-40,PY-22},{PX-86,PY+2},{EX+12,EY-18},{EX,EY}},8); A.item(330,'\\path[draw=accento,line width=1.5,dash pattern=on 3pt off 5pt,line cap=round] '..A.tikzpath(L)..';')
  local X,Y=PX-82,PY-1; for k=1,3 do A.item(331,f('\\path[draw=accento,line width=0.8,opacity=%.2f] (%.1f,%.1f) circle (%d);',0.8-0.2*k,X,Y,16+8*k)) end
  A.nastro({{X-19,Y+10},{X+18,Y-11}},function(u) return 6.4-3*u end,'p',{t=3.2,curva=false,d=332,line='chiaro'}) end
A.flush(); A.fine()
