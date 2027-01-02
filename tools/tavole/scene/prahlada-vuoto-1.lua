-- 640 536
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,346
A.stelle(34,640,300)
local r,H,g=162,158,12
A.box(-r-g,-r-g,-16,2*r+g,2*r+g,16,'p',{dz=-9e5})
for i=1,7 do local t=-r+2*r*i/8; A.item(-8.9e5,'\\path[draw=linea,line width=0.5,opacity=0.55] '..A.tikzpath{{-r,t,0},{r,t,0}}..' '..A.tikzpath{{t,-r,0},{t,r,0}}..';') end
-- two bare walls: a window in the one, the open door in the other
local function q(p) return A.tikzpath(p,true) end
local wy0,wy1,wz0,wz1=-20,44,62,118
A.item(-7e5,'\\path[fill=p4,draw=linea,line width=0.9] '..q{{-r,-r,0},{-r,r,0},{-r,r,H},{-r,-r,H}}..'; \\path[fill=c1,draw=linea,line width=0.9] '..q{{-r,wy0,wz0},{-r,wy1,wz0},{-r,wy1,wz1},{-r,wy0,wz1}}..';')
local dx0,dx1,dh=24,104,128
A.item(-7e5,'\\path[fill=p2,draw=linea,line width=0.9] '..q{{-r,-r,0},{r,-r,0},{r,-r,H},{-r,-r,H}}..'; \\path[fill=c2,draw=linea,line width=0.9] '..q{{dx0,-r,0},{dx1,-r,0},{dx1,-r,dh},{dx0,-r,dh}}..';')
local function stella(y,z,w) local X,Y=A.P(w and y or -r,w and -r or y,z); A.item(-5.9e5,string.format('\\path[fill=stella] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',X,Y-4.5,X+1,Y-1,X+4.5,Y,X+1,Y+1,X,Y+4.5,X-1,Y+1,X-4.5,Y,X-1,Y-1)) end
stella(28,100); stella(4,82); stella(46,112,true); stella(92,104,true); stella(96,62,true)
-- a cobweb in the corner
do local t='' local pa={{-r,-r+46,H},{-r,-r+36,H-30},{-r,-r+20,H-48},{-r,-r,H-58},{-r+20,-r,H-48},{-r+36,-r,H-30},{-r+46,-r,H}}; local o={A.P(-r,-r,H)}
  for _,p in ipairs(pa) do local X,Y=A.P(p[1],p[2],p[3]); t=t..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',o[1],o[2],X,Y) end
  for k=1,3 do local u=0.28*k+0.08; for i=1,6 do local a,b={A.P(table.unpack(pa[i]))},{A.P(table.unpack(pa[i+1]))}; local x1,y1,x2,y2=o[1]+(a[1]-o[1])*u,o[2]+(a[2]-o[2])*u,o[1]+(b[1]-o[1])*u,o[2]+(b[2]-o[2])*u; t=t..string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) ',x1,y1,(x1+x2)/2*0.94+o[1]*0.06,(y1+y2)/2*0.94+o[2]*0.06,x2,y2) end end
  A.item(-5.8e5,'\\path[draw=grigio,line width=0.6,opacity=0.7] '..t..';') end
A.face({{dx0,-r-g,0},{dx0,-r,0},{dx0,-r,dh},{dx0,-r-g,dh}},'p5',{line='linea',dz=-6e5}); A.face({{dx0,-r-g,0},{dx1,-r-g,0},{dx1,-r,0},{dx0,-r,0}},'p4',{line='linea',dz=-6e5})
A.face({{-r-g,wy0,wz0},{-r,wy0,wz0},{-r,wy0,wz1},{-r-g,wy0,wz1}},'p3',{line='linea',dz=-6e5}); A.face({{-r-g,wy0,wz0},{-r-g,wy1,wz0},{-r,wy1,wz0},{-r,wy0,wz0}},'p5',{line='linea',dz=-6e5})
A.face({{-r-g,-r-g,H},{r,-r-g,H},{r,-r,H},{-r,-r,H},{-r,r,H},{-r-g,r,H}},'p5',{line='linea',dz=-6e5})
A.face({{-r-g,r,0},{-r,r,0},{-r,r,H},{-r-g,r,H}},'p3',{line='linea',dz=-6e5}); A.face({{r,-r-g,0},{r,-r,0},{r,-r,H},{r,-r-g,H}},'p4',{line='linea',dz=-6e5})
-- the light of the door on the floor
A.face({{dx0,-r,0},{dx1,-r,0},{62,120,0},{-62,120,0}},'c3',{op=0.38,dz=-8.5e5}); A.face({{dx0+16,-r,0},{dx1-16,-r,0},{38,96,0},{-38,96,0}},'c4',{op=0.3,dz=-8.4e5})
-- the king, a loosened rope, the gold and the clod
A.persona{x=-28,y=12,s=2.55,dir=45,veste='e',t=0.3,capo='capelli',posa='seduto',dx={12,5,29},sx={12,-5,29},fascia='c'}
A.nastro({{20,40,2},{-6,92,2},{-60,112,2},{-98,80,2},{-132,112,2},{-r+4,96,30}},2.4,'p',{t=1.8,d=-3e5}); A.tornio(-r+4,96,26,{{5,0},{5,6}},'c',{t=1,d=-2.9e5})
local function rombo(x,y,m,t) A.uovo(x,y,9,13,11,10,m,{dir=20,t=t}) end
local X,Y=A.P(88,26,10); for i=0,11 do local a=i*pi/6; A.item(-2e5,string.format('\\path[draw=accento,line width=1.1,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);',X+19*cos(a),Y+17*sin(a),X+(i%2==0 and 29 or 25)*cos(a),Y+(i%2==0 and 27 or 23)*sin(a))) end
rombo(88,26,'e',2); A.sasso(26,92,0,13)
-- Indra on the threshold
A.persona{x=66,y=-128,s=1.78,dir=112,veste='c',t=0.5,capo='corona',dx={15,4,39},sx={6,-7,20},fascia='e'}
A.flush(); A.fine()
