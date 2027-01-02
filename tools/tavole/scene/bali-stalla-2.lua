-- 640 560
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,352
A.nuvola(118,84,1); A.nuvola(560,70,0.7); A.nuvola(300,46,0.5)
A.isola(206,202,{fondo=100,seme=14})
-- an ass: o.giu lowers the head to the food
local function asino(o) local s=o.s; local a=o.dir*pi/180; local h={cos(a),sin(a)}; local lat={-h[2],h[1]}; if lat[1]+lat[2]<0 then lat={h[2],-h[1]} end local z0=o.z or 0; local m,t=o.m or 'p',o.t or 1.3; local d=o.d or (o.x+o.y+z0+12*s)
  local function at(f,l,u) return {o.x+s*(f*h[1]+l*lat[1]),o.y+s*(f*h[2]+l*lat[2]),z0+s*u} end
  local function add() d=d+0.01; return d end
  local function uovo(f,l,u,x,y,z,mm,tt,su) local p=at(f,l,u); A.uovo(p[1],p[2],p[3],x*s,y*s,z*s,mm,{dir=o.dir,su=su,t=tt,d=add()}) end
  local function nastro(p,w,mm,tt,c) local r={} for i,v in ipairs(p) do r[i]=at(v[1],v[2],v[3]) end A.nastro(r,function(u) return s*w(u) end,mm,{t=tt,d=add(),curva=c}) end
  local function gamba(f,l,tt,k) nastro({{f,l,19},{f+(k or 0)*0.4,l,10},{f+(k or 0),l,2.2}},function(u) return 2.9-1.2*u end,m,tt); uovo(f+(k or 0)+0.5,l,1.4,2.1,1.8,1.5,'p',-2) end
  local w=o.passo or 0; gamba(-13,-4,t-1,w); gamba(12,-4,t-1,-w); nastro({{-16,0,27},{-20,0,22},{-20.5,1,12}},function(u) return 1.1 end,m,t-0.6); uovo(-20.5,1,10,1.6,1.6,3.2,'p',-2)
  uovo(0,0,23,17,7.8,8.2,m,t); gamba(-13,4.4,t,-w); gamba(13,4.4,t,w)
  local function orecchio(p,q,mm) local a1,b1=at(p[1],p[2],p[3]),at(q[1],q[2],q[3]); A.foglia(a1,b1,2.5*s,m..mm,{d=add(),line='linea'}) end
  if o.giu then nastro({{12,0,25},{19,0,23},{25,0,16}},function(u) return 5.8-1.8*u end,m,t); nastro({{11,0,31},{19,0,28.5},{25,0,21.5}},function(u) return 1.9 end,'p',-2); orecchio({24,-2,20},{19,-8,30},'2'); uovo(28.5,0,11.5,8.6,4,4.2,m,t,52); uovo(32.3,0,6.2,3.4,3.5,3.3,'p',3); orecchio({25,2,20},{24,8,31},'4')
  else nastro({{12,0,26},{18,0,34},{22,0,41}},function(u) return 5.8-1.7*u end,m,t); nastro({{8,0,32},{13.5,0,39},{18.5,0,46}},function(u) return 1.9 end,'p',-2); orecchio({21,-2,46},{18,-6,60},'2'); uovo(26.5,0,41,8.8,4,4.3,m,t,-32); uovo(32,0,37.3,3.6,3.6,3.5,'p',3); orecchio({22,2,46},{20,7,60},'4') end
  return at end
-- the deserted room, without its roof
local X0,X1,Y0,Y1=-118,26,20,150; A.box(X0,Y0,0,X1-X0,Y1-Y0,3,'p',{dz=-3000})
A.box(X0-9,Y0-9,0,9,Y1-Y0+9,86,'p',{dz=-420,t=0.6}); A.box(X0,Y0-9,0,62,9,86,'p',{dz=-410,t=0.6}); A.box(X0+96,Y0-9,0,X1-X0-96,9,86,'p',{dz=-400,t=0.6}); A.box(X0+62,Y0-9,70,34,9,16,'p',{dz=-405,t=0.6})
-- the chaff
local function pula(cx,cy,n,r,d) local t='' for i=0,n-1 do local a=i*2.39996; local q=r*math.sqrt(i/n); local x,y=cx+q*cos(a),cy+q*sin(a); local X,Y=A.P(x,y,3+12*math.max(0,1-q/r*1.5)); local b=i*1.7; t=t..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',X-5*cos(b),Y-2.6*sin(b),X+5*cos(b),Y+2.6*sin(b)) end A.item(d,'\\path[draw=accento,line width=1.1,line cap=round] '..t..';') end
A.uovo(-8,112,3,30,30,12,'e',{t=0.2,d=92}); pula(-8,112,70,40,93); pula(-84,120,22,34,-2000); pula(-30,50,16,30,-2000)
asino{x=-70,y=90,z=3,s=2.3,dir=18,t=2.2,giu=true,d=88}
-- Indra on his elephant, with his jewels and his retinue
local ex,ey,es=106,-70,2.35; A.elefante{x=ex,y=ey,s=es,dir=128,m='c',t=0.9,d=60}
A.persona{x=ex,y=ey,z=44*es,s=2,dir=128,veste='e',t=0.6,capo='corona',oro='c',posa='seduto',dx={15,4,40},sx={12,-5,29},fascia='c',d=61}
for _,g in ipairs{{158,-140,'p',1.35},{186,-74,'e',1.4},{176,-6,'p',1.4}} do A.persona{x=g[1],y=g[2],s=g[4],dir=128,veste=g[3],t=0.9,capo='turbante',chioma='c',dx={9,3,44},sx={9,-2,48}} end
-- the parasol carried for the victor
local px,py=160,-122; A.nastro({{px,py,40},{px-14,py-10,196}},2.2,'e',{t=1,d=40,curva=false}); A.tornio(px-14,py-10,176,{{44,0},{40,6},{26,16},{10,23},{2,26},{3,31},{0,36}},'e',{t=1.1,orli={1,2},d=41})
A.prato(196,190,30,{no={{-46,85,105},{100,-50,80},{165,-80,60},{-46,30,80}},seme=2}); A.cespo(-150,-60,0,1.9); A.albero(-96,-130,0,2.1,{storto=4}); A.cespo(150,70,0,1.4)
A.flush(); A.fine()
