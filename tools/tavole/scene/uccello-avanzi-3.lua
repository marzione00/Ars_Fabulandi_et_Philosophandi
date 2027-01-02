-- 640 592
local A=ars; A.cx,A.cy=320,376; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
-- a house at evening: floor, two walls, the window on the sky, the door left open
local r=174; A.box(-r,-r,-14,2*r,2*r,14,'p',{dz=-9e5}); for i=1,6 do local t=-r+2*r*i/7; A.item(-8.9e5,'\\path[draw=linea,line width=0.5,opacity=0.6] '..A.tikzpath{{t,-r,0},{t,r,0}}..' '..A.tikzpath{{-r,t,0},{r,t,0}}..';') end
local H=176; local function dx(pts,t,l,w) A.item(-8.7e5,A.pezzo(pts,t,l or 'linea',w or 0.9)) end
local function destra(x0,x1,z0,z1,arco) local p={{x0,-r,z0},{x1,-r,z0}}; if arco then for i=0,16 do local u=i*pi/16; p[#p+1]={(x0+x1)/2+(x1-x0)/2*cos(u),-r,z1+(x1-x0)/2*sin(u)} end else p[3]={x1,-r,z1}; p[4]={x0,-r,z1} end return p end
local function sinistra(y0,y1,z0,z1,arco) local p={{-r,y0,z0},{-r,y1,z0}}; if arco then for i=0,16 do local u=i*pi/16; p[#p+1]={-r,(y0+y1)/2+(y1-y0)/2*cos(u),z1+(y1-y0)/2*sin(u)} end else p[3]={-r,y1,z1}; p[4]={-r,y0,z1} end return p end
dx(destra(-r,r,0,H),'p2'); dx(sinistra(-r,r,0,H),'p1')
for _,h in ipairs{0,H-10} do dx(destra(-r,r,h,h+10),'e2'); dx(sinistra(-r,r,h,h+10),'e1') end
-- window on the right wall: the evening, a thin moon
dx(destra(6,98,64,96,true),'e3','accento',1); dx(destra(13,91,70,96,true),'c1'); do local X,Y=A.P(56,-r,112); A.item(-8.6e5,f('\\path[fill=c5] (%.1f,%.1f) circle (11);\\path[fill=c1] (%.1f,%.1f) circle (10);\\path[fill=stella] (%.1f,%.1f) circle (1.6) (%.1f,%.1f) circle (1.3) (%.1f,%.1f) circle (1.3);',X,Y,X+5,Y-3,X-18,Y-16,X+22,Y+10,X-20,Y+16)) end
-- door on the left wall, open on the night
dx(sinistra(54,138,0,92,true),'e3','accento',1); dx(sinistra(61,131,0,92,true),'c1'); do local X,Y=A.P(-r,96,92); A.item(-8.6e5,f('\\path[fill=stella] (%.1f,%.1f) circle (1.6) (%.1f,%.1f) circle (1.3) (%.1f,%.1f) circle (1.5) (%.1f,%.1f) circle (1.2);',X,Y,X-14,Y+26,X+13,Y+20,X+6,Y-26)) end
-- the share of the gods and of the ancestors: a shelf with a lamp and two bowls
local function ciotola(x,y,z,s,m,cibo,d,t) A.tornio(x,y,z,{{5*s,0},{4*s,2*s},{10*s,7*s},{12*s,13*s}},m,{t=t or 0.8,orli={1,4},d=d}); local g={} for w=0,354,12 do local u=w*pi/180; g[#g+1]={x+12*s*cos(u),y+12*s*sin(u),z+13*s} end A.item((d or x+y+z)+1,A.pezzo(g,cibo or 'chiaro','linea',0.8)) end
A.box(-r+2,-118,62,30,118,7,'e',{dz=-4e5}); A.box(-r+6,-108,0,8,8,62,'e',{dz=-4.1e5}); A.box(-r+6,-20,0,8,8,62,'e',{dz=-4.1e5})
ciotola(-r+18,-98,69,1.05,'c','chiaro',-3.9e5); ciotola(-r+18,-22,69,1.05,'c','chiaro',-3.89e5); A.fuoco(-r+18,-60,69,1.35)
-- the hearth, the large pot, and the man who looks into it last
local hx,hy=G(330,472); A.tornio(hx,hy,0,{{38,0},{36,9}},'p',{t=0.9,orli={1,2},d=90}); A.tornio(hx,hy,8,{{18,0},{34,16},{37,32},{28,48},{25,52},{30,58}},'e',{t=0.3,orli={1,6},d=300})
do local g={} for w=0,354,8 do local u=w*pi/180; g[#g+1]={hx+30*cos(u),hy+30*sin(u),66} end A.item(301,A.pezzo(g,'p1','accento',1.1)); local q={} for w=0,354,8 do local u=w*pi/180; q[#q+1]={hx-3+15*cos(u),hy-3+15*sin(u),62} end A.item(302,A.pezzo(q,'chiaro','linea',0.7)) end
local px,py=G(258,408); local at=A.persona{x=px,y=py,s=3.1,dir=-20,veste='c',t=0.5,capo='capelli',fascia='e',posa='ginocchio',extra=function(q) return A.nastro({q(4.4,0.4,39),q(6.2,0.6,35.5),q(6.6,0.8,32)},function(u) return 3.1*(2.6-2.0*u) end,'e',{solo=true,t=-1.6}) end,dx={22,9,36},sx={16,-7,33},d=160}
-- those who have already eaten: the guest, the wife, the child, the old father
local gx,gy=G(488,416); local gt=A.persona{x=gx,y=gy,s=2.2,dir=150,veste='p',t=1.6,capo='turbante',chioma='c',fascia='e',posa='seduto',dx={13,5,33},sx={12,-5,33}}; local c=gt(15,1,12); ciotola(c[1],c[2],c[3],0.95,'e','chiaro',gx+gy+60,1.2)
A.nastro({{gx+44,gy+40,2},{gx-30,gy+52,2}},1.8,'e',{t=0.3,curva=false,d=gx+gy+90})
local wx,wy=G(128,454); A.persona{x=wx,y=wy,s=2.1,dir=0,veste='e',t=0.4,capo='velo',chioma='c',posa='seduto',dx={13,4,33},sx={12,-5,33}}; local kx,ky=G(196,506); local kt=A.persona{x=kx,y=ky,s=1.45,dir=-60,veste='c',t=0.9,capo='capelli',posa='seduto',dx={12,4,34},sx={12,-4,34}}; local k=kt(13,0,13); ciotola(k[1],k[2],k[3],0.7,'e','chiaro',kx+ky+45,1.2)
local sx,sy=G(412,340); A.persona{x=sx,y=sy,s=2.0,dir=95,veste='c',t=-0.1,capo='rasato',posa='seduto',extra=function(q) return A.nastro({q(5,0,30.5),q(6.6,0.4,25),q(6.4,0.6,20)},function(u) return 2*(3.2-2.4*u) end,'c',{solo=true,t=2}) end,dx={12,5,29},sx={12,-5,29}}
A.flush(); A.fine()
