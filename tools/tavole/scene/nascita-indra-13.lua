-- 640 570
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,384
A.sole(112,98,44); for k=1,3 do A.raw(f('\\path[draw=accento,line width=0.8,opacity=%.2f] (112,98) circle (%d);',0.5-0.12*k,84+22*k)) end
A.isola(214,214,{fondo=80,seme=31,tinta='p4'}); A.monte(-40,-190,0,46,58,{seme=4,d=-900}); A.monte(20,-205,0,34,40,{seme=9,d=-901})
-- the split ground
do local t={} for i=1,70 do local x,y=-200+((i*73.7)%400),-200+((i*131.3)%400); if A.dentro(x,y) and math.abs(x-60+0.1*y)>38 then local p={{x,y,0.3}}; local a=i*1.9; for k=1,3 do local l=p[#p]; a=a+((k%2==0) and 0.9 or -0.8); p[#p+1]={l[1]+13*cos(a),l[2]+13*sin(a),0.3} end t[#t+1]=A.tikzpath(p); local m=p[2]; t[#t+1]=A.tikzpath{m,{m[1]+10*cos(a+1.9),m[2]+10*sin(a+1.9),0.3}} end end A.item(-8e5,'\\path[draw=p1,line width=1.5,line cap=round,line join=round] '..table.concat(t,' ')..';') end
-- the road
do local L,R={}, {} for i=0,20 do local u=i/20; local y=-196+392*u; local x=60-0.1*y+10*sin(u*5); L[#L+1]={x-28,y,0.4}; R[#R+1]={x+28,y,0.4} end local p={} for _,q in ipairs(L) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end A.item(-7.9e5,'\\path[fill=p5,draw=linea,line width=0.8] '..A.tikzpath(p,true)..';') end
-- the fortress that keeps the waters, the eggs, the barley eaten to the stubble
A.mura(-138,26,0,0.86,{porta='x'}); for _,e in ipairs{{-62,92,8},{-46,106,9},{-68,114,9},{-50,126,8}} do A.uovo(e[1],e[2],e[3],e[3],e[3],e[3]*1.3,'e',{t=1.5}) end
for i=0,13 do A.cespo(-36+(i%5)*20+(i%2)*6,140+math.floor(i/5)*16,0,1.1,'e4') end
-- the body of Śuṣṇa
local P={{392,452},{440,486},{524,484},{588,440},{574,384},{498,362},{436,384},{446,424},{520,430},{580,396},{604,300},{584,186},{508,100},{414,92},{350,150},{336,214}}; local L=A.liscia(P,12); local N=#L
for k=0,15 do local t={} for i=math.floor(k*(N-1)/16)+1,math.min(N,math.floor((k+1)*(N-1)/16)+3) do t[#t+1]=L[i] end local d=(k>=9) and 400+k or 20+t[math.floor(#t/2)][2]; A.nastro(t,function(u) local v=(k+u)/16; return 3+27*v^0.7 end,'e',{curva=false,netto=k<15 and k>0,t=0.1,d=d}) end
for i=10,N-4,3 do local a,b=L[i],L[i+1]; local v=(i-1)/(N-1); local r=(3+27*v^0.7)*1.2247; local dx,dy=b[1]-a[1],b[2]-a[2]; local n=math.sqrt(dx*dx+dy*dy); dx,dy=dx/n,dy/n; local X,Y=a[1],a[2]; A.item((v<0.55) and 21+Y+22 or 420,f('\\path[draw=e5,line width=1,opacity=0.55] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',X-dy*r*0.9,Y+dx*r*0.9,X+dx*r*0.5,Y+dy*r*0.5,X+dy*r*0.9,Y-dx*r*0.9)) end
-- the horned head, bent over the road
local H={}; local function add(s) H[#H+1]=s end
add('\\path[fill=p5,draw=linea,line width=1.1,line join=round] (-34,-40) .. controls (-58,-70) and (-96,-76) .. (-122,-52) .. controls (-98,-58) and (-72,-46) .. (-56,-24) -- cycle;')
add('\\path[fill=c2,draw=ciano,line width=0.8] (-10,4) .. controls (20,0) and (50,4) .. (74,2) -- (62,40) .. controls (36,36) and (10,30) .. (-16,22) -- cycle;')
add('\\path[fill=ciano,opacity=0.35] (32,18) circle (22);\\path[fill=ciano] (30,17) circle (11);\\path[fill=chiaro] (30,17) circle (5.5);')
add('\\path[fill=e3,draw=accento,line width=1.1,line join=round] (-60,20) .. controls (-34,18) and (-20,14) .. (-10,14) .. controls (14,24) and (40,34) .. (66,34) .. controls (74,36) and (74,46) .. (62,48) .. controls (30,54) and (-20,50) .. (-62,38) -- cycle;')
add('\\path[fill=e4,draw=accento,line width=1.2,line join=round] (-66,-30) .. controls (-44,-50) and (-14,-52) .. (10,-40) .. controls (30,-34) and (52,-28) .. (76,-20) .. controls (92,-14) and (92,0) .. (78,6) .. controls (50,8) and (20,4) .. (-8,16) .. controls (-30,28) and (-50,26) .. (-66,24) -- cycle;')
add('\\path[fill=e5] (-52,-32) .. controls (-34,-46) and (-12,-46) .. (8,-35) .. controls (30,-28) and (52,-24) .. (74,-15) .. controls (50,-14) and (20,-22) .. (-4,-24) .. controls (-24,-26) and (-40,-28) .. (-52,-32) -- cycle;')
add('\\path[fill=chiaro,draw=linea,line width=0.5] (74,5) -- (70,20) -- (64,6) -- cycle (56,7) -- (52,17) -- (47,6) -- cycle (62,35) -- (58,23) -- (53,34) -- cycle (44,33) -- (41,24) -- (36,31) -- cycle;')
add('\\path[fill=ciano,draw=chiaro,line width=1] (6,-24) ellipse (8 and 6);\\path[fill=p1] (8,-24) ellipse (1.9 and 5);\\path[fill=p1] (76,-8) ellipse (3 and 2);')
add('\\path[fill=p5,draw=linea,line width=1.1,line join=round] (-8,-42) .. controls (-22,-84) and (-64,-108) .. (-104,-96) .. controls (-74,-92) and (-48,-72) .. (-36,-38) -- cycle;\\path[draw=linea,line width=0.8] (-14,-58) -- (-36,-50) (-26,-74) -- (-46,-62) (-44,-88) -- (-60,-76);')
A.item(700,'\\begin{scope}[shift={(324,286)},rotate=-112]'..table.concat(H)..'\\end{scope}')
-- the drop of honey
do local X,Y=A.P(70,70,9); for k=1,4 do A.item(650,f('\\path[draw=accento,line width=%.1f,opacity=%.2f] (%.1f,%.1f) ellipse (%.1f and %.1f);',1.5-0.2*k,1-0.2*k,X,Y+8,10+13*k,(10+13*k)*0.577)) end
  A.item(651,f('\\path[fill=e5,draw=chiaro,line width=1.2] (%.1f,%.1f) circle (12);\\path[fill=chiaro] (%.1f,%.1f) circle (3.6);\\path[fill=e4,opacity=0.7] (%.1f,%.1f) ellipse (7 and 2.4);',X,Y,X-4,Y-5,X+1,Y+7)) end
A.flush(); A.fine()
