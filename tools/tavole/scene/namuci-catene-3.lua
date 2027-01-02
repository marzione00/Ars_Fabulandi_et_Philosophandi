-- 640 556
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,400
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
-- the wheel of days and nights
local X0,Y0,R1,R2=320,232,216,150; for i=0,11 do local a0,a1=-90+30*i-15,-90+30*i+15; local m=i%2==0; A.raw(string.format('\\path[fill=%s,opacity=0.55,draw=linea,line width=0.8] (%.2f,%.2f) arc[start angle=%d,end angle=%d,radius=%d] -- (%.2f,%.2f) arc[start angle=%d,end angle=%d,radius=%d] -- cycle;',m and 'e2' or 'c2',X0+R1*cos(a0*pi/180),Y0+R1*sin(a0*pi/180),a0,a1,R1,X0+R2*cos(a1*pi/180),Y0+R2*sin(a1*pi/180),a1,a0,R2))
  local a=(-90+30*i)*pi/180; local X,Y=X0+183*cos(a),Y0+183*sin(a); if m then A.sole(X,Y,15) else A.raw(string.format('\\path[fill=c5,draw=ciano,line width=0.8] (%.1f,%.1f) circle (17); \\path[fill=c2] (%.1f,%.1f) circle (14);',X,Y,X+6.5,Y-3.5)) end end
A.raw(string.format('\\path[draw=accento,line width=1.4] (%d,%d) circle (%d) (%d,%d) circle (%d);',X0,Y0,R1,X0,Y0,R2)); A.stelle({{250,150,1},{300,120,0},{372,140,1},{410,190,0},{230,210,0},{340,176,0},{270,250,0},{400,250,1},{30,60,0},{600,70,1},{44,420,0},{610,380,0},{70,30,1}})
A.isola(200,150,{x=0,y=14,fondo=72,seme=41})
-- a chain between two points of space, link by link
local function catena(p,q,sag,r,d) local X1,Y1=A.P(p[1],p[2],p[3]); local X2,Y2=A.P(q[1],q[2],q[3]); local L=math.sqrt((X2-X1)^2+(Y2-Y1)^2)+sag*0.9; local n=math.max(3,math.floor(L/(r*1.45))); local g='' local function pt(u) return X1+(X2-X1)*u,Y1+(Y2-Y1)*u+4*sag*u*(1-u) end
  for i=0,n-1 do local u=(i+0.5)/n; local X,Y=pt(u); local Xa,Ya=pt(u-0.01); local Xb,Yb=pt(u+0.01); local a=math.atan(Yb-Ya,Xb-Xa)*180/pi; g=g..string.format('\\path[draw=%s,line width=%.1f,rotate around={%.0f:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',i%2==0 and 'c5' or 'c4',r*0.36,a,X,Y,X,Y,r,i%2==0 and r*0.62 or r*0.2) end A.item(d,g) end
-- Namuci stays where he is, calm
A.sasso(-70,-70,0,12); A.box(-72,-72,0,72,72,14,'p',{t=0.8,dz=-60}); for _,q in ipairs{{-98,-14},{-14,-98}} do A.tornio(q[1],q[2],0,{{9,0},{8,4},{6.5,8},{6.5,80},{9,85},{9,92},{0,95}},'p',{t=1.1,orli={1,5,6}}) end
local at=A.persona{x=-36,y=-36,z=12,s=2.5,dir=45,veste='e',t=0.4,capo='capelli',chioma='p',tc=-1,posa='seduto',dx={11,10,28},sx={11,-10,28},d=0}
local h1,h2=at(11,10,7.5),at(11,-10,7.5); catena({-98,-14,72},h1,16,5.6,40); catena({-14,-98,72},h2,16,5.6,40); catena(h1,h2,10,5,41)
-- the road, and Indra who goes away
A.item(-8e5,'\\path[fill=p4,opacity=0.75] (306,396) .. controls (330,420) and (380,420) .. (436,436) .. controls (480,448) and (500,456) .. (520,470) -- (480,492) .. controls (450,470) and (400,464) .. (360,450) .. controls (310,436) and (290,420) .. (272,404) -- cycle;')
local x,y=terra(428,478); A.persona{x=x,y=y,s=2.45,dir=12,veste='c',t=0.5,capo='corona',dx={7,6,23},sx={8,-5,46},fascia='e'}
A.cespo(-60,120,0,1.5); A.cespo(-92,108,0,1.1); A.sasso(40,120,0,7)
A.prato(180,136,26,{no={{-36,-36,80},{60,0,70},{110,40,80},{130,20,60}},seme=12})
A.flush(); A.fine()
