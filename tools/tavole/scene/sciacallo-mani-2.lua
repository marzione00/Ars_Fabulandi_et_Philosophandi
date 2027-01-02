-- 640 606
local A=ars; A.cx,A.cy=320,430; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(40,640,420); A.disco(320,300,218,{op=0.24})
A.isola(204,204,{fondo=76,seme=4}); A.prato(180,180,38,{no={{0,0,60},{60,-60,80},{-50,70,90}}})
-- what hands can make: a roof against the rain, a bed, the yoke of the oxen, a chariot
local function nido(X,Y,r,sd) local x,y=G(X,Y); A.isola(r,r,{x=x,y=y,fondo=26,seme=sd,d=-9e5+sd,ruvido=0.03}); return x,y end
local hx,hy=nido(92,186,50,3); A.capanna(hx,hy,0,1.35,{porta=45})
local lx,ly=nido(236,112,48,5); for _,q in ipairs{{-26,-14},{22,-14},{-26,10},{22,10}} do A.box(lx+q[1],ly+q[2],0,5,5,12,'e',{dz=-5}) end A.box(lx-28,ly-16,12,57,33,5,'e',{dz=10}); A.box(lx-26,ly-14,17,52,29,5,'c',{dz=14}); A.uovo(lx-18,ly,25,6,12,4,'p',{t=2,d=lx+ly+60})
local bx,by=nido(404,112,50,7); A.bue{x=bx-6,y=by-22,s=1.15,dir='+x',m='c',t=0.9,d=bx+by+20}; A.bue{x=bx-6,y=by+20,s=1.15,dir='+x',t=1.6,d=bx+by+40}; A.nastro({{bx+14,by-36,44},{bx+14,by+36,44}},2.2,'e',{t=1.4,curva=false,d=bx+by+60})
local cx,cy=nido(548,186,50,9); A.carro(cx-8,cy+2,0,1.0,'+y')
-- Kāśyapa looks at his open hands
local kx,ky=G(184,500); local at=A.persona{x=kx,y=ky,s=4.5,dir=-38,veste='c',t=0.5,capo='crocchia',posa='seduto',fascia='e',dx={17,7,40},sx={19,-9,47}}
local function mano(p,ang,ap,d,sp) local X,Y=A.P(p[1],p[2],p[3]); local s={} local function dito(a,l,w) local u=a*pi/180; return A.nastro({{X+4*cos(u),Y-4*sin(u)},{X+(l*0.55)*cos(u),Y-(l*0.55)*sin(u)},{X+l*cos(u+0.05*sp),Y-l*sin(u+0.05*sp)}},w,'p',{solo=true,t=1.7,curva=false}) end
  for i=0,3 do s[#s+1]=dito(ang+(i-1.5)*ap,({34,39,38,31})[i+1],3.1) end s[#s+1]=dito(ang-sp*72,26,3.6); local q=f('\\path[fill=p4,draw=linea,line width=0.8] (%.1f,%.1f) circle (12);',X,Y); A.item(d,table.concat(s)..q) end
mano(at(18.5,7,21),74,19,900,-1); mano(at(20.5,-9,28),80,19,20,1)
-- the jackal, with the thorn in its side
local jx,jy=G(424,498); local jt=A.sciacallo{x=jx,y=jy,s=5.0,dir=140,t=0.1}
local t0,t1=jt(-3,6.4,15),jt(-10,16,30); A.foglia(t0,t1,3.2,'chiaro',{line='e1',d=900,w=1})
A.flush(); A.fine()
