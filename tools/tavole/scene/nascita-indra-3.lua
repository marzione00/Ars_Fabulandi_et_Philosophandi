-- 640 590
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,372
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
local function g(X,Y,z) local a,b=G(X,Y,z); return {a,b,z or 0} end
A.stelle(36,640,230); A.nuvola(110,86,1.1); A.nuvola(226,50,0.7)
-- the waters in front, the bank behind, the serpent lying across the springs
A.isola(206,206,{fondo=100,seme=8,tinta='c2',d=-2e6})
A.isola(146,146,{x=-50,y=-50,z=9,fondo=10,seme=3,d=-1.9e6})
A.item(-9e5,A.pezzo(A.liscia({{500,262},{466,282},{452,300},{478,326},{520,350},{560,366},{584,340},{556,316},{524,300},{514,284},{524,264}},6),'c2','c4',1))
A.prato(136,136,26,{x=-50,y=-50,z=9,seme=4,no={{-20,20,70}}})
local function M(X,Y,r,h,q,d) local a,b=G(X,Y,9); A.monte(a,b,9,r,h,{seme=q,n=8,neve=h>100,d=d}) end
M(446,256,52,138,5,-400); M(566,280,46,120,2,-300)
A.serpente({g(604,318,10),g(572,326,12),g(520,316,12),g(462,314,12),g(416,300,14),g(404,272,22),g(438,252,30),g(492,256,34),g(534,240,40),g(540,200,60),g(512,172,70),g(470,176,70)},{w=12,m='e',t=0.4,cappuccio=1.9,d=-200,pezzi=6,n=6,passo=4})
-- the god on his way, the mother who cries from afar
local x,y=G(286,374,9); A.persona{x=x,y=y,z=9,s=3.2,dir=-45,veste='c',t=0.5,capo='corona',tp=1.8,fascia='e',dx={12,5,34},sx={13,-3,46},d=100}
local x,y=G(146,312,9); A.persona{x=x,y=y,z=9,s=1.5,dir=-20,veste='e',t=0.5,capo='velo',chioma='e',dx={8,4,51},sx={9,-4,52},d=90}
-- the waters, who speak all together like women who bear witness: half out of the river, seen from behind
for i,q in ipairs{{96,412,1.9},{186,462,2.25},{312,492,2.4},{430,468,2.25},{530,420,1.9}} do local s,X,Y=q[3],q[1],q[2]; local a,b=G(X,Y); local u=(300-X)/200; local h=A.norm{-0.707+0.55*u,-0.707-0.55*u,0}; local l={-h[2],h[1]}
  local function at(f,r,k) return {a+s*(f*h[1]+r*l[1]),b+s*(f*h[2]+r*l[2]),s*k} end local o={solo=true}; local k=i%2
  local S={A.nastro({at(0,-6.5,20),at(5,-11,26),at(8,-9,37+3*k)},function(v) return s*(2.5-0.9*v) end,'p',{solo=true,t=1.7,n=4})}
  S[2]=A.nastro({at(0,6.5,20),at(5,11,26),at(8,9,40-3*k)},function(v) return s*(2.5-0.9*v) end,'p',{solo=true,t=1.7,n=4})
  S[3]=A.tornio(a,b,0,{{8.6*s,0},{7.7*s,6*s},{8*s,11*s},{9.3*s,17*s},{9*s,21.5*s},{5.8*s,24.6*s},{2.6*s,26.4*s},{2.4*s,28.4*s}},'c',{solo=true,t=1,orli={}})
  local c=at(-1,0,34.8); S[4]=A.palla(c[1],c[2],c[3],6.1*s,'e',{solo=true,t=-1.2})
  S[5]=A.nastro({at(-4,0,35),at(-8.5,0.5,26),at(-9.5,1,14),at(-9.5,2.5,3)},function(v) return s*(4.4-2.4*v) end,'e',{solo=true,t=-1,n=4})
  A.item(200+Y,table.concat(S))
  A.item(200.1+Y,string.format('\\path[fill=c2] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',X-15*s,Y+1*s,X-8*s,Y+8*s,X+8*s,Y+8*s,X+15*s,Y+1*s,X+12*s,Y+12*s,X-12*s,Y+12*s))
  for j=1,3 do A.item(200.2+Y,string.format('\\path[draw=c5,line width=1,line cap=round,opacity=%.2f] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',1-j*0.22,X-(9+3.4*j)*s,Y+1.5*s,X-7*s,Y+(5+2.6*j)*s,X+7*s,Y+(5+2.6*j)*s,X+(9+3.4*j)*s,Y+1.5*s)) end end
A.flush(); A.fine()
