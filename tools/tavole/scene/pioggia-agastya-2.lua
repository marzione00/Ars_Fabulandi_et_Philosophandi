-- 640 560
local A=ars; A.cx,A.cy=320,372
local function G(u,v) return v+u/1.732, v-u/1.732 end
local R=152
-- the granary: floor, two walls, shelves with the seeds of many years
A.box(-R,-R,-14,2*R,2*R,14,'p',{dz=-9e5}); A.box(-R-9,-R-9,-14,9,2*R+9,206,'p',{dz=-8e5,t=0}); A.box(-R,-R-9,-14,2*R,9,206,'p',{dz=-8e5})
for i=1,6 do local t=-R+2*R*i/7; A.item(-7e5,'\\path[draw=linea,line width=0.5,opacity=0.5] '..A.tikzpath({{t,-R,0},{t,R,0}})..' '..A.tikzpath({{-R,t,0},{R,t,0}})..';') end
local function giara(x,y,z,s,m,t,d) A.tornio(x,y,z,{{4*s,0},{9*s,7*s},{8.4*s,13*s},{4.6*s,18*s},{5.4*s,18.6*s},{0,22*s}},m,{t=t,d=d,w=0.6}) end
for k=0,1 do local z=62+64*k; A.box(-R,-R+62,z,18,2*R-62,5,'e',{dz=-6e5+k}); A.box(-R+62,-R,z,2*R-62,18,5,'e',{dz=-6e5+k}) end
for i=0,4 do local q=-72+i*50; for k=0,1 do if (i+k)%4~=3 then giara(-R+9,q,67+64*k,1.15,(i+k)%2==0 and 'e' or 'p',0.6,-5e5+i+k*10) end if (i+2*k)%5~=2 then giara(q,-R+9,67+64*k,1.15,(i+k)%2==0 and 'p' or 'c',0.6,-5e5+i+k*10) end end end
-- the rite performed with thought: the fire is only in the air above him
local X,Y=A.P(-30,-30,232); for i=1,4 do A.raw('') A.item(-4e5+i,string.format('\\path[draw=accento,line width=%.1f,opacity=%.2f] (%.1f,%.1f) circle (%d);',1.3-0.15*i,1-0.18*i,X,Y,24+i*13)) end
A.item(-3e5,string.format('\\begin{scope}[shift={(%.1f,%.1f)}]\\path[draw=accento,line width=1.5,line join=round,dash pattern=on 4 off 3] (0,-28) .. controls (16,-10) and (18,4) .. (12,14) .. controls (6,22) and (-6,22) .. (-12,14) .. controls (-18,4) and (-8,-6) .. (0,-28) -- cycle;\\path[fill=stella,opacity=0.9] (0,-8) .. controls (7,2) and (7,10) .. (0,15) .. controls (-7,10) and (-7,2) .. (0,-8) -- cycle;\\end{scope}',X,Y))
local at=A.persona{x=-30,y=-30,s=3.4,dir=45,veste='e',t=0.5,capo='crocchia',barba='p',posa='seduto',dx={12,7,29},sx={12,-8,29},fascia='p',d=40}
-- the priests listen
local x,y=G(-150,62); A.persona{x=x,y=y,s=1.95,dir=-38,veste='c',t=0.3,capo='crocchia',dx={10,5,30},sx={10,-5,30},fascia='e'}
x,y=G(150,62); A.persona{x=x,y=y,s=1.95,dir=128,veste='p',t=1.4,capo='capelli',dx={12,6,38},sx={10,-5,30},fascia='e'}
-- the handful set before him
x,y=G(0,92); A.tornio(x,y,0,{{7,0},{20,8},{23,14}},'c',{t=0.8,orli={3}}); local U,V=A.P(x,y,14); A.item(x+y+40,string.format('\\path[fill=stella] (%.1f,%.1f) ellipse (24 and 11);\\path[fill=accento] (%.1f,%.1f) circle (1.7) (%.1f,%.1f) circle (1.7) (%.1f,%.1f) circle (1.7) (%.1f,%.1f) circle (1.7) (%.1f,%.1f) circle (1.7) (%.1f,%.1f) circle (1.7);',U,V,U-12,V-1,U-4,V+4,U+3,V-4,U+10,V+2,U-5,V-5,U+15,V-2))
A.flush(); A.fine()
