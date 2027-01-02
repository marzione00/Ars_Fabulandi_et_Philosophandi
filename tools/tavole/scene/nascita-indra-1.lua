-- 640 580
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,372
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(40,640,330)
-- a thousand months: the moon through its phases, in an arch
for k=0,10 do local u=(k-5)/5; local X,Y=320+276*u,58+92*u*u; local r=17+7*(1-math.abs(u)); local c=math.abs(u)*2-1; local lato=u<=0 and 1 or -1; local t={}
  for i=0,16 do local w=-pi/2+pi*i/16; t[#t+1]={X+lato*r*cos(w),Y+r*sin(w)} end for i=16,0,-1 do local w=-pi/2+pi*i/16; t[#t+1]={X+lato*c*r*cos(w),Y+r*sin(w)} end
  A.raw(string.format('\\path[fill=c1,draw=c3,line width=0.8] (%.1f,%.1f) circle (%.1f);',X,Y,r)); A.raw(A.pezzo(t,'c5')) end
A.isola(200,200,{fondo=110,seme=2})
-- the ancient road, by which all the gods came
local a={{138,292},{170,318},{196,354},{184,398},{166,436},{178,474}}; local w={9,13,18,24,30,35}; local L,R={}, {}
for i,p in ipairs(a) do L[i]={p[1]-w[i],p[2]}; R[i]={p[1]+w[i],p[2]} end L=A.liscia(L,6); R=A.liscia(R,6); local P={} for _,q in ipairs(L) do P[#P+1]=q end for i=#R,1,-1 do P[#P+1]=R[i] end
A.item(-8.5e5,A.pezzo(P,'p4','linea',0.9))
A.prato(190,190,40,{seme=2,no={{-40,40,40},{40,-20,110},{-60,130,50},{10,160,60}}})
local x,y=G(134,290); A.porta(x,y,0,1.3,'+x',{m='p'})
for _,g in ipairs{{150,306,1.0,'e','corona',0.5},{200,360,1.25,'c','tiara',0.4},{168,436,1.55,'p','corona',1}} do local x,y=G(g[1],g[2]); A.persona{x=x,y=y,s=g[3],dir=70,veste=g[4],t=g[6],capo=g[5],dx={6,7,26},sx={6,-7,26}} end
-- the mother, and the child who speaks from within
local s=5.3; local x,y=G(418,432); local d=x+y+200
local at=A.persona{x=x,y=y,s=s,dir='+y',veste='c',t=0,capo='tiara',posa='seduto',tp=1.9,d=d}
local bx,by,bz=table.unpack(at(10,2,8)); local X,Y=A.P(bx,by,bz)
for k,r in ipairs{82,69,57} do A.item(d+0.5,string.format('\\path[draw=accento,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',0.18+0.14*k,X,Y,r)) end
A.item(d+1,string.format('\\path[fill=e1,draw=accento,line width=1.6] (%.1f,%.1f) circle (46);\\path[fill=e2] (%.1f,%.1f) circle (38);\\path[fill=e3,opacity=0.6] (%.1f,%.1f) circle (29);',X,Y,X,Y,X,Y))
local ix,iy=G(X+2,Y+20); A.persona{x=ix,y=iy,s=1.3,dir='-y',veste='c',t=1.4,capo='corona',posa='seduto',dx={13,3,46},sx={9,-5,30},d=d+2}
A.nastro({at(-3,0,35),at(-8,1,27),at(-10,2,14),at(-13,3,2)},function(u) return s*(4.2-2.6*u) end,'e',{t=-1.6,d=d+0.2})
-- her hands: one holds him, the other shows the road
A.nastro({at(0,6.2,17),at(5,12.5,9),at(12,8,3)},function(u) return s*(2.6-0.9*u) end,'p',{t=1.9,d=d+3})
A.nastro({at(0,-6.2,17),at(8,-9,16),at(20,-10,23)},function(u) return s*(2.5-1.0*u) end,'p',{t=1.9,d=d-1})
A.flush(); A.fine()
