-- 640 600
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,372
A.stelle(50,640,260); A.disco(320,190,150,{op=0.3})
-- Brahmā on his lotus, above a stair of clouds
A.nube(-70,-70,10,2.3,{t=-0.4,d=-400}); A.loto(-70,-70,22,2.9,{m='e'})
local X,Y=A.P(-70,-70,92); for k=3,1,-1 do A.item(-300,string.format('\\path[draw=stella,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',0.75-0.17*k,X,Y,34+k*20)) end
A.persona{x=-70,y=-70,z=52,s=2.3,dir=45,veste='c',t=0.9,capo='corona',posa='seduto',barba='p',dx={12,5,40},sx={12,-5,29},fascia='e',d=-60}
A.nube(56,70,-14,2.2,{t=-0.6,d=-200}); A.nube(112,-20,-20,1.5,{t=-0.8,d=-260}); A.nube(-20,112,-20,1.5,{t=-0.8,d=-260}); A.nube(132,110,-26,1.3,{t=-0.8,d=-210})
-- Indra bent, and she who will not let go
A.persona{x=26,y=76,z=2,s=2.35,dir='-x',veste='e',t=0.5,capo='corona',posa='ginocchio',dx={14,5,22},sx={13,-5,22},fascia='c',d=200}
local at=A.persona{x=84,y=72,z=30,s=2.0,dir='-x',veste='p',t=-0.6,tp=-0.4,pelle='p',capo='rasato',dx={22,1,30},sx={22,-3,33},d=190}
-- her hair stands on end; her necklace is of small skulls
local h=at(-1,0,56); for i=0,12 do local a=(-175+i*29)*pi/180; local p=at(-2+4*cos(a),4*sin(a),57); local q=at(-6+15*cos(a),15*sin(a),74+5*sin(i*2.1)); A.nastro({p,{(p[1]+q[1])/2+2,(p[2]+q[2])/2,(p[3]+q[3])/2+3},q},function(u) return 1.8-1.5*u end,'e',{t=-1,d=189+i*0.01}) end
for i=0,6 do local a=(-70+i*26)*pi/180; local p=at(-9.5*cos(a)*0.9,9.5*sin(a),36-4*cos(a)); A.palla(p[1],p[2],p[3],2.9,'p',{t=3,d=191+i*0.1}) end
for i=0,5 do local a=at(-11+i*1.5,6+i*1.2,3); A.foglia(a,{a[1]+6,a[2]+5,a[3]-16-3*(i%2)},4,'p'..(2+i%2),{d=191}) end
-- those who will have to take a part of her wait below: fire, tree, water
A.fuoco(150,-120,-10,1.4); A.albero(-130,140,-10,1.3); A.vaso(150,170,-10,1.2,{m='c',pieno='c4'})
A.nube(150,-120,-22,1.1,{t=-0.9,d=-300}); A.nube(-130,140,-22,1.1,{t=-0.9,d=-300}); 
A.flush(); A.fine()
