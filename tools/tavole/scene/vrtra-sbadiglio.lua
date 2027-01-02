-- 640 610
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=300,400
A.disco(330,250,226,{op=0.28}); A.stelle(50,640,360)
A.nuvola(96,120,1.1); A.nuvola(566,210,0.8)
A.isola(200,200,{fondo=110,seme=4}); A.monte(-70,-70,0,120,250,{neve=true,seme=3,n=10,d=-100})
A.monte(-150,40,0,54,70,{seme=6,n=8,d=-150}); A.monte(50,-160,0,50,60,{seme=2,n=8,d=-150})
A.prato(190,190,46,{no={{-60,-60,120},{110,110,40}}})
-- the coils round the mountain: the near half of each turn is drawn after the mountain, the far half before it
local function giro(t) local a=t*2*pi; local r=132-34*t; return {-70+r*cos(a),-70+r*sin(a),8+66*t} end
for k=0,17 do local p={} for i=0,6 do p[#p+1]=giro((k+i/6)/8) end local m=giro((k+0.5)/8); local near=(m[1]+70)+(m[2]+70)>0; A.nastro(p,function(u) return math.min(17-0.35*(k+u),3+7*(k+u)) end,'c',{curva=false,t=0.2,netto=false,d=(near and 100 or -300)+k})
  for i=0,2 do local q=giro((k+0.17+i/3)/8); local X,Y=A.P(q[1],q[2],q[3]); if near then A.item(100.5+k,string.format('\\path[draw=c5,line width=1,opacity=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',X-7,Y-9,X,Y-3,X+7,Y-10)) end end end
-- the neck rises and bends over the plain
A.nastro({giro(1.95),giro(2.08),giro(2.2),{-30,10,190},{34,10,236},{84,22,256},{126,46,254}},function(u) return 15-1*u end,'c',{t=0.2,d=300})
-- the head, open: palate, throat, lower jaw
local X,Y=A.P(132,54,250)
A.raw('') A.item(400,string.format('\\begin{scope}[shift={(%.1f,%.1f)}]\\path[fill=c2,draw=ciano,line width=1.1,line join=round] (-62,-34) .. controls (-34,-78) and (34,-76) .. (60,-20) .. controls (46,-16) and (30,-10) .. (18,2) .. controls (34,20) and (34,46) .. (10,72) .. controls (-26,66) and (-62,30) .. (-62,-34) -- cycle;\\path[fill=e1] (56,-20) .. controls (38,-18) and (-8,-30) .. (-24,2) .. controls (-26,34) and (-8,56) .. (10,68) .. controls (28,44) and (30,22) .. (14,2) .. controls (28,-10) and (44,-16) .. (56,-20) -- cycle;\\path[fill=e3] (-16,4) .. controls (-16,30) and (-4,46) .. (8,58) .. controls (18,42) and (20,24) .. (8,6) .. controls (0,-2) and (-10,-2) .. (-16,4) -- cycle;\\path[fill=c4] (-50,-38) .. controls (-26,-66) and (20,-64) .. (44,-30) .. controls (12,-46) and (-24,-44) .. (-50,-38) -- cycle;\\path[fill=chiaro,draw=linea,line width=0.5] (40,-20) -- (37,-2) -- (30,-17) -- cycle (20,-19) -- (15,-4) -- (10,-16) -- cycle (20,62) -- (25,46) -- (28,54) -- cycle (-4,58) -- (2,42) -- (6,62) -- cycle;\\path[fill=accento,draw=chiaro,line width=0.8] (2,-44) circle (6.5); \\path[fill=p1] (4,-44) ellipse (1.8 and 5);\\end{scope}',X,Y))
-- Indra leaps out, small
A.persona{x=214,y=128,z=186,s=1.5,dir='+x',veste='e',t=0.6,capo='corona',dx={12,8,52},sx={-4,-8,46},d=900}
-- the gods who watched
for _,g in ipairs{{150,-60,'p'},{176,-26,'e'},{-40,160,'c'},{0,178,'p'}} do A.persona{x=g[1],y=g[2],s=1.0,dir='-x',veste=g[3],t=0.4,capo='tiara',dx={7,5,46},sx={7,-5,46}} end
A.flush(); A.fine()
