-- 640 585
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,392
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(14,640,120); A.nuvola(76,110,0.9); A.nuvola(566,96,1.1)
A.isola(204,204,{fondo=110,seme=10})
A.prato(190,190,40,{seme=1,no={{80,80,120},{-60,-60,90},{120,20,60}}})
for _,q in ipairs{{92,330,1.5},{556,336,1.7}} do local x,y=G(q[1],q[2]); A.albero(x,y,0,q[3],{storto=q[1]<300 and 5 or -4}) end
-- the hut fills the middle; she is on the lighted threshold
local hx,hy=G(320,322); A.capanna(hx,hy,0,5,{porta=45,luce=true})
local x,y=G(320,402); A.persona{x=x,y=y,s=1.35,dir=45,veste='e',t=-0.4,capo='lunghi',tp=1.8,dx={8,1,44},sx={6,-5,26},d=hx+hy+100}
-- the two Gautamas: on the head of the false one the eye still finds the line of a crown
x,y=G(200,444); local s=3.3; local f=A.persona{x=x,y=y,s=s,dir=-18,veste='p',t=2.1,capo='crocchia',barba='e',tp=2.8,dx={9,9,30},sx={11,-7,49},d=400}
local c=f(0,0,57.5); local cr=A.tornio(c[1],c[2],c[3],{{6.6*s,0},{7.2*s,2.4*s},{5*s,7*s},{2.8*s,11*s},{1.1*s,13*s},{1.9*s,15*s},{0,17*s}},'c',{solo=true,orli={1,2}}); for q in cr:gmatch('\\path%[draw=linea[^;]*;') do A.item(401,(q:gsub('linea,line width=0.8','ciano,line width=1.5'))) end
x,y=G(440,444); local at=A.persona{x=x,y=y,s=s,dir=108,veste='p',t=0.9,capo='crocchia',barba='e',tp=1.3,d=400}
A.nastro({at(0,-6.2,38),at(6,-10,31),at(12,-7,30)},function(u) return s*(2.5-0.9*u) end,'p',{t=1.3,d=401})
for k=0,6 do local r=({0,1,2,0.5,1.5,0,1})[k+1]; local q=({0,0,0,1,1,2,2})[k+1]; A.nastro({at(9+r*2.6,-17+(k*5)%4,32+q*3-r*0.8),at(9+r*2.6,17-(k*3)%4,31+q*3-r*0.8)},3.3,k%2==0 and 'e' or 'p',{t=k%2==0 and -0.8 or 1.8,curva=false,d=402+k*0.1+r}) end
for k=-5,5 do A.foglia(at(12,k*0.9,38),at(13,k*2.3,55-math.abs(k)*1.5),3.6,'c'..(3+k%3),{line='ciano',d=408+k*0.01}) end
A.nastro({at(0,6.6,38),at(5,11,30),at(15,7,30)},function(u) return s*(2.5-0.9*u) end,'p',{t=1.3,d=410})
-- the water of the river still runs off him
for k=0,10 do local a=438+((k*31)%84)-42; local b=300+((k*47)%124); A.item(411,string.format('\\path[fill=c5,draw=ciano,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',a,b,a+1.5,b+4,a+3.6,b+6,a,b+10,a-3.6,b+6,a-1.5,b+4)) end
A.flush(); A.fine()
