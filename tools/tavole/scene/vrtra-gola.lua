-- 640 590
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,392
A.stelle(20,640,90); A.sole(320,70,26); A.nuvola(470,74,0.6)
A.isola(198,198,{fondo=100,seme=6})
-- the gorge: two walls of rock
A.monte(-140,-120,0,86,210,{seme=3,n=10,d=-400}); A.monte(-50,-170,0,70,250,{seme=5,n=9,neve=true,d=-420}); A.monte(70,-160,0,76,200,{seme=7,n=10,d=-400}); A.monte(-176,-20,0,60,150,{seme=2,n=9,d=-380}); A.monte(160,-130,0,50,120,{seme=9,n=8,d=-380})
-- the mouth of the cave
local X,Y=A.P(-60,-70,0); A.item(-300,string.format('\\path[fill=p1,draw=linea,line width=1] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',X-74,Y+22,X-80,Y-70,X-34,Y-112,X+4,Y-110,X+46,Y-106,X+74,Y-60,X+70,Y+22))
A.prato(184,184,34,{no={{-20,-20,90},{96,60,50}}}); A.cedro(150,-40,0,1.5); A.cedro(-150,110,0,1.6)
-- Bhīma in the coils
A.persona{x=-6,y=-6,s=3.1,dir=45,veste='e',t=0.2,capo='capelli',chioma='e',largo=1.12,d=0}
local p={{-70,-96,10},{-96,-60,12},{-70,-20,12}} for i=0,40 do local t=i/40; local a=(200+t*1000)*pi/180; local r=40-8*t; p[#p+1]={-6+r*cos(a),-6+r*sin(a),12+t*78} end
local sm=A.liscia(p,2); for i=1,#sm-3,3 do local q={sm[i],sm[i+1],sm[i+2],sm[i+3]}; local m=sm[i+1]; local near=(m[1]+6)+(m[2]+6)>0; local u=i/#sm; A.nastro(q,function(v) return math.min(13,4+60*u)*(1-0.12*u) end,'c',{curva=false,t=0.2,d=(near and 60 or -60)+i*0.1+((i<8) and -40 or 0)}); if near then local X,Y=A.P(m[1],m[2],m[3]); A.item(60.05+i*0.1,string.format('\\path[draw=e5,line width=1.3,opacity=0.9] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',X-7,Y,X,Y-6,X+7,Y,X,Y+6)) end end
local e=sm[#sm]; A.nastro({e,{e[1]+22,e[2]+4,108},{58,12,116},{88,20,104}},function(u) return 11.5-2*u end,'c',{t=0.2,d=120})
-- the head that asks, with the last jewel of a king upon it
A.uovo(102,24,99,19,13,10,'c',{dir=12,t=0.6,d=125}); A.palla(108,32,105,2.6,'e',{t=2,d=126}); A.palla(94,20,111,5,'e',{t=2.2,d=126})
-- Yudhiṣṭhira answers
A.persona{x=158,y=62,s=2.05,dir='-x',veste='p',t=1.3,capo='crocchia',chioma='e',dx={12,6,42},sx={4,-7,24},fascia='c',d=420}
A.flush(); A.fine()
