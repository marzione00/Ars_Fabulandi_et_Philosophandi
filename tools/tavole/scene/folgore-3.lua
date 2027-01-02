-- 640 590
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=330,380
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.nuvola(210,150,1.2,{tinta='c1',line='c3'}); A.nuvola(420,130,1.3,{tinta='c1',line='c3'}); A.nuvola(310,190,1.0,{tinta='c1',line='c3'}); A.lampo(196,166,1.3); A.lampo(430,148,1.5)
A.isola(192,192,{fondo=110,seme=9,tinta='e2'})
for _,q in ipairs{{196,300,40,66,3},{262,276,46,92,5},{350,272,34,54,2}} do local a,b=G(q[1],q[2]); A.monte(a,b,0,q[3],q[4],{seme=q[5],n=8,d=-300+q[2]}) end
-- Vṛtra, stretched over the earth and round the sky
local P=A.liscia({{540,398},{490,430},{410,458},{310,474},{200,462},{104,420},{56,346},{46,250},{70,150},{136,76},{240,40},{360,34},{470,54},{556,112},{594,196},{588,262},{540,290}},6); local N=#P
local function W(u) return math.min(26,3+72*u) end
local K=1; for j=1,K do local a,b=math.floor((j-1)*(N-1)/K)+1,math.floor(j*(N-1)/K)+1; local t={} for i=a,b do t[#t+1]=P[i] end A.nastro(t,function(u) return W((a-1+u*(b-a))/(N-1)) end,'c',{curva=false,t=0,d=300+j,n=1}) end
for i=12,N-3,3 do local a,b=P[i],P[i+1]; local dx,dy=b[1]-a[1],b[2]-a[2]; local n=math.sqrt(dx*dx+dy*dy); local r=W((i-1)/(N-1))*1.1; A.item(330,string.format('\\path[draw=c5,line width=1,line cap=round,opacity=0.55] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',a[1]-dy/n*r*0.75,a[2]+dx/n*r*0.75,a[1]+dx/n*9,a[2]+dy/n*9,a[1]+dy/n*r*0.75,a[2]-dx/n*r*0.75)) end
A.item(400,'\\begin{scope}[shift={(500,286)},xscale=-0.95,yscale=0.95]\\path[fill=c2,draw=ciano,line width=1.1,line join=round] (-62,-34) .. controls (-34,-78) and (34,-76) .. (60,-20) .. controls (46,-16) and (30,-10) .. (18,2) .. controls (34,20) and (34,46) .. (10,72) .. controls (-26,66) and (-62,30) .. (-62,-34) -- cycle;\\path[fill=e1] (56,-20) .. controls (38,-18) and (-8,-30) .. (-24,2) .. controls (-26,34) and (-8,56) .. (10,68) .. controls (28,44) and (30,22) .. (14,2) .. controls (28,-10) and (44,-16) .. (56,-20) -- cycle;\\path[fill=e3] (-16,4) .. controls (-16,30) and (-4,46) .. (8,58) .. controls (18,42) and (20,24) .. (8,6) .. controls (0,-2) and (-10,-2) .. (-16,4) -- cycle;\\path[fill=c4] (-50,-38) .. controls (-26,-66) and (20,-64) .. (44,-30) .. controls (12,-46) and (-24,-44) .. (-50,-38) -- cycle;\\path[fill=chiaro,draw=linea,line width=0.5] (40,-20) -- (37,-2) -- (30,-17) -- cycle (20,-19) -- (15,-4) -- (10,-16) -- cycle (20,62) -- (25,46) -- (28,54) -- cycle (-4,58) -- (2,42) -- (6,62) -- cycle;\\path[fill=accento,draw=chiaro,line width=0.8] (2,-44) circle (6.5); \\path[fill=p1] (4,-44) ellipse (1.8 and 5);\\end{scope}')
-- Indra hurls the thunderbolt
local x,y=G(268,412); local at=A.persona{x=x,y=y,s=2.9,dir=-45,veste='c',t=0.6,capo='corona',tp=1.8,fascia='e',dx={14,4,57},sx={10,-6,34},d=200}
local function V(x,y,r,k,d) local R={-17,-7,7,17}; local L1,L2=26,74; local s={} local function q(a,b) local u=r*pi/180; return {x+k*(a*cos(u)-b*sin(u)),y+k*(a*sin(u)+b*cos(u))} end local T={'chiaro','e5','e4'}
  for i=1,3 do s[#s+1]=A.pezzo({q(-L2,0),q(-L1,R[i]),q(-L1,R[i+1])},T[i],'e2',0.7); s[#s+1]=A.pezzo({q(-L1,R[i]),q(L1,R[i]),q(L1,R[i+1]),q(-L1,R[i+1])},({'e5','accento','e3'})[i],'e2',0.7); s[#s+1]=A.pezzo({q(L2,0),q(L1,R[i]),q(L1,R[i+1])},T[i],'e2',0.7) end A.item(d,table.concat(s)) end
for k=-2,2 do A.item(419,string.format('\\path[draw=%s,line width=1.5,line cap=round,opacity=0.85] (%.1f,%.1f) -- (%.1f,%.1f);',k%2==0 and 'accento' or 'chiaro',342-k*2,276+k*5,380-math.abs(k)*8,274+k*6)) end
V(424,278,4,0.62,420)
A.flush(); A.pioggia(96,540,100,320,52); A.fine()
