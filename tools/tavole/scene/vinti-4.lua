-- 640 540
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,334
A.stelle(50,640,250)
A.isola(214,214,{fondo=78,seme=5,tinta='c2'}); A.onde(20,40,190,54,{keep=function(a,b) return A.orlo(a*1.08,b*1.08) and a+b>120 or (A.orlo(a*1.08,b*1.08) and b-a>190) end})
A.isola(182,182,{fondo=10,seme=13,x=-22,y=-22,z=3,tinta='c5'}); A.isola(182,182,{fondo=18,seme=13,x=-27,y=-27,z=4}); A.prato(160,160,22,{z=4,x=-27,y=-27,seme=6,no={{-70,60,80},{60,-60,100}}})
-- the mountain and its cave
A.monte(24,-142,4,92,176,{seme=7,n=12,d=-560}); A.monte(66,-104,4,112,214,{seme=3,n=13,d=-500}); A.monte(128,-120,4,52,96,{seme=5,n=9,d=-450})
do local X,Y=458,352; local arco=function(w,h,dy) return f('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) .. cycle',X-w,Y+dy-w*0.28,X-w*1.08,Y-h*0.7,X-w*0.6,Y-h,X-w*0.05,Y-h*0.98,X+w*0.6,Y-h*0.95,X+w*1.02,Y-h*0.55,X+w*0.95,Y+dy+w*0.30,X,Y+dy+w*0.2) end
  A.item(-300,'\\path[fill=p2,draw=linea,line width=1.2] '..arco(88,140,0)..';\\path[fill=p1] '..arco(76,126,-2)..';'); for k=1,4 do A.item(-299,f('\\path[fill=accento,opacity=0.07] (%d,%d) ellipse (%d and %d);',X,Y-34,20+13*k,16+12*k)) end
  for i=0,20 do local a=pi*(1.02+0.96*i/20); local r=0.86+0.1*sin(i*2.7); local U,V=X+70*r*cos(a),Y-20+96*r*sin(a); local c=({'accento','c5','chiaro','e4'})[i%4+1]; local z=2.6+(i%3); A.item(-298,f('\\path[fill=%s,draw=linea,line width=0.5] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',c,U,V-z*1.3,U+z,V,U,V+z*1.3,U-z,V)) end end
-- Bali in the nooses
local bx,by,s=94,-64,2.15; local at=A.persona{x=bx,y=by,z=6,s=s,dir=118,veste='e',t=0.8,capo='capelli',chioma='e',posa='seduto',dx={11,6,27},sx={11,-5,27},d=60}
local function corda(p,d) p=A.tikzpath(p); A.item(d,'\\path[draw=c1,line width=4.6,line cap=round,line join=round] '..p..';\\path[draw=c5,line width=3,line cap=round,line join=round] '..p..';\\path[draw=c3,line width=3,dash pattern=on 1pt off 3.4pt,line join=round] '..p..';') end
for i,h in ipairs{13,16.5} do local t={} for k=0,16 do local a=(-50+190*k/16)*pi/180; t[#t+1]={bx+9*s*cos(a),by+9*s*sin(a),6+h*s+1.5*sin(k*0.7+i)} end corda(t,61) end
corda(A.liscia({{bx-16,by+10,40},{bx-34,by+18,12},{bx-58,by+6,8},{bx-76,by-26,60}},7),59); corda(A.liscia({{bx+18,by-8,40},{bx+38,by-16,14},{bx+54,by-44,20},{bx+52,by-64,70}},7),59)
-- Indra on the elephant with four tusks
local ex,ey,es=-82,64,2.5; local e=A.elefante{x=ex,y=ey,z=4,s=es,dir=-28,m='c',t=2.1,d=100}
local function zanna(a,b,c,d) local t={} for i,p in ipairs{a,b,c} do t[i]=e(p[1],p[2],p[3]) end local p=A.tikzpath(A.liscia(t,6)); A.item(d,'\\path[draw=linea,line width=6.4,line cap=round] '..p..';\\path[draw=chiaro,line width=4.8,line cap=round] '..p..';') end
zanna({40,-3,31},{47,-7,25},{53,-8,28},99); zanna({40,-3,36},{48,-7,33},{55,-8,38},99); zanna({34,7,32},{39,12,24},{47,14,23},101); zanna({35,8,35},{42,13,30},{51,16,33},101.1)
A.uovo(ex,ey,4+41*es,15*es,15.5*es,7*es,'e',{dir=-28,t=-0.4,d=100.5})
local i=A.persona{x=ex-4,y=ey+2,z=4+45*es,s=2.1,dir=-28,veste='e',t=0.9,capo='corona',oro='c',posa='seduto',dx={-1,14,53},sx={12,-5,29},fascia='c',d=102}; A.folgore(i(0,15,44),i(0,15,70),3.4,104)
-- those who go with him: two gods, a king of the serpents out of the sea
A.figurina(-72,-112,4,1.5,{veste='p',t=5,capo='corona'}); A.figurina(-32,-110,4,1.5,{veste='c',t=3,capo='corona'}); A.figurina(-114,-106,4,1.4,{veste='e',t=4,capo='corona'})
do local X,Y=A.P(34,184,1); for k=1,3 do A.item(215,f('\\path[draw=c5,line width=1,opacity=%.2f] (%.1f,%.1f) ellipse (%d and %d);',0.9-0.2*k,X,Y,12+10*k,6+5*k)) end A.nastro({{2,186,-2},{-6,186,14},{-18,186,16},{-26,186,-2}},6,'c',{t=0.4,d=240}); A.nastro({{-46,182,-2},{-52,182,8},{-60,182,8},{-66,182,-2}},3.6,'c',{t=0.4,d=240})
  A.nastro({{X,Y},{X-9,Y-16},{X-4,Y-34},{X+5,Y-48},{X+6,Y-58}},function(u) return 7.5-1.5*u end,'c',{t=0.8,d=249}); A.item(250,f('\\begin{scope}[shift={(%.1f,%.1f)},scale=0.92]',X+2,Y+4)..'\\path[fill=c2,draw=ciano,line width=1.1] (0,-42) .. controls (-32,-58) and (-30,-100) .. (2,-108) .. controls (36,-102) and (38,-58) .. (10,-42) .. controls (7,-38) and (3,-38) .. (0,-42) -- cycle;\\path[fill=c4] (3,-46) .. controls (-10,-62) and (-10,-86) .. (4,-98) .. controls (20,-88) and (20,-62) .. (8,-46) -- cycle;\\path[draw=c2,line width=1.1] (-4,-62) -- (14,-62) (-6,-71) -- (16,-71) (-6,-80) -- (16,-80) (-1,-54) -- (11,-54);\\path[fill=c5,draw=linea,line width=0.8] (-7,-100) .. controls (-6,-112) and (10,-114) .. (18,-106) .. controls (26,-102) and (30,-97) .. (26,-93) .. controls (16,-90) and (-4,-88) .. (-7,-100) -- cycle;\\path[fill=p1] (15,-102) circle (1.7);\\path[draw=accento,line width=0.9] (27,-94) -- (34,-92) -- (38,-94) (34,-92) -- (38,-89);\\path[fill=e5,draw=linea,line width=0.8,line join=round] (-8,-107) -- (-11,-121) -- (-4,-115) -- (2,-126) -- (7,-115) -- (14,-120) -- (12,-108) .. controls (6,-112) and (-2,-112) .. (-8,-107) -- cycle;\\end{scope}') end
A.flush(); A.fine()
