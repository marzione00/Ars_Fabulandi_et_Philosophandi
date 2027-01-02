-- 640 556
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,360
-- the road of the sun, which never stops at noon
local function via(a) return 320-286*cos(a),330-262*sin(a) end
local t={} for i=0,60 do local X,Y=via(pi*i/60); t[#t+1]={X,Y} end A.raw('\\path[draw=accento,line width=1,dash pattern=on 2pt off 6pt,line cap=round,opacity=0.8] '..A.tikzpath(t)..';')
for i,a in ipairs{0.50,0.86,1.20,1.94,2.28,2.64} do local X,Y=via(a); A.raw(string.format('\\path[fill=e4,draw=accento,line width=0.8,opacity=%.2f] (%.1f,%.1f) circle (15);',0.62-0.34*math.abs(a-pi/2),X,Y)) end
A.sole(320,68,31)
A.isola(206,198,{fondo=92,seme=17})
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

-- the road to the south
local L,R={}, {} for i=0,20 do local u=i/20; local x=-40+34*u-40*sin(u*3); local y=-44+236*u; local w=7+13*u; L[#L+1]={x-w,y,0.3}; R[#R+1]={x+w,y,0.3} end local p={} for _,q in ipairs(L) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end A.item(-8e5,'\\path[fill=p4,draw=linea,line width=0.7,opacity=0.8] '..A.tikzpath(p,true)..';')
asino{x=-42,y=106,s=2.7,dir=84,t=2.3,passo=4}
-- the empty house, its door open
A.capanna(-64,-84,0,1.9,{porta=60}); 
-- Indra rises on the clouds
for i,q in ipairs{{84,22,6,0.9},{112,-22,44,1.05},{122,-78,96,1.3}} do A.nube(q[1],q[2],q[3],q[4],{d=-100+i,t=(i-3)*0.3}) end
local ex,ey,ez,es=110,-66,102,1.75; A.elefante{x=ex,y=ey,z=ez,s=es,dir=-44,m='c',t=1.2,d=120}
A.persona{x=ex,y=ey,z=ez+44*es,s=1.6,dir=-44,veste='e',t=0.6,capo='corona',oro='c',posa='seduto',dx={14,4,38},sx={12,-5,29},fascia='c',d=121}
A.cedro(-160,20,0,1.9); A.cespo(128,92,0,1.7); A.sasso(60,150,0,8); A.sasso(74,160,0,5)
A.prato(196,186,34,{no={{-40,100,70},{-60,-60,50},{90,-20,40},{-40,20,40},{-40,170,40}},seme=8})
A.flush(); A.fine()
