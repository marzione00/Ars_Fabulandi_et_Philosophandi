-- 640 540
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=318,344
A.stelle(70,640,420); A.disco(150,140,76,{op=0.5,tinta='c3'}); A.luna(150,140,44)
-- a road of clouds
for i,p in ipairs{{-128,4,1.5},{-36,14,1.7},{62,10,1.75},{146,16,1.35}} do A.nube(p[1],p[2],-6,p[3],{t=-0.5,d=-5e5+p[1]+p[2]}) end
-- the seers: far row, near row
local vesti={'p','e','c','p'}
for i=0,3 do local x=-96+i*62; A.persona{x=x,y=-30,z=6,s=1.42-(i%2)*0.08,dir='+x',veste=vesti[i+1],t=0.6,capo='crocchia',chioma='p',tc=0.6,barba='p',sx={2,-7,46},d=x-60} end
local L=62; A.nastro({{-150,-30,L+14},{170,-30,L+14}},2.6,'e',{t=0.6,curva=false,d=60})
-- the litter with the king
A.box(-46,-26,L+12,92,52,7,'e',{dz=-10}); A.box(-46,-26,L+19,10,52,46,'e',{dz=-14})
for _,p in ipairs{{-44,-24},{42,-24}} do A.tornio(p[1],p[2],L+19,{{2.4,0},{1.8,82},{2.8,86}},'e',{t=0.4,d=40+p[1]*0.1}) end
local at=A.persona{x=-6,y=0,z=L+21,s=1.9,dir='+x',veste='c',t=0.6,capo='corona',posa='seduto',sx={12,-6,46},fascia='e',d=130}
-- his leg: the foot reaches the head of the seer in front
A.nastro({{10,8,L+27},{34,14,L+30},{52,24,L+20},{64,30,L+14}},function(u) return 5-2*u end,'c',{t=0.4,d=230}); A.uovo(68,33,L+13,8,4.6,4,'p',{t=1.5,d=231})
for _,p in ipairs{{-44,24},{42,24}} do A.tornio(p[1],p[2],L+19,{{2.4,0},{1.8,82},{2.8,86}},'e',{t=0.4,d=160+p[1]*0.1}) end
A.box(-54,-34,L+104,108,68,4,'e',{dz=200}); A.tornio(0,0,L+108,{{38,0},{28,9},{10,20},{3,28},{0,38}},'e',{t=-0.3,d=420})
A.nastro({{-150,30,L+14},{170,30,L+14}},2.6,'e',{t=1,curva=false,d=200})
for i=0,3 do local x=-96+i*62; local ag=i==2; A.persona{x=x+(ag and 46 or 0)+(i==3 and 52 or 0),y=34,z=6,s=ag and 1.12 or 1.45-(i%2)*0.07,dir=ag and '-x' or '+x',veste=ag and 'e' or vesti[4-i],t=ag and 0.9 or 0.6,capo='crocchia',chioma='p',tc=0.6,barba='p',dx=ag and {5,7,56} or {2,7,46},d=240+x} end
-- the anger of the smallest one
local X,Y=A.P(74,34,86); for i=0,8 do local a=(-160+i*18)*pi/180; A.raw('') A.item(900,string.format('\\path[draw=accento,line width=1.3,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);',X+15*cos(a),Y+15*sin(a),X+25*cos(a),Y+25*sin(a))) end
A.flush(); A.fine()
