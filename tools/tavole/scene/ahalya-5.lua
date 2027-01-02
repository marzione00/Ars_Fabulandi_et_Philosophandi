-- 640 560
local A=ars; A.cx,A.cy=320,330
A.stanza(176,{porta={'x',70,52,78},finestra={'y',20,44,44,34},alto=104})
A.lampada(-150,-140,0,1.9)
-- Diti sleeps with her feet where the head should be; the pillow is on the other side
A.letto(-30,-10,0,2.5,'-y'); local q=A.giacente{x=-30,y=-22,z=38,s=2.5,dir='+y',veste='e',t=0.9,chioma='e',d=170}
-- Indra, who served her, has become very small; the thunderbolt in his hand
local a=A.persona{x=118,y=70,s=1.25,dir='-x',veste='c',t=1,capo='corona',fascia='e',dx={12,6,40},sx={11,-5,30}}; A.folgore(a(12,7,34),a(16,7,52),2.2,300)
A.vaso(120,-120,0,1.6,{pieno='c4'}); A.ciotola(60,130,0,1.5,{pieno='c4'}); A.ghirlanda({{-130,110,0},{-112,128,0},{-92,122,0},{-80,138,0}},3.6,'e')
A.flush(); A.fine()
