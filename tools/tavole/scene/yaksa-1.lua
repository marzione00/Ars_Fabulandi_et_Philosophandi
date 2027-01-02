-- 640 540
local A=ars; A.cx,A.cy=320,356; local f=string.format
A.stelle(26,640,200)
local X0,Y0=430,188; for k=1,5 do A.raw(f('\\path[draw=accento,line width=0.9,opacity=%.2f] (%d,%d) circle (%d);',0.75-0.12*k,X0,Y0,52+k*24)) end
for i=0,23 do local a=i*math.pi/12; A.raw(f('\\path[draw=stella,line width=1.1,opacity=0.55] (%.1f,%.1f) -- (%.1f,%.1f);',X0+62*math.cos(a),Y0+62*math.sin(a),X0+(i%2==0 and 92 or 78)*math.cos(a),Y0+(i%2==0 and 92 or 78)*math.sin(a))) end
A.isola(205,205,{fondo=96,seme=4}); A.prato(190,190,46,{seme=2,no={{40,-40,60},{-10,90,50},{30,60,40}}})
A.cedro(-170,-60,0,2.0); A.cedro(-130,-130,0,2.3); A.cedro(-165,30,0,1.6); A.albero(160,-130,0,1.8,{})
-- the unknown being: tall, without ornaments, made of light
A.persona{x=80,y=-55,z=0,s=3.1,dir='+y',veste='c',t=2.6,pelle='c',tp=3,capo='rasato',dx={9,6,30},sx={16,-5,22}}
-- the blade of grass
local q={38,62,0}; A.nastro({q,{40,60,18},{34,66,30}},function(u) return 1.5-1.1*u end,'c',{t=2,d=130}); A.nastro({q,{44,66,14}},function(u) return 1.2-0.8*u end,'c',{t=1,d=130}); local X,Y=A.P(38,62,0); A.item(-6e5,f('\\path[fill=p5,opacity=0.5] (%.1f,%.1f) ellipse (26 and 13);',X,Y))
-- Agni rushes at it, all flames
A.fuoco(-46,128,0,1.9); A.persona{x=-46,y=128,z=8,s=2.1,dir='-y',veste='e',t=1.2,capo='corona',chioma='e',fascia='p',dx={15,5,30},sx={15,-5,34},d=150}
for i=0,8 do local a=i*math.pi/8; A.foglia({-46+16*math.cos(a),128-10*math.sin(a),60},{-46+44*math.cos(a),128-24*math.sin(a),92+((i%2)*14)},6,i%2==0 and 'e5' or 'e4',{d=90}) end
-- the other gods watch from a cloud
A.nube(-120,-175,118,1.2); for i,c in ipairs{'c','e','c'} do A.figurina(-150+i*16,-158-i*14,120,1.0,{veste=c,t=3,capo='corona'}) end
A.flush(); A.fine()
