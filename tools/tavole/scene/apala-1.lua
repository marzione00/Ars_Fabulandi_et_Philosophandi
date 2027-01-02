-- 640 600
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=300,392
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
-- her skin is rough like a lizard's: scales run over the dress
local function squame(at,x,y,s,d,col) local R={{0,11.8},{14,9.6},{26,7.6},{31,8},{37,9.3},{41,9}}; local t={} for k=0,8 do local u=3+k*4.4; local r=9 for i=1,#R-1 do if u>=R[i][1] and u<=R[i+1][1] then r=R[i][2]+(R[i+1][2]-R[i][2])*(u-R[i][1])/(R[i+1][1]-R[i][1]) end end
    for j=0,6 do local w=(-28+(j+(k%2)*0.5)*22)*math.pi/180; if w<2.2 then local X,Y=A.P(x+r*s*math.cos(w),y+r*s*math.sin(w),s*u); local q=1.7*s*math.max(0.4,math.cos(w-math.pi/4)); t[#t+1]=string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f)',X-q,Y,X-q*0.7,Y+1.7*s,X+q*0.7,Y+1.7*s,X+q,Y) end end end
  A.item(d,'\\path[draw='..(col or 'c5')..',line width=0.9,line cap=round,opacity=0.7] '..table.concat(t,' ')..';') end
A.stelle(30,640,260); A.sole(104,150,27)
-- far off, the consecrated enclosure with its sixteen priests, where the soma is pressed by the rules
do local x0,y0=G(486,176); A.isola(84,84,{x=x0,y=y0,fondo=56,seme=5,d=-3e6}); local X0,Y0=486,176
  for i=0,15 do local u=(i+0.5)*pi/8; local X,Y=X0+78*cos(u),Y0+36*sin(u); A.item(-2.9e6+Y,string.format('\\path[fill=%s,draw=linea,line width=0.6] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;\\path[fill=p5,draw=linea,line width=0.6] (%.1f,%.1f) circle (4);',({'c3','e4','p5','c4'})[i%4+1],X-7.5,Y+3,X-6,Y-14,X+6,Y-14,X+7.5,Y+3,X+4,Y+7,X-4,Y+7,X,Y-13)) end
  A.item(-2.9e6+Y0,string.format('\\path[fill=e2,draw=linea,line width=0.8] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;\\path[fill=e5,draw=accento,line width=0.9] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;\\path[fill=p5,draw=linea,line width=0.8] (%.1f,%.1f) ellipse (9 and 5) (%.1f,%.1f) ellipse (9 and 5);',X0-18,Y0-6,X0,Y0-16,X0+18,Y0-6,X0,Y0+4,X0,Y0-4,X0-14,Y0-8,X0-7,Y0-22,X0+1,Y0-36,X0+6,Y0-20,X0+13,Y0-8,X0-34,Y0+4,X0+34,Y0+6)) end
local sd,r0=10,194; A.isola(r0,r0,{fondo=110,seme=sd})
-- the river in front, the path that goes back home
local function q(X,Y) return {X,Y} end
local function E(a) a=a*pi/180; local c,s=math.abs(cos(a)),math.abs(sin(a)); local r=r0*(c^2.6+s^2.6)^(-1/2.6)*(1+0.05*sin(3*a+sd)+0.035*sin(7*a+sd*2.3)+0.02*sin(13*a+sd*5)); local X,Y=A.P(r*cos(a),r*sin(a),0); return {X,Y} end
local P={} for i=0,8 do P[#P+1]=E(58+16*i/8) end for _,p in ipairs(A.liscia({E(74),q(190,458),q(138,436),E(118)},8)) do P[#P+1]=p end for i=0,8 do P[#P+1]=E(118+20*i/8) end for _,p in ipairs(A.liscia({E(138),q(190,392),q(262,426),q(308,466),E(58)},8)) do P[#P+1]=p end A.item(-9e5,A.pezzo(P,'c2','c4',1.1))
for _,z in ipairs{{58,74,40},{118,138,40}} do local e,t={}, {} for i=0,8 do local p=E(z[1]+(z[2]-z[1])*i/8); e[#e+1]=p; t[#t+1]=p end for i=9,1,-1 do t[#t+1]={e[i][1],e[i][2]+z[3]+4*sin(i*2.2)} end A.item(-8.9e5,A.pezzo(t,'c2','c4',0.9)); for i=2,8 do A.item(-8.8e5,string.format('\\path[draw=c%d,line width=1.1,line cap=round,opacity=0.85] (%.1f,%.1f) -- (%.1f,%.1f);',4+i%2,e[i][1],e[i][2]+4+(i%3)*5,e[i][1],e[i][2]+18+4*(i%4))) end end
for _,p in ipairs{{120,412},{160,414},{196,428},{232,436},{222,452},{262,462},{292,478},{268,492}} do local X,Y=p[1],p[2]; A.item(-8e5,string.format('\\path[draw=c5,line width=1,line cap=round,opacity=0.85] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-9,Y,X-3,Y-4,X+3,Y+4,X+9,Y)) end
A.item(-8.9e5,A.pezzo(A.liscia({q(262,436),q(330,420),q(410,396),q(470,360),q(486,326),q(502,328),q(500,372),q(448,418),q(366,448),q(318,462),q(262,436)},6),'p4','linea',0.9))
A.prato(180,180,40,{seme=8,no={{40,60,110},{100,-60,60},{20,150,110}}})
local x,y=G(492,314); A.capanna(x,y,0,1.5,{porta=60,luce=true}); x,y=G(160,318); A.albero(x,y,0,2.1,{storto=5}); x,y=G(232,290); A.cedro(x,y,0,1.3)
-- Apālā chews the stalk on the way home
local s=3.9; x,y=G(354,444); local at=A.persona{x=x,y=y,s=s,dir=-20,veste='c',t=-0.1,capo='lunghi',tp=1.8,d=300}; squame(at,x,y,s,301)
A.nastro({at(0,-6.2,38),at(8,-10,34),at(12,-5,42)},function(u) return s*(2.5-0.9*u) end,'p',{t=1.8,d=299})
local m=at(6.5,0,51.5); A.nastro({m,at(13,0,49),at(20,0,52),at(27,0,58)},function(u) return 4.2-1.8*u end,'c',{t=1.8,d=305})
for k,f in ipairs{{{14,0,49.3},{15,2,58}},{{18,0,51},{20,-2,60}},{{21,0,53},{26,2,49}},{{24,0,55},{29,1,64}},{{26,0,57},{33,0,57}},{{16,0,50},{19,0,43}}} do A.foglia(at(f[1][1],f[1][2],f[1][3]),at(f[2][1],f[2][2],f[2][3]),6,'c'..(4+k%2),{line='ciano',w=1,nervo='c2',d=306}) end
A.nastro({at(0,6.4,38),at(8,9,36),at(13,2,47)},function(u) return s*(2.5-0.9*u) end,'p',{t=1.8,d=307})
-- the jar she meant to fill
x,y=G(452,470); A.vaso(x,y,0,2.3,{m='e',pieno='p1',t=0.6})
A.flush(); A.fine()
