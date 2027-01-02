-- 640 575
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,388
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(64,640,330)
A.isola(204,204,{fondo=110,seme=21})
A.prato(190,190,34,{seme=7,no={{-60,-60,100},{60,60,90},{120,-30,70}}})
-- the mountain at the end of the world, and the cave shut by a stone
local function M(X,Y,r,h,q,d) local a,b=G(X,Y); A.monte(a,b,0,r,h,{seme=q,n=9,d=d}) end
M(470,272,66,150,2,-500); M(196,282,58,120,6,-500); M(330,296,112,250,8,-400)
local X,Y=330,356; local t={} for i=0,16 do local u=pi*i/16; t[#t+1]={X+66*cos(u)*(1+0.05*sin(i*2)),Y-26-84*sin(u)*(1+0.05*sin(i*3))} end t[#t+1]={X-70,Y+2}; t[#t+1]={X+70,Y+2}
A.item(-300,A.pezzo(t,'accento','chiaro',1.2))
for i=0,14 do local u=pi*(0.02+0.96*i/14); local r0,r1=84,(i%2==0) and 128 or 108; A.item(-299,string.format('\\path[draw=accento,line width=1.6,line cap=round,opacity=0.85] (%.1f,%.1f) -- (%.1f,%.1f);',X+r0*cos(u),Y-26-(r0+16)*sin(u),X+r1*cos(u),Y-26-(r1+16)*sin(u))) end
local a,b=G(X,Y-38); A.uovo(a,b,0,47,47,46,'p',{t=0.1,d=-290})
for _,q in ipairs{{-16,-30,-4,-14,-10,4},{20,-50,12,-36,22,-24}} do A.item(-289,string.format('\\path[draw=p1,line width=1.3,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f);',X+q[1],Y-38+q[2]+16,X+q[3],Y-38+q[4]+16,X+q[5],Y-38+q[6]+16)) end
-- the rich and miserly Paṇis, with their sharp weapons
local function pani(X,Y,s,dir,v,t,c,dx,sx,arma) local x,y=G(X,Y); local at=A.persona{x=x,y=y,s=s,dir=dir,veste=v,t=t,capo='turbante',chioma=c,barba='p',tp=1.6,fascia=c=='e' and 'e' or 'c',dx=dx,sx=sx,d=Y+100}; if arma then A.spada(at(9,5,34),at(arma[1],arma[2],arma[3]),s,Y+101) end return at end
pani(452,474,2.9,140,'p',1,'e',{14,6,36},{13,-6,41})
pani(540,408,2.3,140,'c',0.1,'e',{8,5,33},nil,{15,6,64})
pani(150,352,1.8,-10,'p',0.9,'c',{8,5,33},nil,{13,7,64})
pani(506,346,1.8,120,'p',0.7,'c',{8,5,33},nil,{12,7,64})
for _,q in ipairs{{356,462,1.5,'e','c5'},{392,486,1.25,'c','e5'},{340,500,1.1,'e','c5'}} do local x,y=G(q[1],q[2]); A.vaso(x,y,0,q[3],{m=q[4],pieno=q[5]}) end
-- Saramā
local x,y=G(206,470); A.sciacallo{x=x,y=y,s=3.5,dir=-42,m='e',t=0.9,d=500}
A.flush(); A.fine()
