-- 640 600
local A=ars; A.cx,A.cy=320,350; local f=string.format
A.lampo(96,70,1); A.lampo(548,92,0.9); for i=0,40 do local X,Y=24+(i*149.3)%600,20+(i*i*37.7+i*53)%170; A.raw(f('\\path[draw=c3,line width=0.9] (%.1f,%.1f) -- (%.1f,%.1f);',X,Y,X-4,Y+13)) end
-- the forty-nine brothers, seven by seven, on the clouds
for r=0,2 do A.nube(-150+r*75,-75-r*75,120-((r==1) and -18 or 0),1.5) end
local k=0; for r=0,2 do for i=0,6 do local a=(i-3); A.figurina(-150+r*75+a*9+12,-75-r*75-a*9+12+((i%2)*10),142+((r==1) and 18 or 0),1.0,{veste=(i%2==0) and 'c' or 'e',t=3+(i%2),capo='corona',d=-200+i+r*10}); A.raw('') end end
A.isola(200,200,{fondo=88,seme=18}); A.prato(185,185,44,{seme=12,no={{20,30,80}}}); A.palma(-150,110,0,1.5); A.palma(-178,60,0,1.2)
A.persona{x=30,y=-20,s=2.4,dir='+y',veste='e',t=1,capo='velo',chioma='p',tc=1.6,dx={12,6,34},sx={12,-5,30}}
A.persona{x=20,y=104,s=2.1,dir='-y',veste='c',t=0.9,capo='corona',fascia='e',dx={9,2,36},sx={9,-2,36}}
A.flush(); A.fine()
