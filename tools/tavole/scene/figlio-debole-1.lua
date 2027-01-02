-- 640 690
local A=ars; A.cx,A.cy=320,262; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(60,640,460); A.luna(84,84,30)
-- the heaven is a bank of clouds
local l={} for i=0,13 do local a=i*2*pi/14+0.2; l[#l+1]={148*cos(a),148*sin(a),-34+5*sin(i*2.3),40+6*sin(i*1.7)} end A.chioma(l,'c',{t=-1.1,line='c4',d=-3e5})
local p={} for i=0,40 do local a=i*pi/20; local r=150*(1+0.04*sin(5*a)+0.03*sin(9*a+1)); p[#p+1]={r*cos(a),r*sin(a),-12} end A.item(-2.9e5,A.pezzo(p,'c2','c4',0.9)); for _,q in ipairs{{-60,90,18},{70,-60,14},{100,50,16},{-100,-20,15},{20,112,12}} do local X,Y=A.P(q[1],q[2],-12); A.item(-2.8e5,f('\\path[draw=c4,line width=1,line cap=round,opacity=0.8] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-q[3],Y,X-q[3]*0.8,Y-q[3]*0.8,X+q[3]*0.8,Y-q[3]*0.8,X+q[3],Y)) end
-- Surabhi, the mother of cows, bends her head towards the earth
local sx,sy=G(214,262); local st=A.bue{x=sx,y=sy,z=-10,s=3.9,dir=-12,m='c',t=1.3,testa=19,d=100}
do local g={} for i=0,8 do local u=i/8; g[i+1]=st(8+9*u,7.5-1.5*u,25-9*sin(pi*u)) end A.nastro(g,1.5,'e',{t=1.2,d=101}) for i=1,7,2 do local q=g[i+1]; A.palla(q[1],q[2],q[3]-4,4.4,'e',{t=1.6,d=102}) end end
-- Indra has come to ask
local ix,iy=G(470,268); A.persona{x=ix,y=iy,z=-10,s=3.0,dir=130,veste='e',t=0.7,capo='corona',fascia='c',dx={15,6,34},sx={10,-9,30},d=90}
-- the tears fall on the field far below
local function goccia(X,Y,r) A.item(200,f('\\path[fill=c5,draw=chiaro,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',X,Y-2.2*r,X+1.4*r,Y-0.3*r,X+1.2*r,Y+r,X,Y+r,X-1.2*r,Y+r,X-1.4*r,Y-0.3*r,X,Y-2.2*r)) end
local e=st(29,4,20); local EX,EY=A.P(e[1],e[2],e[3]); for i,q in ipairs{{0,22,5},{3,58,5.5},{-3,98,6},{2,142,6},{-2,186,5.5},{3,226,5}} do goccia(EX+q[1],EY+q[2],q[3]) end
-- the earth: a furrowed field, the peasant, the two oxen
local ex,ey=G(322,566); A.isola(112,112,{x=ex,y=ey,fondo=52,seme=3,d=-9e5}); local dentro=A.dentro
for k=-5,5 do local t={} for i=0,24 do local y=ey-100+i*200/24; local x=ex+k*17; if dentro(x,y) then t[#t+1]={x,y,0.2} end end if #t>1 then A.item(-8e5,'\\path[draw=p1,line width=2.6,line cap=round] '..A.tikzpath(t)..';\\path[draw=p5,line width=0.8,line cap=round] '..A.tikzpath((function() local r={} for i,q in ipairs(t) do r[i]={q[1]+2.6,q[2],0.2} end return r end)())..';') end end
A.bue{x=ex-13,y=ey+34,s=1.1,dir='+y',m='e',t=0}; A.bue{x=ex+13,y=ey+34,s=1.1,dir='+y',m='c',t=1,magro=true,testa=19}
A.nastro({{ex-20,ey+56,33},{ex+22,ey+56,30}},1.3,'p',{t=1.8,curva=false,d=ex+ey+130}); A.nastro({{ex,ey+56,30},{ex,ey-10,6},{ex,ey-24,26}},1.2,'p',{t=1.8,curva=false,d=ex+ey+40})
local at=A.persona{x=ex,y=ey-40,s=1.25,dir='+y',veste='p',t=1.7,capo='turbante',chioma='e',fascia='e',dx={4,8,58},sx={12,-3,32}}; A.nastro({at(5,8,59),at(16,7,76),at(30,5,70),at(40,4,54)},0.7,'e',{t=2,d=ex+ey+150})
A.flush(); A.fine()
