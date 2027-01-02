-- 640 570
local A=ars; A.cx,A.cy=310,350
local function G(u,v) return v+u/1.732, v-u/1.732 end
A.nuvola(112,92,1.9); A.nuvola(300,76,1.7); A.nuvola(526,86,1.95); A.nuvola(410,104,1.5,{tinta='c1'}); A.lampo(228,112,1.0)
A.isola(204,204,{fondo=100,seme=14})
for _,q in ipairs{{-130,70,60,18},{36,118,66,15},{100,-60,46,13},{-90,-70,40,11}} do local p={} for i=0,11 do local a=i*math.pi/6; local x,y=G(q[1]+q[3]*math.cos(a)*(1+0.1*math.sin(3*a)),q[2]+q[4]*math.sin(a)); p[#p+1]={x,y} end A.acqua(p,{tinta='c2'}) for k=-1,1 do local X,Y=A.P(G(q[1]+k*q[3]*0.5,q[2]+k*3)); A.item(-8e5,string.format('\\path[draw=ciano,line width=0.9,opacity=0.9] (%.1f,%.1f) ellipse (9 and 3.4) (%.1f,%.1f) ellipse (4 and 1.5);',X,Y,X,Y)) end end
for i,q in ipairs{{-200,20},{-60,-110},{20,-90},{200,30},{-170,110},{130,96},{-30,150},{80,160},{170,-40}} do local x,y=G(q[1],q[2]); A.cespo(x,y,0,1.7+0.3*(i%3),'c4') end
A.prato(190,190,46,{seme=3,no={{20,20,60}}})
local x,y=G(-196,-46); A.albero(x,y,0,2.3,{storto=4})
-- the god on his cloud, the priest sent ahead
x,y=G(150,20); A.nube(x,y,52,1.45); A.persona{x=x,y=y,z=58,s=2.35,dir=130,veste='p',t=1.5,capo='corona',dx={13,5,36},sx={13,-5,38},fascia='e',d=x+y+90}
x,y=G(30,50); A.persona{x=x,y=y,s=1.95,dir=135,veste='c',t=0.3,capo='crocchia',barba='p',dx={10,1,37},sx={10,-1,37},fascia='e'}
x,y=G(-96,46); A.persona{x=x,y=y,s=2.5,dir=-42,veste='e',t=0.5,capo='crocchia',barba='p',dx={12,6,32},sx={12,-7,33},fascia='p'}
A.flush(); A.pioggia(20,620,104,500,220); A.fine()
