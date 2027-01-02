-- 640 575
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,380
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
local CX,CY=176,276
A.stelle(22,640,200)
-- the dawn that was shut in the cave fans out over the sky
for i=0,15 do local u=(-96+i*6.6)*pi/180; local R=254; local L=math.min(i%2==0 and 560 or 430,(cos(u)>0.01 and 452/cos(u) or 9e9),(sin(u)<-0.01 and 264/-sin(u) or 9e9)); if L>R+14 then A.raw(string.format('\\path[draw=accento,line width=%.1f,line cap=round,opacity=%.2f] (%.1f,%.1f) -- (%.1f,%.1f);',i%2==0 and 2 or 1.2,i%2==0 and 0.6 or 0.4,CX+R*cos(u),CY+R*sin(u),CX+L*cos(u),CY+L*sin(u))) end end
for k,r in ipairs{236,198,160} do A.raw(string.format('\\path[fill=e1,opacity=%.2f] (%.1f,%.1f) circle (%d);',0.3+0.1*k,CX,CY,r)) end
A.isola(210,208,{fondo=110,seme=10})
-- a road of light on the ground
local function q(X,Y) return {X,Y} end
A.item(-9e5,A.pezzo(A.liscia({q(130,352),q(236,346),q(360,352),q(536,412),q(532,456),q(430,500),q(290,478),q(180,420),q(130,352)},5),'e2')); A.item(-8.9e5,A.pezzo(A.liscia({q(146,354),q(226,350),q(350,366),q(500,424),q(496,452),q(410,480),q(300,456),q(200,406),q(146,354)},5),'e3'))
A.prato(190,190,34,{seme=3,no={{0,0,80},{90,20,90},{-10,120,70},{60,80,60}}})
local function M(X,Y,r,h,s,d) local a,b=G(X,Y); A.monte(a,b,0,r,h,{seme=s,n=9,d=d}) end
M(288,262,60,120,2,-500); M(176,290,96,218,8,-450)
local X,Y=190,356; local t={} for i=0,16 do local u=pi*i/16; t[#t+1]={X+48*cos(u)*(1+0.05*sin(i*2)),Y-24-70*sin(u)*(1+0.05*sin(i*3))} end t[#t+1]={X-50,Y+2}; t[#t+1]={X+50,Y+5}
A.item(-300,A.pezzo(t,'accento','chiaro',1.3)); A.item(-299,string.format('\\path[fill=chiaro,opacity=0.45] (%.1f,%.1f) ellipse (36 and 44);\\path[fill=chiaro,opacity=0.55] (%.1f,%.1f) ellipse (20 and 27);',X,Y-34,X,Y-30))
-- the stone is in two halves
for _,k in ipairs{{92,368,25,200},{276,340,18,30}} do local a,b=G(k[1],k[2]); A.uovo(a,b,k[3]*0.5,k[3],k[3]*0.8,k[3]*0.8,'p',{t=0.3,dir=k[4],d=-280}) end
-- the cows go out lowing
for _,c in ipairs{{226,368,1.5,'p',2.2,0},{322,398,2.1,'c',0.9,4},{446,456,2.9,'e',1.5,0}} do local a,b=G(c[1],c[2]); A.bue{x=a,y=b,s=c[3],dir=c[6],m=c[4],t=c[5],d=c[2]} end
-- Bṛhaspati speaks the formula; Saramā looks on
local a,b=G(520,350); A.persona{x=a,y=b,s=2.5,dir=150,veste='c',t=0.6,capo='crocchia',barba='e',tp=1.8,fascia='e',dx={10,7,57},sx={12,-7,59},d=345}
a,b=G(208,486); A.sciacallo{x=a,y=b,s=2.5,dir=-40,m='e',t=0.9,d=478}
-- the Paṇis go far away
for _,c in ipairs{{384,262,1.05,'p',0.8},{420,252,0.95,'c',0.2}} do a,b=G(c[1],c[2]); A.persona{x=a,y=b,s=c[3],dir='-y',veste=c[4],t=c[5],capo='turbante',chioma='e',dx={9,5,48},sx={9,-5,48},d=c[2]-300} end
A.flush(); A.fine()
