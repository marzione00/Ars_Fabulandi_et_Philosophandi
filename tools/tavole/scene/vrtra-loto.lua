-- 640 680
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,440
A.disco(320,210,186,{op=0.34}); A.stelle(56,640,420); A.luna(320,210,52)
-- the lake, a round slab of water
local R=206; A.item(-9.5e5,A.pezzo((function() local t={} for i=0,60 do local a=(-45+180*i/60)*pi/180; t[#t+1]={R*cos(a),R*sin(a),0} end for i=60,0,-1 do local a=(-45+180*i/60)*pi/180; t[#t+1]={R*cos(a),R*sin(a),-46} end return t end)(),'c1','c4',1)); A.item(-9.4e5,A.pezzo(A.ring(0,0,0,R),'c2','c5',1.1))
for k=1,5 do A.item(-9.3e5+k,'\\path[draw=c4,line width=0.9,opacity='..(0.8-0.12*k)..'] '..A.tikzpath(A.ring(0,0,0.3,22+k*24))..';') end
-- leaves and lesser flowers
for i,p in ipairs{{-120,-60,22},{-60,-130,20},{120,-70,24},{-130,60,24},{60,130,26},{140,50,20},{-40,150,20},{-150,-10,16},{20,-160,16}} do local t={} for j=1,35 do local a=(j*10+i*50)*pi/180; t[#t+1]={p[1]+p[3]*cos(a),p[2]+p[3]*sin(a),0.6} end t[#t+1]={p[1],p[2],0.6}; A.item(-9e5+i,A.pezzo(t,'c3','c5',0.9)) end
A.loto(-120,-70,2,1.3); A.loto(118,-84,2,1.2); A.loto(-136,66,2,1.2,{m='c'}); A.loto(70,140,2,1.25); A.loto(-50,-136,2,1,{m='c'})
-- the great stalk, opened to show its inside
local H=196; A.tornio(0,0,0,{{23,0},{21,60},{20,120},{22,H}},'c',{t=-0.2,orli={4},d=0})
local w={} for i=0,24 do local t=i/24; local a=pi*t; w[#w+1]={A.P(0,0,H*0.50)} ; w[i+1]={w[i+1][1]-17*cos(a),w[i+1][2]-58*sin(a)} end for i=0,24 do local a=pi*i/24; local X,Y=A.P(0,0,H*0.50); w[#w+1]={X+17*cos(a),Y+58*sin(a)} end
A.item(1,A.pezzo(w,'e1','ciano',1.3)); local X0,Y0=A.P(0,0,H*0.5); for k=-3,3 do A.item(1.5,string.format('\\path[draw=c4,line width=0.6,opacity=0.8] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X0+k*4.2,Y0-55+math.abs(k)*6,X0+k*6,Y0-20,X0+k*2,Y0+20,X0+k*4.4,Y0+55-math.abs(k)*6)) end
A.persona{x=8,y=8,z=H*0.5-22,s=0.95,dir=45,veste='e',t=1.2,capo='corona',posa='seduto',dx={9,2,31},sx={9,-2,31},d=2}
A.loto(0,0,H-2,3.1,{m='e'}); A.tornio(0,0,H+4,{{13,0},{20,16},{20,19}},'e',{t=1.5,orli={1,3},d=H+20})
-- Śacī leans towards it, Upaśruti points
local a1=A.persona{x=92,y=10,z=2,s=2.0,dir='-x',veste='e',t=0.3,capo='lunghi',chioma='e',dx={15,4,40},sx={12,-5,34},fascia='c',d=340}
local a2=A.persona{x=6,y=104,z=2,s=1.95,dir='-y',veste='c',t=1.0,capo='velo',chioma='c',tc=1,dx={15,4,44},d=341}
local X,Y=A.P(6,104,70); A.item(-50,string.format('\\path[draw=ciano,line width=0.9,opacity=0.6] (%.1f,%.1f) circle (58);\\path[draw=ciano,line width=0.7,opacity=0.4] (%.1f,%.1f) circle (72);',X,Y,X,Y))
-- bees
for i,p in ipairs{{-50,20,230},{40,-60,240},{70,-20,214},{-30,-50,262},{20,40,262}} do local X,Y=A.P(p[1],p[2],p[3]); A.item(600,string.format('\\path[fill=c5,opacity=0.8] (%.1f,%.1f) ellipse (4 and 2.4);\\path[fill=e5,draw=linea,line width=0.5] (%.1f,%.1f) ellipse (4.4 and 3);',X-1,Y-4,X,Y)) end
A.flush(); A.fine()
