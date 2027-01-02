-- 640 606
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,326
A.stelle(34,640,420)
A.disco(404,166,150,{op=0.26})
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
local function nube(x,y,z,s,d,t) local l={} for i=0,5 do local a=(i*60+15)*pi/180; l[#l+1]={x+30*s*cos(a),y+30*s*sin(a),z-9*s+2*s*sin(i*2.3),(15+2.6*sin(i*1.7))*s} end l[#l+1]={x,y,z-7*s,22*s}; A.chioma(l,'c',{t=t or 0.2,line='c4',d=d}) end
-- Brahmā on his lotus
local bx,by,bz=48,-48,92
nube(bx,by,bz,2.3,-300); for k=0,1 do for i=0,8 do local a=(i+k*0.5)*2*pi/9; local r=(k==0 and 62 or 46); local u=(k==0 and 10 or 26); A.foglia({bx,by,bz+2},{bx+r*cos(a),by+r*sin(a),bz+u},20,'e'..(cos(a)+sin(a)>0 and 4-k or 3-k),{d=-200+(cos(a)+sin(a))*20+k*3,nervo='linea'}) end end
A.persona{x=bx,y=by,z=bz+8,s=2.7,dir=75,veste='p',t=1.6,capo='corona',posa='seduto',dx={14,7,38},sx={12,-5,29},barba='c',d=-150}
-- Indra on a cloud, asking
nube(-70,104,76,1.5,60,-0.3); A.persona{x=-70,y=104,z=78,s=2.15,dir=-38,veste='e',t=0.6,capo='corona',oro='c',dx={14,4,40},sx={10,-6,30},fascia='c',d=100}
local function casa(x,y) A.box(x-17,y-17,0,34,34,24,'p',{dz=-30,t=0.6}); A.item(x+y+8,'\\path[fill=p1,draw=linea,line width=0.6] '..A.tikzpath({{x-6,y+17,0},{x+7,y+17,0},{x+7,y+17,17},{x-6,y+17,17}},true)..';')
  local z1,z2=22,50; local a,b,c,d,e={x-23,y+23,z1},{x+23,y+23,z1},{x+23,y-23,z1},{x-23,y-23,z1},{x,y,z2}; A.item(x+y+20,'\\path[fill=e3,draw=linea,line width=0.7,line join=round] '..A.tikzpath({a,b,e},true)..';\\path[fill=e2,draw=linea,line width=0.7,line join=round] '..A.tikzpath({b,c,e},true)..';') end
-- the places to look in: an empty house on each islet, and one animal
local function isolotto(X,Y,sm,dx,dy,f) local a,b=(X-320)/0.8660254,2*(Y-326); local x,y=(a+b)/2,(b-a)/2; A.isola(60,60,{x=x,y=y,fondo=42,seme=sm,n=14}); f(x,y) end
isolotto(92,470,3,0,0,function(x,y) casa(x-30,y-30); A.bue{x=x+10,y=y+10,s=1.25,dir=-25,m='c',t=0.6} end)
isolotto(246,536,5,0,0,function(x,y) casa(x-30,y-30); local s,a=1.15,'+x' -- the camel
  local d=x+y+40; local function at(f,l,u) return {x+8+s*f*0.9+s*l*-0.43,y+8-s*f*0.43+s*l*0.9,s*u} end local function N(p,w,t,k) local r={} for i,v in ipairs(p) do r[i]=at(v[1],v[2],v[3]) end A.nastro(r,function(u) return s*(w[1]+(w[2]-w[1])*u) end,'e',{t=t,d=d+k}) end
  for i,f in ipairs{-12,11} do N({{f,-4,24},{f,-4,12},{f,-4,1}},{2.6,1.4},-0.6,0.1*i) end local p=at(0,0,29); A.uovo(p[1],p[2],p[3],17*s,7.6*s,8*s,'e',{dir=-25.5,t=0.6,d=d+0.3}); p=at(-1,0,35.5); A.uovo(p[1],p[2],p[3],9.5*s,5.6*s,8.5*s,'e',{dir=-25.5,t=0.6,d=d+0.4}); for i,f in ipairs{-12,12} do N({{f,4,24},{f,4,12},{f,4,1}},{2.8,1.5},0.4,0.4+0.1*i) end
  N({{14,0,29},{22,0,26},{26,0,36},{26,0,47}},{5,2.8},0.6,0.7); p=at(30,0,48); A.uovo(p[1],p[2],p[3],7*s,3.2*s,3.4*s,'e',{dir=-25.5,t=0.8,su=-12,d=d+0.8}); N({{-16,0,31},{-20,0,26},{-20,0,16}},{1.2,0.9},0,0.05) end)
isolotto(402,536,8,0,0,function(x,y) casa(x-30,y-30); asino{x=x+8,y=y+8,s=1.25,dir=115,t=1.5,giu=true} end)
isolotto(552,470,11,0,0,function(x,y) casa(x-30,y-30); A.cavallo{x=x+10,y=y+10,s=1.15,dir=115,m='c',t=0.8} end)
A.flush(); A.fine()
