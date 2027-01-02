-- 640 530
local A=ars; A.cx,A.cy=320,330
local function G(u,v) return v+u/1.732, v-u/1.732 end
local R=160
A.box(-R,-R,-14,2*R,2*R,14,'p',{dz=-9e5}); A.box(-R-9,-R-9,-14,9,2*R+9,166,'p',{dz=-8e5}); A.box(-R,-R-9,-14,2*R,9,166,'p',{dz=-8e5})
for i=1,6 do local t=-R+2*R*i/7; A.item(-7e5,'\\path[draw=linea,line width=0.5,opacity=0.5] '..A.tikzpath({{t,-R,0},{t,R,0}})..' '..A.tikzpath({{-R,t,0},{R,t,0}})..';') end
-- door on the right wall, open on the night
local function q(a,b,z) return {a,-R,z} end
A.item(-6e5,'\\path[fill=p1,draw=accento,line width=1.3] '..A.tikzpath({{40,-R,0},{40,-R,112},{104,-R,112},{104,-R,0}},true)..';'); for i,s in ipairs{{56,92},{84,70},{70,40},{92,98}} do local X,Y=A.P(s[1],-R,s[2]); A.item(-6e5+1,string.format('\\path[fill=stella] (%.1f,%.1f) circle (1.3);',X,Y)) end
-- the master's bed, where the servants sleep
A.box(-R+6,-64,0,96,128,20,'e',{dz=-120}); A.box(-R+6,-64,20,96,128,9,'p',{dz=-110,t=1}); A.box(-R+2,-64,0,7,128,60,'e',{dz=-140})
for i=0,1 do local y=-32+i*62; A.uovo(-R+22,y,33,12,22,6,'c',{t=2,d=-150+i*3}); A.palla(-R+27,y,42,11,'p',{t=1.3,d=-119+i*3}); A.uovo(-R+22,y,45,10.5,12,10.5,'e',{t=-2,d=-120+i*3}) end
A.box(-R+44,-66,27,62,132,5,'c',{dz=-90}); for i=0,1 do local y=-32+i*62; A.uovo(-R+72,y,32,33,20,11,'c',{t=0.6,d=-60+i*3}) end
A.nastro({{-R+40,48,36},{-R+52,64,33},{-R+56,70,16}},function(u) return 5-1.6*u end,'p',{t=1.3,d=-40})
-- the chest of his clothes, open
local x,y=G(-196,18); A.box(x-17,y-17,0,34,34,20,'e',{dz=-20}); A.box(x-20,y-17,20,4,34,26,'e',{dz=-30}); A.uovo(x+2,y,21,14,14,6,'c',{t=1,d=x+y+20}); A.foglia({x+14,y+8,24},{x+22,y+12,-2},13,'c4',{d=x+y+30})
-- the servant in the master's clothes
x,y=G(-62,98); A.persona{x=x,y=y,s=2.0,dir=-15,veste='c',t=1.3,capo='corona',dx={9,10,26},sx={6,-10,28},fascia='e'}
-- the master, who smiles
x,y=G(50,44); A.box(x-22,y-22,0,44,44,16,'e',{dz=-30}); A.persona{x=x,y=y,z=16,s=2.5,dir=45,veste='e',t=0.6,capo='capelli',posa='seduto',dx={11,8,29},sx={11,-9,29},fascia='p',d=x+y+50}
-- the wife and the stranger at the door
x,y=G(198,14); A.persona{x=x,y=y,s=1.9,dir=-160,veste='c',t=0.5,capo='lunghi',dx={10,5,36},sx={8,-5,30},fascia='e'}
x,y=G(142,-54); A.persona{x=x,y=y,s=1.9,dir=20,veste='p',t=1.5,capo='turbante',chioma='e',dx={11,5,38},sx={6,-8,22}}
-- a jar on its side
x,y=G(122,76); A.uovo(x,y,9,15,10,9.5,'e',{dir=-20,t=0.5}); local X,Y=A.P(x+15,y-5,9); A.item(x+y+40,string.format('\\path[fill=p1,draw=linea,line width=0.8] (%.1f,%.1f) ellipse (5 and 7);',X,Y))
A.flush(); A.fine()
