-- 640 560
local A=ars; A.cx,A.cy=320,318; local f=string.format
A.sole(96,90,26); A.stormo(430,70,1.1,7)
A.isola(210,210,{fondo=88,seme=23}); A.monte(-150,-150,0,54,86,{seme=6,d=-900}); A.monte(-90,-185,0,40,54,{seme=2,d=-905})
-- the river whose water has become milk for two, while the others thirst
A.fiume({{-130,-130},{-70,-60},{0,-10},{50,50},{60,130},{90,240}},function(u) return 20+44*math.sin(math.pi*u)^2 end,{tinta='p5',cascata=86})
A.persona{x=44,y=0,s=1.9,z=0,dir='+y',veste='e',t=1,posa='acqua',capo='lunghi',chioma='e',dx={11,5,38},sx={10,-6,42}}
A.persona{x=30,y=78,s=1.9,z=0,dir='-y',veste='c',t=0.9,posa='acqua',capo='lunghi',chioma='e',dx={10,6,44},sx={11,-5,36}}
A.prato(195,195,40,{seme=19,no={{0,0,80},{60,90,80},{-90,110,60},{130,-70,60}}})
-- on the banks dry trees and a thirsty herd
A.bue{x=-110,y=92,s=1.5,dir='+x',magro=true,testa=12,t=0.9}; A.bue{x=150,y=-70,s=1.4,dir='+y',magro=true,testa=14,t=0.9}
for _,q in ipairs{{-160,20,1},{110,-140,1.1}} do local x,y,s=q[1],q[2],q[3]; A.nastro({{x,y,0},{x+3,y,28*s},{x-2,y+2,58*s}},function(u) return 4-2.4*u end,'e',{t=-0.6}); for k,b in ipairs{{20,-14,26},{-22,10,24},{14,16,18},{-12,-16,20}} do A.nastro({{x+2,y,(26+k*7)*s},{x+b[1]*0.6,y+b[2]*0.6,(36+k*7)*s},{x+b[1],y+b[2],(44+k*8)*s}},function(u) return 2-1.5*u end,'e',{t=-0.6}) end end
A.flush(); A.fine()
