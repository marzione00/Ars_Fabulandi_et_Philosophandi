-- 640 535
local A=ars; A.cx,A.cy=320,330
local function G(u,v) return v+u/1.732, v-u/1.732 end
A.sole(320,182,60); A.nuvola(238,64,0.85); A.nuvola(420,92,0.6)
A.isola(204,204,{fondo=100,seme=16})
local x,y=G(-214,-52); A.albero(x,y,0,2.9,{storto=4,t=-0.3}); x,y=G(212,-56); A.albero(x,y,0,3.0,{storto=-4,t=-0.3}); x,y=G(-120,-124); A.cedro(x,y,0,2.2); x,y=G(126,-122); A.cedro(x,y,0,2.0)
A.prato(190,190,40,{no={{0,0,60},{100,-40,60},{-40,100,60},{60,60,70}}})
for i,q in ipairs{{-236,40},{240,34},{-60,140},{150,112}} do x,y=G(q[1],q[2]); A.cespo(x,y,0,2.4,'c4') end
-- the fire between them
x,y=G(-10,70); A.fuoco(x,y,0,1.7)
-- the husband who forgives
x,y=G(-112,44); A.persona{x=x,y=y,s=2.7,dir=-30,veste='p',t=1.5,capo='crocchia',barba='p',posa='seduto',dx={13,4,46},sx={11,-6,30},fascia='e'}
-- Draupadī, with the hair she has sworn not to tie
x,y=G(104,44); local d=A.persona{x=x,y=y,s=2.7,dir=130,veste='e',t=0.6,capo='lunghi',posa='seduto',dx={13,5,40},sx={12,-6,32},fascia='c'}
for i,q in ipairs{{-4,2,0},{-5,-3,7},{-4,6,-7}} do A.nastro({d(-4,q[2]*0.5,38),d(-9,q[2],28),d(-12,q[2]+q[3]*0.3,14),d(-20,q[2]+q[3],2),d(-33,q[2]+q[3]*1.8,0.5)},function(u) return 9*(1-0.78*u) end,'e',{t=-1.6+0.5*i,d=x+y+48+i}) end
A.flush(); A.fine()
