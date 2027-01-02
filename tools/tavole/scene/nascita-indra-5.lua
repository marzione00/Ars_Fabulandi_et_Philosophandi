-- 640 600
local A=ars; A.cx,A.cy=320,344; local f=string.format
for k=1,5 do A.raw(f('\\path[draw=e%d,line width=7,opacity=0.5] (%.1f,214) arc[start angle=180,end angle=360,x radius=%.1f,y radius=%.1f];',6-k,320-(70+k*40),70+k*40,(70+k*40)*0.72)) end
A.isola(212,212,{fondo=80,seme=12}); A.fiume({{-150,-150},{-80,-60},{10,-10},{60,70},{80,160},{95,240}},function(u) return 22+10*u end,{cascata=92})
A.monte(-165,-160,0,58,92,{seme=4,d=-900}); A.monte(-100,-195,0,40,58,{seme=7,d=-905}); A.prato(195,195,40,{seme=5,no={{-90,90,60},{120,-50,60},{20,20,90}}})
-- the cart lies broken on the bank
A.ruota(-86,86,11,17,'+x',{}); local cx,cy=-40,70
A.box(cx-22,cy-14,6,44,30,6,'e',{dz=10}); A.nastro({{cx+18,cy,10},{cx+46,cy+8,2},{cx+70,cy+20,1}},2.2,'e',{t=0.4,curva=false}); A.nastro({{cx-20,cy+16,12},{cx-26,cy+18,34}},2,'e',{t=0.5,curva=false}); A.nastro({{cx+10,cy+16,12},{cx+16,cy+22,26}},2,'e',{t=0.5,curva=false})
for i=0,11 do local a=i*math.pi/6; A.nastro({{20,128,1.5},{20+17*math.cos(a),128+17*math.sin(a),1.5}},0.9,'e',{t=0.6,curva=false,d=150}) end; do local t={} for i=0,24 do local a=i*math.pi/12; t[#t+1]={20+17*math.cos(a),128+17*math.sin(a),1.5} end A.nastro(t,2,'e',{t=0.5,d=151}) end
-- the Dawn runs away
local at=A.persona{x=150,y=-96,s=2.0,dir='-y',veste='e',t=1.6,capo='lunghi',chioma='e',dx={14,6,38},sx={12,-7,46}}
A.foglia(at(-4,4,34),at(-26,10,26),7,'e5',{piega=4,d=120}); A.foglia(at(-4,0,30),at(-24,2,14),6,'e4',{piega=-4,d=119})
-- Indra with the thunderbolt
local a=A.persona{x=-120,y=-10,s=2.5,dir='+x',veste='c',t=0.9,capo='corona',fascia='e',dx={3,11,55},sx={13,-5,34}}; A.folgore(a(3,12,47),a(3,12,72),3.4,60)
A.flush(); A.fine()
