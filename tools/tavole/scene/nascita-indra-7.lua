-- 640 520
local A=ars; A.cx,A.cy=320,312; local f=string.format
A.sole(530,84,28); A.nuvola(120,84,0.9); A.nuvola(330,54,0.55)
A.isola(210,210,{fondo=90,seme=14})
for i=0,4 do A.monte(-176+i*40,-60-i*26,0,40,70+((i*37)%30),{seme=i+2,n=8,d=-900+i}) end
A.prato(195,195,44,{seme=6,no={{30,20,70},{110,-60,50},{-60,140,60}}})
-- the boar guards the porridge of rice
A.cinghiale{x=20,y=0,s=3.1,dir='+y',t=-0.2}
A.vaso(104,-70,0,2.0,{pieno='p5'}); A.vaso(138,-40,0,1.5,{pieno='p5'})
for i=0,4 do local X,Y=A.P(104,-70,40+i*9); A.item(300,f('\\path[draw=p5,line width=1.2,opacity=%.2f] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',0.8-0.13*i,X-6,Y,X-12,Y-5,X+10,Y-5,X+4,Y-10)) end
-- Indra draws the bow
local a=A.persona{x=-50,y=158,s=2.2,dir='-y',veste='c',t=0.9,capo='corona',fascia='e',dx={4,6,38},sx={17,-4,38}}; A.arco(a(17,-4,14),2.1,'-y',205); A.nastro({a(2,2,38),a(24,-3,38)},0.9,'p',{t=3,curva=false,d=206}); A.foglia(a(22,-3,38),a(28,-3.5,38),2,'c5',{d=207})
A.flush(); A.fine()
