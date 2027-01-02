-- 640 600
local A=ars; A.cx,A.cy=320,356; local f=string.format
A.disco(320,210,176,{op=0.3}); A.isola(208,208,{fondo=90,seme=33}); A.prato(195,195,34,{seme=33,no={{0,0,130}}}); A.fiume({{-180,-60},{-150,40},{-110,110},{-90,240}},15,{cascata=90}); A.monte(-175,-90,0,44,60,{seme=3,d=-900})
-- the loom, and on it the god who is being woven again from the feet upwards
local x0,y0=-10,-20; A.nastro({{x0-62,y0,0},{x0-62,y0,186}},4,'e',{t=-0.2,curva=false}); A.nastro({{x0+62,y0,0},{x0+62,y0,186}},4,'e',{t=-0.2,curva=false}); A.nastro({{x0-72,y0,182},{x0+72,y0,182}},4,'e',{t=0.3,curva=false,d=170})
local g={} for i=-13,13 do g[#g+1]=A.tikzpath{{x0+i*4.2,y0,180},{x0+i*4.2,y0,6}} end A.item(-20,'\\path[draw=p5,line width=0.6,opacity=0.9] '..table.concat(g,' ')..';')
A.persona{x=x0,y=y0+2,z=8,s=2.7,dir='+y',veste='c',t=0.9,capo='corona',fascia='e',dx={4,9,24},sx={4,-9,24},d=60}
local h={} for k=0,10 do h[#h+1]=A.tikzpath{{x0-58,y0+3,10+k*6},{x0+58,y0+3,10+k*6}} end A.item(61,'\\path[draw=c5,line width=0.9,opacity=0.75] '..table.concat(h,' ')..';')
-- the two physicians and Sarasvatī
A.persona{x=-96,y=70,s=1.9,dir='+x',veste='e',t=1,capo='tiara',chioma='e',fascia='p',dx={14,6,40},sx={13,-5,46}}; A.persona{x=92,y=-62,s=1.9,dir='+y',veste='e',t=1,capo='tiara',chioma='e',fascia='p',dx={12,7,44},sx={12,-7,52}}
A.persona{x=60,y=108,s=2.1,dir='-y',veste='p',t=1.6,capo='lunghi',chioma='e',dx={14,6,42},sx={12,-6,34}}; A.nastro({{66,80,86},{50,40,70},{48,0,64}},0.9,'p',{t=3,d=200})
-- wool, lead, barley, and the hair of the three beasts
A.cesta(-30,110,0,1.3,{pieno='p'}); A.palla(6,130,9,9,'c',{t=-1}); A.cesta(122,40,0,1.2,{pieno='e'}); for i=0,4 do A.nastro({{-70+i*5,128,0},{-71+i*5,128,14},{-68+i*6,131,26}},0.7,'c',{t=1.4}) end
A.flush(); A.fine()
