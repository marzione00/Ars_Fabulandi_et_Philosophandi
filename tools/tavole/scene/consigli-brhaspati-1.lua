-- 640 528
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,344
A.stelle(44,640,240)
A.isola(198,188,{fondo=100,seme=14}); A.prato(188,178,40,{no={{60,50,90},{-80,50,60},{80,-90,50},{120,120,60}}})
A.acqua({{170,-14},{146,6},{130,44},{134,84},{112,118},{72,136},{26,160},{62,172},{118,158},{154,116},{172,56}},{}); A.onde(140,100,44,12,{keep=function(a,b) return a+b>225 and a<150 and b<136 and a+b<262 end})
A.albero(-130,-30,0,2.9,{storto=8})
-- the tortoise that has drawn in its limbs, and the light inside it
local x,y,a,b,c=62,52,54,46,40
for k=1,3 do local p={} for i=0,40 do local u=i*pi/20; p[#p+1]={x+(a+10+15*k)*cos(u),y+(b+10+15*k)*sin(u),0.5} end A.item(-7.8e5,'\\path[draw=stella,line width='..(1.6-0.35*k)..',opacity='..(0.75-0.18*k)..'] '..A.tikzpath(p,true)..';') end
A.tornio(x,y,0,{{40,0},{54,5},{57,12},{52,17}},'p',{t=0.6,orli={2,3},d=300}); A.uovo(x,y,14,a,b,c,'p',{dir=45,t=2,d=302})
local h,w={0.7071,0.7071},{-0.7071,0.7071}; local function g(r,t) local u,v=r*cos(t),r*sin(t); return {x+a*u*h[1]+b*v*w[1],y+a*u*h[2]+b*v*w[2],14+c*sqrt(math.max(0,1-r*r))} end
do local s='' local function tr(r0,t0,r1,t1) local p={} for i=0,5 do local u=i/5; p[#p+1]=g(r0+(r1-r0)*u,t0+(t1-t0)*u) end s=s..A.tikzpath(p)..' ' end
  for k=0,5 do local t=k*pi/3+pi/6; tr(0.4,t,0.4,t+pi/3); tr(0.4,t,0.8,t) end for k=0,5 do local t=k*pi/3+pi/6; tr(0.8,t,0.8,t+pi/6); tr(0.8,t+pi/6,0.8,t+pi/3) end
  A.item(303,'\\path[draw=p1,line width=3.4,line join=round,line cap=round] '..s..'; \\path[draw=stella,line width=1.1,line join=round,line cap=round,opacity=0.9] '..s..';') end
for _,o in ipairs{{45,15,11},{-8,11,8},{98,11,8}} do local t=o[1]*pi/180; local px,py=x+58*cos(t),y+52*sin(t); local X,Y=A.P(px,py,9); local rg='' for i=0,8 do local v=(t+(i-4)*0.22); local dx,dy=(cos(v)-sin(v))*0.866,(cos(v)+sin(v))*0.5; local l=(i%2==0) and 40 or 27; rg=rg..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',X+dx*19,Y+dy*19,X+dx*l,Y+dy*l) end
  A.item(304,string.format('\\path[fill=e1,draw=linea,line width=0.9] (%.1f,%.1f) ellipse (%d and %d); \\path[fill=chiaro] (%.1f,%.1f) ellipse (%.1f and %.1f); \\path[draw=stella,line width=1.3,line cap=round,opacity=0.9] %s;',X,Y,o[2]+2,o[3]+2,X,Y+1,o[2]*0.72,o[3]*0.72,rg)) end
-- the teacher on his stone, the king on the ground
A.sasso(-64,64,0,30); A.tornio(-64,64,0,{{34,0},{36,10},{30,20}},'p',{t=2.4,orli={2,3}})
A.persona{x=-64,y=64,z=20,s=2.3,dir=0,veste='e',t=0.5,capo='crocchia',posa='seduto',dx={16,5,37},sx={12,-5,29},fascia='c',barba='p',d=120}
A.persona{x=70,y=-86,s=2.3,dir=100,veste='c',t=0.5,capo='corona',posa='seduto',dx={10,2,34},sx={10,-2,34},fascia='e'}
A.flush(); A.fine()
