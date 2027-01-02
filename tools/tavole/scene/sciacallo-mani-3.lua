-- 640 680
local A=ars; A.cx,A.cy=320,520; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(54,640,640); A.luna(92,182,34)
-- a step hanging in the sky, centred on a point of the page; its figures are placed on the same plane
local function gradino(X,Y,l,h,d,tenue) local x,y=G(X,Y); local function q(a,b,c) return {x+a*l,y+b*l,c} end local op=tenue
  A.item(d,A.pezzo({q(-1,1,0),q(1,1,0),q(1,1,-h),q(-1,1,-h)},'p2','linea',0.9,op)..A.pezzo({q(1,-1,0),q(1,1,0),q(1,1,-h),q(1,-1,-h)},'p4','linea',0.9,op)..A.pezzo({q(-1,-1,0),q(1,-1,0),q(1,1,0),q(-1,1,0)},'p3',tenue and 'linea' or 'accento',0.9,op)..A.pezzo({q(-1,1,-h),q(1,1,-h),q(0.75,0.75,-h-7),q(-0.75,0.75,-h-7)},'p1','linea',0.5,op)..A.pezzo({q(1,-1,-h),q(1,1,-h),q(0.75,0.75,-h-7),q(0.75,-0.75,-h-7)},'p2','linea',0.5,op)); return x,y end
-- the empty steps go on after Indra
for i,g in ipairs{{236,62,13,0.45},{286,84,17,0.55},{344,116,21,0.7},{412,160,26,0.9}} do gradino(g[1],g[2],g[3],g[3]*0.5,-3000+i,g[4]) end
-- Indra
local ix,iy=gradino(536,268,44,18,-2000); local it=A.persona{x=ix,y=iy,s=2.75,dir=100,veste='e',t=0.7,capo='corona',fascia='c',dx={4,17,62},sx={6,-10,28},d=-1900}; A.folgore(it(5,18,53),it(5,18,76),4.6,-1890)
-- a god on his cloud
local gx,gy=gradino(450,372,42,18,-1500); do local l={} for i=0,5 do local a=i*pi/3+0.4; l[#l+1]={gx+21*cos(a),gy+21*sin(a),12,13} end l[#l+1]={gx,gy,14,19}; A.chioma(l,'c',{t=-0.2,line='c4',d=-1450}) end; A.persona{x=gx,y=gy,z=18,s=2.1,dir=95,veste='c',t=1.2,pelle='c',capo='tiara',fascia='e',dx={11,7,36},sx={11,-7,36},d=-1400}
-- a king
local kx,ky=gradino(366,472,42,18,-1000); A.trono(kx,ky,0,1.45,'+y'); A.persona{x=kx,y=ky,z=17,s=1.8,dir='+y',veste='c',t=0.2,capo='corona',posa='seduto',fascia='e',dx={12,5,29},sx={12,-5,29},d=kx+ky+120}
-- a rich man
local rx,ry=gradino(276,572,42,18,-500); A.persona{x=rx-6,y=ry-6,s=1.95,dir=85,veste='c',t=0.3,capo='turbante',chioma='e',fascia='e',dx={10,6,30},sx={10,-6,30},d=-450}
for i,v in ipairs{{-24,26,0.95},{26,-18,1.1}} do A.vaso(rx+v[1],ry+v[2],0,v[3],{m='e',t=1,pieno='chiaro'}) end
-- below, on the earth, the jackal speaks and Kāśyapa listens
local ex,ey=G(136,584); A.isola(97,97,{x=ex,y=ey,fondo=54,seme=5,d=-9000}); A.prato(97,97,10,{x=ex,y=ey,seme=2})
local px,py=G(76,570); A.persona{x=px,y=py,s=2.5,dir=-40,veste='c',t=0.5,capo='crocchia',posa='seduto',fascia='e',dx={12,5,29},sx={12,-5,29},d=100}
local jx,jy=G(186,600); A.sciacallo{x=jx,y=jy,s=2.5,dir=150,t=0.1,d=110}
A.flush(); A.fine()
