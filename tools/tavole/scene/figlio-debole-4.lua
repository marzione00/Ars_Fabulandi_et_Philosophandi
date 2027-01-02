-- 640 616
local A=ars; A.cx,A.cy=320,420; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(40,640,260); A.luna(96,76,28,{fase=0.4})
-- what Vyāsa sees: five hungry boys in a forest
for k=1,3 do A.raw(f('\\path[draw=ciano,line width=0.8,opacity=%.2f] (492,112) ellipse (%d and %d);',0.6-0.15*k,104+12*k,76+10*k)) end
local vx,vy=G(492,140); A.isola(78,78,{x=vx,y=vy,fondo=26,seme=4,d=-2e6})
for i,t in ipairs{{440,118,1.3},{486,104,1.5},{540,112,1.45}} do local x,y=G(t[1],t[2]); A.cedro(x,y,0,t[3],{d=-1.9e6}) end
for i,q in ipairs{{438,148,-1,'e'},{464,162,-1,'c'},{496,168,1,'e'},{526,160,1,'c'},{550,144,1,'e'}} do local X,Y,k,m=q[1],q[2],q[3],q[4]
  A.item(-1.8e6+i,f('\\begin{scope}[shift={(%d,%d)},xscale=%.2f,yscale=1.2]\\path[fill=%s3,draw=linea,line width=0.8] (-12,2) .. controls (-14,-6) and (-8,-8) .. (-7,-14) .. controls (-8,-22) and (-5,-25) .. (0,-25) .. controls (5,-25) and (8,-22) .. (7,-14) .. controls (8,-8) and (15,-7) .. (13,2) .. controls (6,7) and (-6,7) .. (-12,2) -- cycle;\\path[fill=%s5] (0,-24) .. controls (5,-24) and (6,-20) .. (6,-14) .. controls (2,-12) and (-1,-18) .. (0,-24) -- cycle (1,0) .. controls (6,-4) and (12,-4) .. (11,1) .. controls (8,4) and (4,4) .. (1,0) -- cycle;\\path[fill=p5,draw=linea,line width=0.7] (0,-30) circle (6);\\path[fill=e2,draw=linea,line width=0.6] (-6,-31) .. controls (-6,-39) and (4,-40) .. (5,-34) .. controls (0,-34) and (-2,-30) .. (-3,-26) .. controls (-5,-27) and (-6,-29) .. (-6,-31) -- cycle (-2,-39) circle (3);\\path[draw=p4,line width=2.6,line cap=round] (-4,-20) .. controls (-5,-12) and (-2,-9) .. (5,-8);\\end{scope}',X,Y,-k*1.2,m,m)) end
-- the hall
A.sala(176,{colonne=3,alto=96,n=5})
-- the blind king on his throne, and the son he cannot give up
local kx,ky=G(206,398); A.box(kx-58,ky-58,0,116,116,8,'p',{dz=-120}); A.trono(kx,ky,8,2.1,'+x'); A.persona{x=kx+4,y=ky,z=33,s=2.8,dir=5,veste='c',t=0.4,capo='corona',posa='seduto',fascia='e',dx={17,3,34},sx={12,-5,29},d=kx+ky+140}
local dx,dy=G(274,456); A.persona{x=dx,y=dy,s=2.1,dir=-20,veste='e',t=0.3,capo='tiara',fascia='c',dx={9,6,24},sx={8,-6,26},d=dx+dy+60}
-- Vyāsa speaks and points to the forest
local wx,wy=G(430,484); local vt=A.persona{x=wx,y=wy,s=3.1,dir=150,veste='e',t=0.5,capo='crocchia',chioma='c',tc=1,fascia='p',dx={17,7,40},sx={-13,-8,55},extra=function(q) return A.nastro({q(5,0.4,50.5),q(7,0.8,44),q(6.6,1,37)},function(u) return 3.1*(2.5-1.9*u) end,'c',{solo=true,t=2}) end}
A.flush(); A.fine()
