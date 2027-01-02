-- 640 590
local A=ars; A.cx,A.cy=320,352
local function G(u,v) return v+u/1.732, v-u/1.732 end
A.stelle(50,640,330); A.luna(196,150,82)
A.isola(200,200,{fondo=100,seme=15})
local x,y=G(214,-60); A.monte(x,y,0,54,150,{seme=3,d=-250}); x,y=G(160,-116); A.monte(x,y,0,46,96,{seme=6,d=-260})
A.prato(186,186,26,{no={{-60,-60,110},{60,60,60}}})
-- the steps and the throne of the old king
for k=0,3 do local r=88-16*k; A.box(-66-r,-66-r,k*13,2*r,2*r,13,'p',{dz=-130+k*8,t=0}) end
A.box(-66-32,-66-32,52,64,64,22,'e',{dz=-60}); A.box(-66-38,-66-32,52,8,64,104,'e',{dz=-80}); A.box(-66-30,-66-38,52,62,8,104,'e',{dz=-80})
A.persona{x=-60,y=-60,z=74,s=3.1,dir=45,veste='c',t=0.5,capo='corona',barba='p',posa='seduto',dx={11,10,31},sx={12,-12,42},fascia='e',d=40}
-- two lamps
for i,q in ipairs{{-150,4},{150,4}} do x,y=G(q[1],q[2]); A.tornio(x,y,0,{{11,0},{4,6},{3.4,58},{11,66}},'e',{t=0}); A.fuoco(x,y,64,0.95) end
-- Bali, young, asks
x,y=G(20,122); A.persona{x=x,y=y,s=1.9,dir=-135,veste='e',t=0.7,capo='tiara',dx={9,5,40},sx={9,-5,40},fascia='c'}
A.flush(); A.fine()
