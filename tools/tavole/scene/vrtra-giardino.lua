-- 640 600
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,356
A.stelle(20,640,110); A.sole(110,92,30); A.nuvola(330,60,0.7); A.nuvola(560,110,0.9)
A.isola(202,202,{fondo=96,seme=14})
-- trees in flower
for i,q in ipairs{{-150,-90,2.0,'e'},{-96,-150,2.2,'c'},{-20,-172,1.9,'e'},{150,-130,1.7,'c'},{-166,40,1.7,'c'}} do A.albero(q[1],q[2],0,q[3],{m=q[4],t=q[4]=='e' and 0.2 or -0.7,storto=(i%2==0) and 4 or -4}) end
A.acqua({{-30,120},{20,96},{70,112},{80,150},{30,172},{-24,160}},{tinta='c3'}); A.onde(28,136,30,4); A.loto(6,128,1,0.9); A.loto(56,140,1,0.8,{m='c'})
A.prato(188,188,50,{no={{-60,-60,60},{26,134,62},{110,20,50},{0,20,60}}})
-- the king on the throne, his hand stretched out
A.box(-98,-98,0,76,76,7,'p',{dz=-70}); A.trono(-62,-60,7,1.5,'+x')
A.persona{x=-54,y=-60,z=25,s=1.9,dir='+x',veste='e',t=0.5,capo='corona',posa='seduto',dx={18,4,41},sx={12,-5,29},fascia='c',d=60}
-- musicians and dancers
local a1=A.persona{x=-120,y=70,s=1.35,dir='+x',veste='c',t=0.5,capo='tiara',posa='seduto',dx={11,5,33},sx={12,-5,36}}; A.nastro({a1(8,6,24),a1(14,-2,42)},2.2,'e',{t=0.6,d=60,curva=false}); A.uovo(a1(8,6,22)[1],a1(8,6,22)[2],a1(8,6,22)[3],7,6,7,'e',{t=0.4,d=61})
A.persona{x=-70,y=112,s=1.35,dir='+x',veste='p',t=0.9,capo='tiara',posa='seduto',dx={12,5,31},sx={12,-5,31}}; A.tornio(-48,118,0,{{6,0},{9,7},{6,15}},'e',{t=0.5,orli={1,3}})
A.persona{x=36,y=-104,s=1.4,dir='+y',veste='c',t=0.8,capo='lunghi',dx={6,8,56},sx={9,-9,40},fascia='e'}; A.persona{x=92,y=-96,s=1.4,dir='+y',veste='e',t=0.5,capo='lunghi',dx={9,9,40},sx={6,-8,56},fascia='c'}
-- Śacī goes by, and does not turn
A.persona{x=104,y=26,s=2.1,dir='+y',veste='c',t=1.3,capo='velo',chioma='e',tc=0.6,dx={9,2,36},sx={9,-2,34},fascia='e',d=300}
-- the way of his eyes
local X,Y=A.P(-38,-60,104); local X2,Y2=A.P(104,26,112); A.item(900,string.format('\\path[draw=accento,line width=1.1,line cap=round,opacity=0.75,dash pattern=on 2 off 6] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X+8,Y,X+50,Y-16,X2-60,Y2-30,X2-16,Y2-4))
A.flush(); A.fine()
