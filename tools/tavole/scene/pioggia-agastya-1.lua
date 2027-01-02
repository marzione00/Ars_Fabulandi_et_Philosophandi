-- 640 550
local A=ars; A.cx,A.cy=320,332
local function G(u,v) return v+u/1.732, v-u/1.732 end
A.sole(330,104,56)
A.isola(204,204,{fondo=100,seme=12})
-- the dry ground, split by the heat
do local function r(i,j,k) local v=math.sin(i*12.9898+j*78.233+k*37.7)*43758.5453; return v-math.floor(v) end
  local function n(i,j) return i*44+(j%2)*22+22*(r(i,j,1)-0.5), j*34+20*(r(i,j,2)-0.5) end local s={}
  for i=-6,6 do for j=-7,7 do local x,y=n(i,j); for k,q in ipairs{{i+1,j},{i+(j%2),j+1},{i+(j%2)-1,j+1}} do local a,b=n(q[1],q[2]); if A.dentro(x,y) and A.dentro(a,b) and not ((k==2 and (i+j)%3==0) or (k==1 and (i+2*j)%4==0)) then local X,Y=A.P(x,y,0); local Z,W=A.P(a,b,0); local mx,my=(X+Z)/2+6*(r(i,j,k+3)-0.5),(Y+W)/2+5*(r(i,j,k+6)-0.5); s[#s+1]=string.format('(%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f)',X,Y,mx,my,Z,W) end end end end
  A.item(-7e5,'\\path[draw=p1,line width=1.3,line cap=round,line join=round] '..table.concat(s,' ')..';') end
-- a tree without leaves
local x,y=G(212,-64); for _,b in ipairs{{{0,0,0},{2,-2,50},{-2,4,96},{4,0,128}},{{2,-2,54},{20,-14,84},{26,-24,112}},{{0,2,70},{-16,16,98},{-20,26,120}},{{-1,4,98},{-10,-4,122},{-18,-6,140}},{{14,-10,76},{30,-16,86},{38,-28,92}}} do local p={} for i,q in ipairs(b) do p[i]={x+q[1],y+q[2],q[3]} end A.nastro(p,function(u) return (b[1][3]==0 and 7 or 3.6)*(1-0.75*u) end,'e',{t=-0.6,d=x+y}) end
-- the fire of the long sacrifice
x,y=G(-96,-40); A.box(x-22,y-22,0,44,44,10,'e',{dz=-30}); A.box(x-16,y-16,10,32,32,6,'p',{dz=-20}); A.fuoco(x,y,16,2.1)
-- Agastya gives each his bowl
x,y=G(-14,34); local at=A.persona{x=x,y=y,s=2.5,dir=110,veste='e',t=0.5,capo='crocchia',barba='p',dx={15,4,34},sx={13,-7,34},fascia='p'}
local b=at(18,0,35); A.tornio(b[1],b[2],b[3],{{4,0},{11,5},{13,12}},'c',{t=1,orli={3},d=x+y+80}); do local X,Y=A.P(b[1],b[2],b[3]+12); A.item(x+y+81,string.format('\\path[fill=stella,draw=linea,line width=0.6] (%.1f,%.1f) ellipse (14.5 and 7.5);',X,Y)) end
-- he who eats only roots
x,y=G(-150,92); local r=A.persona{x=x,y=y,s=1.85,dir=-20,veste='c',t=0.2,capo='crocchia',posa='seduto',barba='p',dx={12,4,39},sx={12,-5,30}}
for _,q in ipairs{{{11,4,23},{17,4,18},{20,5,11}},{{15,4,20},{21,1,18},{25,0,13}},{{13,4,21},{14,8,15},{17,9,9}}} do A.nastro({r(q[1][1],q[1][2],q[1][3]),r(q[2][1],q[2][2],q[2][3]),r(q[3][1],q[3][2],q[3][3])},function(u) return 3.2*(1-0.8*u) end,'e',{t=1.3,d=x+y+60}) end
-- he who crushes grain between two stones
x,y=G(56,120); local g=A.persona{x=x,y=y,s=1.85,dir=135,veste='p',t=1.4,capo='capelli',posa='ginocchio',dx={13,4,28},sx={13,-4,28},fascia='e'}
local c=g(20,0,0); A.uovo(c[1],c[2],4,15,15,5,'p',{t=0.4,d=x+y+10}); A.uovo(c[1],c[2],12,9,9,5,'c',{t=0.5,d=x+y+11})
-- he who lives on rays of sunlight
x,y=G(158,48); local s=A.persona{x=x,y=y,s=1.95,dir=200,veste='c',t=0.3,capo='crocchia',dx={7,7,64},sx={5,-10,64},fascia='e'}
for _,q in ipairs{{378,140,-26,-136},{392,128,4,-136},{404,112,30,-130}} do local X,Y=A.P(x,y,0); A.item(-6e5,string.format('\\path[draw=accento,line width=1.3,line cap=round,dash pattern=on 9 off 7,opacity=0.9] (%.1f,%.1f) -- (%.1f,%.1f);',q[1],q[2],X+q[3],Y+q[4])) end
A.flush(); A.fine()
