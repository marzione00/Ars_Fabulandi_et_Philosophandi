-- 640 548
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,352
A.sole(112,206,46); A.nuvola(214,40,0.6)
A.isola(212,206,{fondo=88,seme=33,tinta='e1'}); A.prato(196,190,30,{seme=21,no={{10,30,90},{-80,-20,50},{60,-80,40}}})
-- what remains of the day: a broken wheel, a banner, a shield
A.stendardo(-186,-40,0,1.1,'-y',{m='p'}); A.ruota(-120,110,0,15,'+x',{}); A.uovo(128,92,5,17,17,4,'p',{t=1}); A.uovo(128,92,9,5,5,3,'e',{t=1,d=240})
-- the two armies, a single family, come to look
for _,g in ipairs{{-150,62,'c',3,1.3},{-176,26,'c',2,1.25},{-84,-142,'c',3,1.15},{126,-150,'p',4,1.15},{160,-118,'p',5,1.2},{182,-76,'p',4,1.25}} do A.figurina(g[1],g[2],0,g[5],{veste=g[3],t=g[4],capo='corona'}) end
-- the bed: a thicket of thin rods, and over it the old man
local g0=-52*pi/180; local h={cos(g0),sin(g0)}; local B={4,36}; local function q(a,l,u) return {B[1]+a*h[1]-l*h[2],B[2]+a*h[2]+l*h[1],u} end
local function asta(a,l,z0,z1,a2,l2,d,w) local p,r=q(a,l,z0),q(a+a2,l+l2,z1); local X,Y=A.P(p[1],p[2],p[3]); local U,V=A.P(r[1],r[2],r[3]); local dx,dy=U-X,V-Y; local n=math.sqrt(dx*dx+dy*dy); dx,dy=dx/n,dy/n
  A.item(d,f('\\path[draw=linea,line width=%.1f] (%.1f,%.1f) -- (%.1f,%.1f);\\path[draw=e5,line width=%.1f] (%.1f,%.1f) -- (%.1f,%.1f);\\path[fill=chiaro] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',w+1,X,Y,U,V,w,X,Y,U,V,U+dx*7,V+dy*7,U-dy*2.6,V+dx*2.6,U+dy*2.6,V-dx*2.6)) end
for i=0,26 do local a=-98+i*6.6; asta(a,-13-(i%3)*6,0,64+((i*7)%5)*8-0.1*math.abs(a),((i*5)%7)-3,3,10+i*0.01,1.4) end
for i=0,27 do local a=-96+i*6.2; asta(a,10+(i%3)*5,0,33+((i*3)%4)*2,((i*3)%7)-3,-6,62+i*0.01,1.5) end
local bz=42; local b=A.giacente{x=B[1],y=B[2],z=bz,s=3.05,dir=-52,veste='p',t=1.9,chioma='c',tc=-0.6,d=80}
do local p1,p2,p3=b(20,1,13),b(12,2,16),b(3,1,16.5); A.nastro({p1,p2,p3},function(u) return 7.5-5.5*u end,'c',{t=1.9,d=81}) end
for _,k in ipairs{{60,2},{70,-6},{78,4}} do asta(k[1]+4,k[2],0,bz+12,-1,0,79,2.2) end
-- Arjuna has shot into the ground
local at=A.persona{x=-122,y=-46,s=2.45,dir=-18,veste='c',t=0.9,capo='tiara',chioma='e',oro='e',fascia='e',dx={15,4,41},sx={-4,-6,38},d=-60}; do local p=at(16,4,41); A.arco(p,1.5,-18,-58) end
-- the thread of water
local wx,wy=54,-92; do local X,Y=A.P(wx,wy,0); for k=1,3 do A.item(-70,f('\\path[draw=ciano,line width=%.1f,opacity=%.2f] (%.1f,%.1f) ellipse (%.1f and %.1f);',1.6-0.3*k,1-0.25*k,X,Y,8+10*k,(8+10*k)*0.55)) end
  A.item(-69,f('\\path[fill=c1,draw=c5,line width=1] (%.1f,%.1f) ellipse (11 and 6);',X,Y)); local m=b(21.5,-1,13.5); local U,V=A.P(m[1],m[2],m[3]); local J={{X,Y},{X+2,Y-60},{X+2,Y-120},{X-14,Y-156},{X-34,Y-146},{U+2,V-34},{U,V-4}}
  A.nastro(J,function(u) return 3.4-1.6*u end,'c',{t=2.4,d=90}); A.item(91,'\\path[draw=chiaro,line width=1,line cap=round,opacity=0.9] '..A.tikzpath(A.liscia(J,8))..';'); for i=0,6 do A.item(92,f('\\path[fill=c5] (%.1f,%.1f) circle (%.1f);',X+12+((i*17)%15),Y-26-i*17,1.3+(i%3)*0.6)) end
  asta((wx+22-B[1])*h[1]+(wy-6-B[2])*h[2],-(wx+22-B[1])*h[2]+(wy-6-B[2])*h[1],44,2,-8,0,-68,2) end
-- the seers in the form of swans, who circle round him
A.item(-2e6,'\\path[draw=ciano,line width=0.9,dash pattern=on 2pt off 7pt,line cap=round,opacity=0.8] (360,104) ellipse (200 and 50);')
local function cigno(X,Y,s,g,fl) A.item(900,f('\\begin{scope}[shift={(%.1f,%.1f)},rotate=%d,xscale=%.2f,yscale=%.2f]',X,Y,g,fl*s,s)..'\\path[fill=c5,draw=linea,line width=0.7] (4,-4) .. controls (-4,-26) and (-20,-42) .. (-40,-50) .. controls (-34,-34) and (-26,-14) .. (-12,-2) -- cycle;\\path[fill=chiaro,draw=linea,line width=0.7] (-34,4) .. controls (-20,-8) and (0,-10) .. (14,-4) .. controls (26,0) and (36,-4) .. (46,-10) .. controls (52,-13) and (57,-10) .. (56,-6) .. controls (44,0) and (34,10) .. (18,10) .. controls (0,14) and (-20,12) .. (-34,4) -- cycle;\\path[fill=c5] (0,-2) circle (1.2);\\path[fill=chiaro,draw=linea,line width=0.7] (13,3) .. controls (8,-24) and (-4,-44) .. (-20,-58) .. controls (-22,-36) and (-20,-14) .. (-10,5) .. controls (-4,8) and (6,7) .. (13,3) -- cycle;\\path[draw=c4,line width=0.8] (2,-6) .. controls (-2,-24) .. (-16,-46) (-4,-4) .. controls (-10,-20) .. (-18,-32);\\path[fill=accento] (55,-10) -- (65,-6) -- (55,-5) -- cycle;\\end{scope}') end
cigno(196,92,0.72,24,1); cigno(338,58,0.66,4,1); cigno(506,74,0.72,-20,1); cigno(500,142,0.8,8,-1)
A.flush(); A.fine()
