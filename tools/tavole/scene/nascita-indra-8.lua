-- 640 540
local A=ars; A.cx,A.cy=320,340; local f=string.format; local pi=math.pi
local X0,Y0=318,112; for i=0,31 do local a=i*pi/16; A.raw(f('\\path[draw=accento,line width=1.4,opacity=0.8] (%.1f,%.1f) -- (%.1f,%.1f);',X0+64*math.cos(a),Y0+64*math.sin(a),X0+(i%2==0 and 104 or 84)*math.cos(a),Y0+(i%2==0 and 104 or 84)*math.sin(a))) end; A.raw(f('\\path[fill=e3,draw=accento,line width=1.4] (%d,%d) circle (54);\\path[draw=e5,line width=1] (%d,%d) circle (40) (%d,%d) circle (12);',X0,Y0,X0,Y0,X0,Y0)); for i=0,11 do local a=i*pi/6; A.raw(f('\\path[draw=e5,line width=1.6] (%.1f,%.1f) -- (%.1f,%.1f);',X0+12*math.cos(a),Y0+12*math.sin(a),X0+40*math.cos(a),Y0+40*math.sin(a))) end
A.isola(212,212,{fondo=86,seme=16,tinta='p3'}); A.prato(195,195,40,{seme=9,no={{-40,40,90},{90,70,60}}}); A.monte(-170,-60,0,46,64,{seme=4,d=-900})
-- the chariot of Kutsa with its two horses
A.carro(-70,30,0,1.9,'+x'); A.cavallo{x=10,y=14,s=1.5,dir='+x',corsa=true}; A.cavallo{x=10,y=52,s=1.5,dir='+x',corsa=true,t=0.9}
A.persona{x=-66,y=26,z=25,s=1.9,dir='+x',veste='e',t=0.8,capo='corona',fascia='c',dx={14,5,34},sx={14,-5,34},d=40}
-- Indra, who resembles him, holds the wheel torn from the Sun
local a=A.persona{x=112,y=-84,s=2.5,dir='+y',veste='c',t=0.9,capo='corona',fascia='e',dx={5,8,58},sx={5,-8,58}}; A.ruota(112,-84,178,26,'+y',{d=300})
-- Śuṣṇa, the serpent of drought, flees
A.serpente({{30,190,2},{70,170,6},{100,186,3},{130,150,6},{150,160,16},{168,140,34}},{w=7,m='e',t=-0.5,cappuccio=2})
A.flush(); A.fine()
