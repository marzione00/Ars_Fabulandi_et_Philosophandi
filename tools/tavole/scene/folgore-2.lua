-- 640 575
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,366
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(40,640,220); A.luna(84,92,26,{fase=0.35})
A.sala(168,{colonne=4,alto=120})
-- the furnace
local x,y=G(330,268); A.box(x-36,y-36,0,72,72,62,'p',{dz=-40}); A.box(x-24,y-24,62,48,48,20,'p',{dz=-20}); A.tornio(x,y,82,{{17,0},{11,12},{10,58},{13,62}},'p',{t=0.4,orli={4},d=60})
local function B(a,r,q) return {x+a*r,y+36,q} end local t={} for i=0,12 do local u=pi*i/12; t[#t+1]={x+19*cos(u),y+36,18+22*sin(u)} end t[#t+1]={x-19,y+36,2}; t[#t+1]={x+19,y+36,2}; local F={} for i,q in ipairs(t) do local X,Y=A.P(q[1],q[2],q[3]); F[i]={X,Y} end
A.item(61,A.pezzo(F,'e1','accento',1.3)); local X,Y=A.P(x,y+36,4)
local function fi(k,c) return string.format('\\path[fill=%s] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',c,X,Y,X-17*k,Y-4*k,X-10*k,Y-20*k,X+2*k,Y-38*k,X+4*k,Y-22*k,X+17*k,Y-2*k) end A.item(62,fi(1,'e4')..fi(0.7,'accento')..fi(0.36,'chiaro'))
for k=0,2 do A.item(63,string.format('\\path[draw=grigio,line width=1.4,line cap=round,opacity=%.2f] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',0.7-0.18*k,322+k*9,112-k*18,312+k*9,100-k*18,342+k*9,92-k*18,332+k*9,78-k*18)) end
-- the smith
local s=3.5; x,y=G(238,416); local at=A.persona{x=x,y=y,s=s,dir=-35,veste='e',t=0.2,capo='turbante',chioma='p',barba='p',fascia='c',tp=1.8,dx={9,7,58},sx={13,-3,33},d=180}
A.nastro({at(6,7,51),at(17,7,71)},4,'p',{t=1.2,curva=false,d=400}); local c=at(18,7,73); A.box(c[1]-9,c[2]-17,c[3]-10,18,34,20,'c',{dz=300})
-- the anvil and the thunderbolt with six faces
local ax,ay=G(360,432); A.box(ax-14,ay-14,0,28,28,34,'p',{}); A.box(ax-22,ay-30,34,44,60,20,'p',{dz=6})
local X,Y=A.P(ax,ay,70)
for k=0,15 do local a=k*pi/8+0.1; local r=(k%2==0) and 104 or 82; A.item(300,string.format('\\path[draw=accento,line width=1.3,line cap=round,opacity=0.75] (%.1f,%.1f) -- (%.1f,%.1f);',X+62*cos(a),Y+62*sin(a),X+r*cos(a),Y+r*sin(a))) end
local function V(x,y,r,k,d) local R={-17,-7,7,17}; local L1,L2=26,74; local s={} local function q(a,b) local u=r*pi/180; return {x+k*(a*cos(u)-b*sin(u)),y+k*(a*sin(u)+b*cos(u))} end local T={'chiaro','e5','e4'}
  for i=1,3 do s[#s+1]=A.pezzo({q(-L2,0),q(-L1,R[i]),q(-L1,R[i+1])},T[i],'e2',0.7); s[#s+1]=A.pezzo({q(-L1,R[i]),q(L1,R[i]),q(L1,R[i+1]),q(-L1,R[i+1])},({'e5','accento','e3'})[i],'e2',0.7); s[#s+1]=A.pezzo({q(L2,0),q(L1,R[i]),q(L1,R[i+1])},T[i],'e2',0.7) end A.item(d,table.concat(s)) end
V(X,Y,-14,1,320)
-- the king of the gods waits
x,y=G(486,392); A.persona{x=x,y=y,s=3,dir=125,veste='c',t=0.4,capo='corona',tp=1.7,fascia='e',dx={14,5,37},sx={15,-4,38},d=170}
-- the bones
local function osso(X,Y,a,L,d) local u=a*pi/180; local c,q=cos(u),sin(u); local function tt(w,col) local r=string.format('\\path[draw=%s,line width=%.1f,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);',col,w,X-L*c,Y-L*q,X+L*c,Y+L*q); local z={} for _,e in ipairs{-1,1} do for _,n in ipairs{-1,1} do z[#z+1]=string.format('(%.1f,%.1f) circle (%.1f)',X+e*(L+1.5)*c-n*3.2*q,Y+e*(L+1.5)*q+n*3.2*c,w*0.72) end end return r..'\\path[fill='..col..'] '..table.concat(z,' ')..';' end A.item(d,tt(7.4,'e2')..tt(5.4,'grigio')) end
osso(300,500,18,25,600); osso(322,497,-22,24,601); osso(302,488,-6,26,602); osso(330,484,30,20,603); osso(312,478,-28,20,604)
A.flush(); A.fine()
