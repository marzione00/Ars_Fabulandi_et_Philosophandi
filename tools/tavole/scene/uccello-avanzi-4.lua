-- 640 572
local A=ars; A.cx,A.cy=320,372; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(40,640,260); A.sole(560,214,40)
-- the bird of the story, drawn in the sky with stars
for _,t in ipairs{{'1.6','0.95','(309,110) .. controls (332,96) and (378,100) .. (414,124) -- (478,100) -- (458,126) -- (484,130) -- (456,142) .. controls (420,160) and (380,178) .. (336,170) .. controls (306,162) and (294,140) .. (289,118)'},{'1.6','0.95','(293,101) circle (17)'},{'1.4','0.9','(277,98) -- (254,110) -- (281,112)'},{'1.4','0.9','(288,84) .. controls (282,74) and (278,66) .. (278,54) (294,83) .. controls (294,72) and (296,62) .. (300,52) (301,85) .. controls (306,76) and (314,68) .. (324,64)'},{'1.3','0.85','(322,124) .. controls (350,118) and (392,124) .. (430,146) .. controls (390,158) and (346,156) .. (322,124)'},{'1','0.7','(340,132) .. controls (366,130) and (392,136) .. (412,144)'},{'1.3','0.85','(342,171) -- (340,192) (360,172) -- (360,192) (316,193) -- (392,191)'}} do A.raw('\\path[draw=accento,line width='..t[1]..',line cap=round,line join=round,opacity='..t[2]..'] '..t[3]..';') end
A.raw('\\path[fill=stella] '..(function() local t={} for _,q in ipairs{{309,110},{414,124},{478,100},{484,130},{456,142},{336,170},{289,118},{254,110},{278,54},{300,52},{324,64},{322,124},{430,146},{293,98},{362,100},{396,162}} do t[#t+1]=f('(%d,%d) circle (2.6)',q[1],q[2]) end return table.concat(t,' ') end)()..';')
A.isola(208,208,{fondo=90,seme=7})
A.prato(190,190,34,{no={{0,0,70},{90,-40,60}}})
-- the field after the war: wheels, arrows, a shield
local function freccia(X,Y,l,q) local x,y=G(X,Y); A.nastro({{x,y,0},{x+q,y-q,l}},0.9,'p',{t=2.2,curva=false,d=x+y+10}); for k=0,1 do A.foglia({x+q*0.8,y-q*0.8,l*0.78+k*3},{x+q*1.05+(k*2-1)*4,y-q*1.05-(k*2-1)*4,l*1.03},2.4,k==0 and 'c4' or 'c3',{d=x+y+11}) end end
for _,q in ipairs{{360,284,44,6},{382,292,50,-4},{270,300,40,-8},{580,372,46,5},{566,390,40,-6},{236,506,46,8},{262,518,38,-6}} do freccia(q[1],q[2],q[3],q[4]) end
local rx,ry=G(536,330); A.ruota(rx,ry,-6,30,'+x',{d=rx+ry}); local qx,qy=G(316,292); A.ruota(qx,qy,-10,22,'+y',{d=qx+qy})
local hx,hy=G(372,500); A.tornio(hx,hy,0,{{26,0},{24,4},{14,9},{5,12},{0,13}},'e',{t=0.2,orli={1,2,3}}); do local a,b=G(424,506); local c,d=G(506,478); A.foglia({a,b,2},{c,d,2},5,'c4',{nervo='c5',d=hx+hy}); A.palla(a,b,2,4,'e',{t=1,d=hx+hy+1}) end
-- the tree under which the king would like to live
local tx,ty=G(120,372); A.albero(tx,ty,0,3.9,{storto=4,t=-0.8})
local yx,yy=G(176,446); A.persona{x=yx,y=yy,s=2.9,dir=-10,veste='e',t=0.4,capo='crocchia',posa='seduto',fascia='c',dx={12,5,29},sx={12,-5,29}}
-- his crown, laid on the ground
local cx,cy=G(300,462); A.box(cx-15,cy-15,0,30,30,9,'c',{t=0}); A.tornio(cx,cy,9,{{13,0},{14.4,5},{9.6,14},{5.4,23},{2.4,27},{3.6,31},{0,35}},'e',{t=1.8,orli={1,2}})
-- Arjuna tells the story
local ax,ay=G(434,442); local at=A.persona{x=ax,y=ay,s=2.9,dir=150,veste='c',t=0.5,capo='tiara',chioma='e',fascia='e',dx={17,6,47},sx={-11,-9,31},d=ax+ay+50}
local p=at(-15,-10,33); A.arco(p,2.1,-30,ax+ay+60)
A.flush(); A.fine()
