-- 640 590
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,420
A.stelle(44,640,260); A.luna(96,96,30,{fase=0.35})
A.isola(192,192,{fondo=96,seme=5})
A.prato(182,182,40,{no={{0,0,92},{96,20,46},{-120,70,50}}})
-- the enclosure: posts with a rope
for i=0,7 do local a=(100+i*36)*pi/180; local x,y=150*cos(a),150*sin(a); if i<8 then A.tornio(x,y,0,{{3,0},{2.4,30},{3.6,32},{0,37}},'e',{t=-0.4}) end end
-- the altar
A.prism(0,0,0,66,12,8,'p',{rot=22.5,t=0.4}); A.prism(0,0,12,46,10,8,'e',{rot=22.5,t=-1})
-- the serpent that comes out of the flame
local function f(k,w) local X,Y=A.P(0,0,22); return string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle',X,Y+8,X-70*k*w,Y-10*k,X-34*k*w,Y-90*k,X+8*k,Y-176*k,X+6*k,Y-100*k,X+76*k*w,Y-36*k) end
A.item(60,'\\path[fill=e2,draw=accento,line width=1.1] '..f(1.05,1)..';\\path[fill=e3] '..f(0.9,0.95)..';')
local p={} for i=0,26 do local t=i/26; local a=t*4.2*pi+0.6; local r=34*(1-0.25*t)*math.min(1,0.25+t*2.2); p[#p+1]={r*cos(a),r*sin(a),18+t*188} end
p[#p+1]={16,30,226}; p[#p+1]={34,54,222}
A.serpente(p,{w=12,m='c',n=4,pezzi=26,d=nil,cappuccio=2.5,passo=5,t=0.3})
A.item(150,'\\path[fill=e4,draw=accento,line width=0.8] '..f(0.42,1.5)..';\\path[fill=e5] '..f(0.28,1.5)..';\\path[fill=chiaro] '..f(0.15,1.5)..';')
-- Tvaṣṭṛ pours the last drops
local at=A.persona{x=110,y=16,s=2.15,dir='-x',veste='p',t=0.9,capo='crocchia',chioma='c',barba='c',dx={15,3,42},sx={13,-5,40},fascia='e',d=260}
local c=at(18,1,43); A.tornio(c[1],c[2],c[3]-6,{{4,0},{9,5},{10.5,11}},'e',{t=1.2,orli={1,3},d=270})
local a={A.P(c[1]-9,c[2],c[3]+2)}; local b={A.P(44,6,34)}; A.item(271,string.format('\\path[draw=c5,line width=2.4,line cap=round] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',a[1],a[2],a[1]-14,a[2]-4,b[1]+6,b[2]-40,b[1],b[2]))
A.vaso(40,128,0,2.1,{m='c',t=-0.2}); A.vaso(-40,120,0,1,{m='e'}); A.vaso(-70,104,0,1,{m='e'})
A.flush(); A.fine()
