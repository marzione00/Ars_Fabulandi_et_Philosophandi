-- 640 530
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,338
A.sole(320,112,70)
A.isola(214,206,{fondo=90,seme=23,tinta='e2'})
-- the altar in the middle of the field
A.box(-50,-50,0,88,88,8,'p',{dz=-60}); A.fuoco(-6,-6,8,3.3)
-- the octagonal post
do local px,py,R,H=-112,-112,15,150; for k=0,7 do local a,b=(k-0.5)*pi/4,(k+0.5)*pi/4; local m=(a+b)/2; if cos(m)+sin(m)>-0.1 then A.face({{px+R*cos(a),py+R*sin(a),0},{px+R*cos(b),py+R*sin(b),0},{px+R*cos(b),py+R*sin(b),H},{px+R*cos(a),py+R*sin(a),H}},A.shade('p',{cos(m),sin(m),0.2},1),{line='linea'}) end end
  local t={} for k=0,7 do local a=(k-0.5)*pi/4; t[#t+1]={px+R*cos(a),py+R*sin(a),H} end A.face(t,'p5',{line='linea',dz=90}); for i,u in ipairs{0.6,0.78} do A.tornio(px,py,H*u,{{17,0},{17.6,7}},'e',{t=1,orli={1,2},d=-41+i}) end end
-- the elephants are the priests, the horses recite
A.elefante{x=-152,y=26,s=1.8,dir=-8,t=1}; A.elefante{x=26,y=-152,s=1.8,dir=98,t=1}
for _,c in ipairs{{122,-92},{150,-52}} do A.cavallo{x=c[1],y=c[2],s=1.6,dir=160,m='c',t=0.4} end
-- the drums
for _,c in ipairs{{-98,92,1.15},{-54,114,0.95}} do local x,y,k=c[1],c[2],c[3]; A.tornio(x,y,0,{{15*k,0},{23*k,10*k},{24*k,24*k},{19*k,36*k}},'e',{t=0.3,orli={1,4}}); local X,Y=A.P(x,y,36*k); A.item(x+y+40,string.format('\\path[fill=chiaro,draw=linea,line width=1] (%.1f,%.1f) ellipse (%.1f and %.1f); \\path[draw=grigio,line width=0.8] (%.1f,%.1f) ellipse (%.1f and %.1f);',X,Y,19*k*1.2247,19*k*0.707,X,Y,13*k*1.2247,13*k*0.707))
  for i=1,3 do A.item(x+y+41,string.format('\\path[draw=accento,line width=%.1f,line cap=round,opacity=%.2f] (%.1f,%.1f) arc (205:335:%.1f and %.1f);',2.4-0.4*i,1-0.2*i,X-(16+7*i)*k*0.9,Y-(10+9*i)*k,(16+7*i)*k,(12+4*i)*k)) end end
-- the arrows are the ladles
for i,c in ipairs{{-6,68},{16,68},{38,64},{60,54}} do local x,y=c[1],c[2]; local b={x+5,y-5,46}; A.nastro({{x,y,0},b},1.3,'p',{t=2.4,curva=false}); for _,o in ipairs{-1,1} do A.foglia({x+3.6,y-3.6,32},{x+5.2+4*o,y-5.2-4*o,50},2.6,'c5',{d=x+y+50}) end end
-- the one who performs the rite
local at=A.persona{x=76,y=2,s=2.3,dir=184,veste='c',t=0.6,capo='capelli',dx={15,4,42},sx={9,-8,30},fascia='e',d=150}
A.nastro({at(8,6,41),at(33,2,37)},1.7,'p',{t=2.4,curva=false,d=152}); A.foglia(at(32,2,37.2),at(41,1,35.6),6,'stella',{line='accento',w=0.8,d=153}); local b=at(-6,8,33); A.arco(b,1.7,130,151)
-- the guests, seated all round
A.sciacallo{x=-4,y=176,s=1.8,dir=-50,m='e',t=0.3}; A.sciacallo{x=180,y=6,s=1.8,dir=138,m='e',t=0.3}
for _,c in ipairs{{62,160,-46},{158,70,140}} do local vt=A.uccello{x=c[1],y=c[2],s=2.7,dir=c[3],m='p',t=1.8}; for k=0,2 do local p=vt(6.4,2.6-2*k,12.4); A.palla(p[1],p[2],p[3],4.6,'p',{t=3,d=c[1]+c[2]+60+k*0.1}) end end
A.flush(); A.fine()
