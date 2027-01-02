-- 640 556
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,366
-- one sky, half of the day and half of the night
A.raw('\\path[fill=e2,opacity=0.30] (28,300) .. controls (28,90) and (160,26) .. (320,26) -- (320,300) -- cycle; \\path[fill=c2,opacity=0.42] (612,300) .. controls (612,90) and (480,26) .. (320,26) -- (320,300) -- cycle;')
A.raw('\\path[draw=accento,line width=0.8,opacity=0.7] (28,300) .. controls (28,90) and (160,26) .. (320,26); \\path[draw=ciano,line width=0.8,opacity=0.7] (612,300) .. controls (612,90) and (480,26) .. (320,26); \\path[draw=linea,line width=0.8] (320,26) -- (320,300);')
A.stelle({{404,70,1},{452,112,0},{586,206,1},{380,120,0},{430,58,0},{560,70,1},{350,84,0},{604,130,0},{366,170,1},{470,60,0}})
A.sole(178,118,30); A.luna(470,122,34)
A.sala(158,{colonne=3,alto=104,n=6})
-- a round carpet
for k,c in ipairs{{104,'e2'},{92,'p2'},{84,'e2'}} do local p=A.ring(34,34,0.3,c[1],0,360,48); A.item(-8e5+k,'\\path[fill='..c[2]..',draw=linea,line width=0.6] '..A.tikzpath(p,true)..';') end
local bt=A.persona{x=-34,y=92,s=2.6,dir=-25,veste='e',t=-0.1,capo='capelli',chioma='p',tc=-1,posa='seduto',dx={15,2,38},sx={12,-5,30}}
local at=A.persona{x=92,y=-34,s=2.6,dir=115,veste='c',t=0.3,capo='corona',posa='seduto',dx={14,3,37},sx={13,-10,61},fascia='e'}
local function coppa(p,d) A.tornio(p[1],p[2],p[3],{{5,0},{2.4,4},{3,8},{10,15},{11,23}},'e',{t=1.4,orli={5},d=d}) end
local p,q=bt(16,2,13.5),at(15.5,3,12.5); p[3]=p[3]-5; q[3]=q[3]-5; coppa(p,300); coppa(q,300)
-- the jar they share, the water and the fire that hear the oath
A.vaso(22,22,0,2.2,{m='c',pieno='c4',t=-0.4}); A.fuoco(112,112,0,1.5)
A.tornio(44,138,0,{{9,0},{20,5},{24,12},{22,14}},'c',{t=0.6,orli={3}}); do local p=A.ring(44,138,13,20,0,360,30); A.item(200,'\\path[fill=c4,draw=c5,line width=0.7] '..A.tikzpath(p,true)..';') end
A.flush(); A.fine()
