-- 640 600
local A=ars; A.cx,A.cy=320,350; local f=string.format
A.nuvola(110,70,1.1); A.nuvola(540,64,1.0); A.lampo(560,110,0.9)
A.isola(210,210,{fondo=90,seme=21}); A.prato(195,195,46,{seme=14,no={{0,20,90},{120,-60,60}}}); A.albero(-165,-100,0,2.1,{}); A.capanna(-150,40,0,1.3,{})
-- the place of the sacrifice: the fire, the grass, the cups
A.acqua({{-50,-30},{60,-30},{60,80},{-50,80}},{tinta='p4',curva=false}); A.fuoco(6,24,0,2.1); A.ciotola(44,66,0,1.3,{pieno='c4'}); A.ciotola(18,72,0,1.3,{pieno='c4'})
-- Agastya, small, between the two
A.persona{x=-30,y=112,s=1.5,dir='-y',veste='p',t=1.4,capo='crocchia',barba='c',dx={9,2,36},sx={9,-2,36}}
-- Indra claims the offering
A.persona{x=-96,y=-20,s=2.5,dir='+x',veste='c',t=0.9,capo='corona',fascia='e',dx={15,6,40},sx={9,-6,30}}
-- the Maruts arrive on their cloud, all of the same age
A.nube(130,-110,40,1.6); for i=0,4 do A.persona{x=100+i*17,y=-96-i*13+((i%2)*14),z=44,s=1.35,dir='+y',veste=(i%2==0) and 'e' or 'p',t=(i%2==0) and 1 or 1.6,capo='tiara',chioma='e',dx={10,5,34},d=120+((i%2)*6)+i*0.1} ; A.nastro({{106+i*17,-90-i*13+((i%2)*14),46},{106+i*17,-90-i*13+((i%2)*14),132}},0.9,'e',{t=1,curva=false,d=128+i*0.1}) end
A.flush(); A.fine()
