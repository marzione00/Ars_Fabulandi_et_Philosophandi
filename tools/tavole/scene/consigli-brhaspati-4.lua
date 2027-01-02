-- 640 538
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,330
A.stelle(26,640,110); A.sole(320,166,66); A.nuvola(110,96,0.9); A.nuvola(540,120,0.8)
A.isola(214,214,{fondo=90,seme=17,tinta='c2'}); A.onde(-60,-60,130,44,{keep=function(a,b) return a+b<-70 and math.abs(a-b)>40 end})
for i=0,8 do local X,Y=320,196+i*13; A.item(-7.9e5,string.format('\\path[draw=e5,line width=2.6,line cap=round,opacity=%.2f] (%.1f,%.1f) -- (%.1f,%.1f);',0.95-0.06*i,X-(50-3*i)*((i%2==0) and 1 or 0.7),Y,X+(50-3*i)*((i%2==0) and 0.8 or 1),Y)) end
-- the beach and its foam
A.isola(150,150,{fondo=20,seme=18,x=68,y=68,z=2,tinta='c5'}); A.isola(150,150,{fondo=20,seme=18,x=71,y=71,z=2.5,tinta='chiaro'}); A.isola(150,150,{fondo=40,seme=18,x=75,y=75,z=3,tinta='p4'})
-- the two friends, from behind: one has the tail of a snake
A.nastro({{28,108,10},{70,120,6},{96,168,6},{62,196,5},{34,176,5},{10,190,4}},function(u) return 15*(1-0.9*u) end,'c',{t=0.3,d=290})
A.persona{x=24,y=92,z=3,s=3.1,dir=226,veste='c',t=0.2,capo='lunghi',dx={4,9,26},sx={13,-9,46},fascia='e',d=300}
local at=A.persona{x=84,y=36,z=3,s=2.5,dir=226,veste='e',t=0.5,capo='corona',dx={-9,1,27},sx={4,-20,47},fascia='c',d=310}
-- what is held in the other hand
do local p=at(-11,-1,26); local X,Y=A.P(p[1],p[2],p[3]); local function punta(g) return string.format('\\begin{scope}[rotate=%d]\\path[fill=chiaro,draw=accento,line width=0.9,line join=round] (-2.6,-9) -- (-11,-14) .. controls (-15,-24) .. (-4,-36) .. controls (-9,-24) .. (-3,-17) -- (-2.4,-20) -- (0,-42) -- (2.4,-20) -- (3,-17) .. controls (9,-24) .. (4,-36) .. controls (15,-24) .. (11,-14) -- (2.6,-9) -- cycle;\\end{scope}',g) end
  A.item(400,string.format('\\begin{scope}[shift={(%.1f,%.1f)},rotate=52,scale=0.92]%s%s\\path[fill=e5,draw=accento,line width=0.9] (0,0) ellipse (5 and 11);\\end{scope}',X,Y,punta(0),punta(180))); A.palla(p[1],p[2],p[3],5.4,'p',{t=1.3,d=401}) end
A.flush(); A.fine()
