-- 640 600
local A=ars; A.cx,A.cy=320,356; local f=string.format
A.stelle(34,640,250)
A.isola(208,208,{fondo=92,seme=25}); A.prato(192,192,44,{seme=21,no={{20,20,80},{-90,80,60}}}); A.monte(-165,-130,0,52,80,{seme=3,d=-900})
-- Viṣṇu, who is the sacrifice, sleeps leaning his chin on the tip of the bow
local a=A.persona{x=-40,y=-40,s=2.9,dir='+x',veste='c',t=0.9,capo='corona',fascia='e',dx={9,8,30},sx={9,-8,30}}
A.arco(a(13,1,25),3.0,'+x',90)
-- the ants gnaw the string
for i=0,13 do local u=i/13; local X,Y=A.P(6+u*112,-34+96*u+16*math.sin(u*5),0.5); A.item(200+i,f('\\path[fill=e4,draw=linea,line width=0.4] (%.1f,%.1f) ellipse (4 and 2.6) (%.1f,%.1f) circle (2.4);',X,Y,X-5,Y-2)) end
do local pts={{118,64},{150,60},{160,96},{130,112}}; A.tornio(138,86,0,{{24,0},{16,16},{8,34},{0,44}},'e',{t=-0.4}) end
-- the gods wait, seated a little way off
for i,c in ipairs{'e','p','e'} do A.persona{x=-150+i*34,y=92+i*18,s=1.35,dir='-y',veste=c,t=c=='p' and 1.4 or 1,capo='corona',posa='seduto',dx={12,5,29},sx={12,-5,29}} end
A.flush(); A.fine()
