-- 640 574
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,404
A.stelle(34,640,300)
-- her light
local LX,LY=262,196; for k=4,1,-1 do A.raw(string.format('\\path[fill=e4,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',0.05+0.022*(5-k),LX,LY,44+25*k)) end
local r='' for i=0,35 do local a=i*pi/18; local q=(i>21 and i<33) and 122 or (i%3==0) and 166 or (i%3==1) and 142 or 132; r=r..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',LX+110*cos(a),LY+110*sin(a),LX+q*cos(a),LY+q*sin(a)) end A.raw('\\path[draw=accento,line width=1.1,line cap=round,opacity=0.8] '..r..';')
A.isola(196,182,{fondo=84,seme=21})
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
-- the frame of the stable and the edge of its straw roof
for _,q in ipairs{{-176,12},{12,-176}} do A.tornio(q[1],q[2],0,{{10,0},{9,7},{7,12},{7,256}},'p',{t=0.9,d=-400}) end
local a,b={A.P(-198,34,250)},{A.P(34,-198,250)}; local f=string.format('\\path[fill=p4,draw=linea,line width=0.8] (%.1f,%.1f) rectangle (%.1f,%.1f);',a[1],a[2],b[1],b[2]+13); local o={} for i=0,40 do o[#o+1]={a[1]-12+(b[1]-a[1]+24)*i/40,a[2]+4+5*(i%2)+2*sin(i*1.9)} end o[#o+1]={b[1]-22,a[2]-34}; o[#o+1]={a[1]+22,a[2]-34}
f=f..'\\path[fill=e2,draw=accento,line width=0.9,line join=round] '..A.tikzpath(o,true)..';\\path[draw=linea,line width=0.7] ' for i=1,19 do local u=i/20; f=f..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',a[1]+24+(b[1]-a[1]-48)*u,a[2]-32,a[1]-10+(b[1]-a[1]+20)*u,a[2]+2) end A.item(-390,f..';')
local function pula(cx,cy,n,r,d) local t='' for i=0,n-1 do local a=i*2.39996; local q=r*math.sqrt((i+0.5)/n); local X,Y=A.P(cx+q*cos(a),cy+q*sin(a),0.4); local b=i*1.7; t=t..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',X-6*cos(b),Y-3*sin(b),X+6*cos(b),Y+3*sin(b)) end A.item(d,'\\path[draw=accento,line width=1.1,line cap=round] '..t..';') end
pula(6,24,84,150,-7e5)
-- the ass
local at=asino{x=-34,y=54,s=3.3,dir=-42,t=2.2,d=100}
-- the radiant woman rises from his body
local b=at(-2,0,24); local zx,zy,zz=b[1],b[2],118
local X,Y=A.P(b[1],b[2],b[3]); local Z=select(2,A.P(zx,zy,zz+6)); A.item(139,string.format('\\path[fill=chiaro,opacity=0.55] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',X-5,Y,X-8,Y-26,X-30,Y-34,X-29,Z,X+29,Z,X+30,Y-34,X+8,Y-26,X+5,Y))
for i=-3,3 do A.item(139.5,string.format('\\path[draw=accento,line width=0.9] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X+i*1.2,Y,X+i*2.4,Y-26,X+i*8,Y-32,X+i*8,Z+8)) end
for k=0,2 do A.item(138,string.format('\\path[draw=chiaro,line width=%.1f,opacity=%.2f] (%.1f,%.1f) ellipse (%.1f and %.1f);',1.4-0.3*k,0.9-0.25*k,X,Y-2,14+11*k,6+4.6*k)) end
A.persona{x=zx,y=zy,z=zz,s=2.3,dir=-20,veste='c',t=1.6,capo='tiara',dx={13,10,42},sx={12,-10,46},fascia='e',d=150}
-- Indra draws back a little and asks who she is
A.persona{x=142,y=-20,s=2.55,dir=170,veste='e',t=0.5,capo='corona',oro='c',dx={13,5,46},sx={6,-7,24},fascia='c',d=200}
A.sasso(70,150,0,8); A.sasso(168,60,0,6)
A.flush(); A.fine()
