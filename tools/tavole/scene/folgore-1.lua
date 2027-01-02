-- 640 604
local A=ars; local pi,cos,sin,abs=math.pi,math.cos,math.sin,math.abs; A.cx,A.cy=320,366
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(36,640,250); A.sole(92,120,24); A.nuvola(540,84,0.9); A.nuvola(440,130,0.6)
local sd,r0=6,206; A.isola(r0,r0,{fondo=110,seme=sd})
-- a point of the edge of the island, at the angle a
local function E(a,k) a=a*pi/180; local c,s=abs(cos(a)),abs(sin(a)); local r=r0*(k or 1)*(c^2.6+s^2.6)^(-1/2.6)*(1+0.05*sin(3*a+sd)+0.035*sin(7*a+sd*2.3)+0.02*sin(13*a+sd*5)); return {r*cos(a),r*sin(a),0} end
-- the Sarasvatī crosses the ground and falls over its edges
local function cascata(a0,a1,h,d) local t={} local e={} for i=0,8 do local p=E(a0+(a1-a0)*i/8); e[#e+1]=p; t[#t+1]={A.P(p[1],p[2],0)} end for i=8,0,-1 do local X,Y=A.P(e[i+1][1],e[i+1][2],0); t[#t+1]={X,Y+h*(0.92+0.08*sin(i*2.2))} end A.item(d,A.pezzo(t,'c2','c4',0.9))
  for i=1,7 do local X,Y=A.P(e[i+1][1],e[i+1][2],0); A.item(d+1,string.format('\\path[draw=c%d,line width=1.1,line cap=round,opacity=0.85] (%.1f,%.1f) -- (%.1f,%.1f);',4+i%2,X,Y+3+(i%3)*5,X,Y+h*(0.45+0.12*(i%4)))) end end
local P={} for i=0,8 do P[#P+1]=E(-34+20*i/8) end for _,q in ipairs(A.liscia({E(-14),{118,-6,0},{104,46,0},E(40)},8)) do P[#P+1]=q end for i=0,8 do P[#P+1]=E(40+24*i/8) end for _,q in ipairs(A.liscia({E(64),{58,74,0},{62,-26,0},E(-34)},8)) do P[#P+1]=q end
A.item(-9e5,A.pezzo(P,'c2','c4',1.1)); cascata(-34,-14,58,-8.9e5); cascata(40,64,60,-8.9e5)
A.onde(0,0,190,110,{keep=function(a,b) return a>72 and a<112 and b>-90 and b<110 end})
A.prato(190,190,40,{seme=2,no={{-50,-50,80},{90,20,60},{100,-60,40},{90,80,40},{80,120,60}}})
local x,y=G(206,268); A.albero(x,y,0,2.7,{storto=8}); x,y=G(104,318); A.capanna(x,y,0,1.5,{porta=40,luce=true})
-- the seer
local s=3.5; x,y=G(222,396); A.persona{x=x,y=y,s=s,dir=0,veste='e',t=0.3,capo='crocchia',barba='c',posa='seduto',tp=1.8,dx={14,8,35},sx={16,-7,38},d=150}
-- the gods who ask
for _,g in ipairs{{384,374,2.7,'c','corona',0.5,140},{452,312,2.0,'p','corona',1,20},{334,298,1.7,'e','tiara',0.5,0}} do local x,y=G(g[1],g[2]); A.persona{x=x,y=y,s=g[3],dir='+y',veste=g[4],t=g[6],capo=g[5],tp=1.6,dx={9,1,37},sx={9,-1,37},d=g[7],fascia=g[4]=='e' and 'c' or 'e'} end
A.flush(); A.fine()
