-- 640 566
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,330
-- the light before the sun: a glow without its disc
for k=4,1,-1 do A.raw(string.format('\\path[fill=e4,opacity=%.2f] (330,232) ellipse (%.1f and %.1f);',0.05+0.02*(5-k),96+48*k,52+37*k)) end
A.stelle({{70,50,1},{150,30,0},{560,62,0},{34,120,0},{606,150,1},{300,26,0},{500,28,0}})
A.isola(205,205,{fondo=96,seme=9})
-- the sea: from the shore to the far rim
local function bordo(a,k) local c,s=cos(a),sin(a); local r=1/((math.abs(c)^2.6+math.abs(s)^2.6)^(1/2.6)); return {205*r*c*k,205*r*s*k,0.3} end
local mare,riva={},{}
for i=0,40 do local u=i/40; local a=(128+(322-128)*u)*pi/180; mare[#mare+1]=bordo(a,0.985+0.085*sin(pi*u)^0.5+0.012*sin(i*1.9)) end
local p1,p0=mare[#mare],mare[1]; for i=1,30 do local u=i/31; local w=9*sin(u*13)+6*sin(u*29)-10*sin(pi*u); riva[#riva+1]={p1[1]+(p0[1]-p1[1])*u+w,p1[2]+(p0[2]-p1[2])*u+w,0.3} end
local t={} for _,p in ipairs(mare) do t[#t+1]=p end for _,p in ipairs(riva) do t[#t+1]=p end
A.item(-8.8e5,'\\path[fill=c2,draw=ciano,line width=0.9] '..A.tikzpath(t,true)..';')
A.onde(-50,-50,150,52,{keep=function(a,b) return a+b<50 and (math.abs(a)^2.6+math.abs(b)^2.6)<180^2.6 and not(a<-90 and b>10) end})
-- foam
local function schiuma(l,d) local s='' for _,q in ipairs(l) do local X,Y=q[1],q[2]; s=s..string.format('(%.1f,%.1f) circle (%.1f) ',X,Y,q[3]) end A.item(d,'\\path[draw=c4,line width=2] '..s..';'); A.item(d+0.01,'\\path[fill=chiaro] '..s..';') end
local str={} for i=1,#riva-1 do local p,q=riva[i],riva[i+1]; for k=0,2 do local u=k/3; local X,Y=A.P(p[1]+(q[1]-p[1])*u,p[2]+(q[2]-p[2])*u,1); str[#str+1]={X,Y,3+1.9*sin(i*3+k*2)} end end schiuma(str,-8e5)
-- Namuci looks at the sea
local nx,ny=-138,28; A.persona{x=nx,y=ny,s=2,dir='-y',veste='e',t=0.2,capo='capelli',chioma='p',tc=-1,dx={3,8,22},sx={3,-8,22},d=0}
-- Indra throws the foam
local at=A.persona{x=134,y=34,s=2.8,dir=178,veste='c',t=0.3,capo='corona',dx={14,6,57},sx={11,-7,40},fascia='e',d=300}
local h=at(15,6,61); local X0,Y0=A.P(h[1],h[2],h[3]); local X1,Y1=A.P(nx,ny,97)
local fr,re={}, {} for i=0,150 do local u=i/150; local r=7+27*u; local a=u*9*pi+0.4; local X,Y=X0+(X1-X0)*u+r*0.5*cos(a),Y0+(Y1-Y0)*u-26*sin(pi*u)+r*sin(a)*(1-0.45*u); local q={X,Y,(cos(a)>0 and 3.1 or 2.2)+0.9*sin(i*2.1)}; if sin(a)>0 then fr[#fr+1]=q else re[#re+1]=q end end
schiuma(re,-50); schiuma(fr,50)
schiuma({{X0,Y0,10},{X0+9,Y0-3,7},{X0-9,Y0-1,8},{X0-1,Y0-9,8},{X0-7,Y0+7,5}},601)
-- mist
local function nebbia(X,Y,w,d,op) for k=0,2 do A.item(d,string.format('\\path[fill=c5,opacity=%.2f,rounded corners=4.5] (%.1f,%.1f) rectangle (%.1f,%.1f);',op*(1-0.2*k),X+w*0.16*k*(k-0.6),Y+13*k,X+w*(0.9+0.16*k),Y+13*k+9)) end end
nebbia(66,196,120,-400,0.16); nebbia(430,210,130,-401,0.16); nebbia(26,318,104,700,0.17); nebbia(486,300,100,-100,0.15); nebbia(250,262,90,-102,0.12)
A.sasso(40,160,0,9); A.sasso(58,166,0,5); A.sasso(176,90,0,7); A.sasso(96,140,0,5)
A.flush(); A.fine()
