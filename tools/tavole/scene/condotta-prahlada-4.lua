-- 640 566
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,392
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.stelle(50,640,330); A.luna(516,104,50)
-- the palace of the cousins, far away and full of light
local cx,cy=terra(148,186); for k=4,1,-1 do A.raw(string.format('\\path[fill=e4,opacity=%.2f] (148,140) circle (%.1f);',0.05+0.022*(5-k),34+24*k)) end
local r='' for i=0,23 do local a=i*pi/12; local l=(i%2==0) and 128 or 114; r=r..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',148+100*cos(a),140+100*sin(a),148+l*cos(a),140+l*sin(a)) end A.raw('\\path[draw=accento,line width=1.1,line cap=round,opacity=0.75] '..r..';')
A.isola(66,66,{x=cx,y=cy,fondo=50,seme=4,n=20}); A.tempio(cx,cy,0,0.95,{m='e',colonne='c'})
-- the terrace
local function disco(r,z,h,t,d) A.tornio(0,0,z,{{r-3,0},{r,3},{r,h-2},{r-2,h}},'p',{t=t,orli={2,3},d=d}) end
disco(196,-34,18,-0.4,-9e5); disco(176,-16,16,0.2,-8.9e5)
A.item(-8.95e5,'\\path[fill=p2,draw=linea,line width=0.8] '..A.tikzpath(A.ring(0,0,-16,195,0,360,60),true)..';'); A.item(-8.85e5,'\\path[fill=p3,draw=linea,line width=0.8] '..A.tikzpath(A.ring(0,0,0,174,0,360,60),true)..';')
for k,r in ipairs{150,118,112} do A.item(-8.8e5+k,'\\path[draw=accento,line width=0.8,opacity=0.6] '..A.tikzpath(A.ring(0,0,0.3,r,0,360,60),true)..';') end
-- the blind king
local kx,ky=66,-66; A.trono(kx,ky,0,2.2,'+y'); A.persona{x=kx,y=ky+4,z=23,s=2.75,dir=78,veste='c',t=-0.3,capo='corona',oro='e',chioma='c',tc=1,posa='seduto',dx={16,7,42},sx={12,-6,30},fascia='e',barba='c',d=60}
-- the son, awake on the edge of his bed
local bx,by=-62,60; A.box(bx-66,by-34,0,104,68,17,'e',{dz=-120,t=-1}); A.box(bx-62,by-30,17,96,60,7,'c',{dz=-119,t=-0.6}); A.uovo(bx-48,by-2,31,12,24,8,'p',{t=2,d=-60})
A.persona{x=bx+22,y=by-2,z=24,s=2.35,dir=-32,veste='e',t=0.5,capo='capelli',chioma='p',tc=-1,posa='seduto',dx={13,3,33},sx={9,-2,48},fascia='c',d=40}
-- the lamp of the night
A.tornio(64,74,0,{{13,0},{5,5},{3.4,30},{6,40},{15,46},{17,50}},'e',{t=0.8,orli={1,5,6}}); local X,Y=A.P(64,74,52); A.item(200,string.format('\\path[fill=accento,opacity=0.14] (%.1f,%.1f) circle (40); \\path[fill=accento,opacity=0.18] (%.1f,%.1f) circle (25);',X,Y-10,X,Y-10)); A.item(201,string.format('\\path[fill=e5,draw=accento,line width=0.9] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle; \\path[fill=chiaro] (%.1f,%.1f) ellipse (2.6 and 5);',X,Y+2,X-13,Y-4,X-5,Y-16,X+1,Y-30,X+5,Y-16,X+13,Y-6,X,Y-6))
A.flush(); A.fine()
