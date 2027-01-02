-- 640 580
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,376
A.disco(320,214,196,{op=0.22}); A.stelle(44,640,300)
local D,R=92,78; local I={terra={-D,-D},acqua={-D,D},fuoco={D,-D},buoni={D,D}}
A.isola(R,R,{x=-D,y=-D,fondo=54,seme=3,quadro=4,ruvido=0.03,n=24,d=-9e5}); A.prato(R*0.8,R*0.8,10,{x=-D,y=-D,no={{-D-20,-D-20,30}}})
A.isola(R,R,{x=-D,y=D,fondo=54,seme=5,quadro=4,ruvido=0.03,n=24,tinta='c2',d=-8.9e5}); A.isola(R,R,{x=D,y=-D,fondo=54,seme=7,quadro=4,ruvido=0.03,n=24,tinta='e1',d=-8.8e5}); A.isola(R,R,{x=D,y=D,fondo=54,seme=9,quadro=4,ruvido=0.03,n=24,tinta='p4',d=-8.7e5})
-- the earth, with its furrows and its trees
A.monte(-62,-148,0,32,54,{seme=3,n=8,d=-400}); for i=0,8 do local X,Y=A.P(-86-(i%3)*13,-24-math.floor(i/3)*13,0); A.item(-5e5,f('\\path[draw=c5,line width=1.3,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',X,Y,X,Y-10,X,Y-5,X+5,Y-6,X+6,Y-12,X,Y-5,X-5,Y-6,X-6,Y-12)) end
-- the waters
A.onde(-D,D,66,22,{keep=function(a,b) return math.abs(a+D)<60 and math.abs(b-D)<60 end}); A.loto(-122,118,1,1.15,{m='c'}); A.loto(-70,138,1,0.95,{m='e'})
-- the fire
A.box(D-34,-D-34,0,68,68,8,'e',{dz=-40}); A.box(D-24,-D-24,8,48,48,6,'e',{dz=-30}); do local X,Y=A.P(D,-D,16); local function t(k,dx) local q=46*k; return f('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle',X,Y,X-q*0.66,Y-q*0.05,X-q*0.42,Y-q*0.62,X+dx*q,Y-q*1.6,X+q*0.10,Y-q*0.95,X+q*0.76,Y-q*0.25) end A.item(40,'\\path[fill=e3,draw=accento,line width=1] '..t(1,0.1)..';\\path[fill=e5] '..t(0.68,0.06)..';\\path[fill=chiaro] '..t(0.36,0.02)..';') end
-- the good
A.persona{x=D-38,y=D+18,s=1.25,dir=226,veste='p',t=1.6,capo='crocchia',chioma='c',dx={9,1,40},sx={9,-1,40}}; A.persona{x=D+4,y=D+2,s=1.3,dir=226,veste='e',t=0.8,capo='velo',chioma='c',dx={9,1,40},sx={9,-1,40}}; A.persona{x=D+34,y=D-36,s=1.25,dir=226,veste='c',t=0.9,capo='capelli',chioma='e',dx={9,1,40},sx={9,-1,40}}
-- the goddess divides into four: from her two hands, and from the hem of her dress
local gx,gy,gz=0,0,112; local function luce(pts,w0,w1,d) local L=A.liscia(pts,10); local N=#L; local a,b,c,e={}, {}, {}, {}; for i=1,N do local p,q=L[math.max(1,i-1)],L[math.min(N,i+1)]; local dx,dy=q[1]-p[1],q[2]-p[2]; local n=math.sqrt(dx*dx+dy*dy); dx,dy=dx/n,dy/n; local u=(i-1)/(N-1); local w=w0+(w1-w0)*sin(pi*math.min(1,u*0.62))
    a[i]={L[i][1]-dy*w,L[i][2]+dx*w}; b[N+1-i]={L[i][1]+dy*w,L[i][2]-dx*w}; local v=w*0.42*sin(u*7); c[i]={L[i][1]-dy*v,L[i][2]+dx*v}; e[i]={L[i][1]+dy*v,L[i][2]-dx*v} end local g={} for _,q in ipairs(a) do g[#g+1]=q end for _,q in ipairs(b) do g[#g+1]=q end
  A.item(d,'\\path[fill=c4,opacity=0.62] '..A.tikzpath(g,true)..';\\path[draw=ciano,line width=1] '..A.tikzpath(a)..' '..A.tikzpath(b)..';\\path[draw=c5,line width=1.5] '..A.tikzpath(c)..';\\path[draw=chiaro,line width=0.8,opacity=0.8] '..A.tikzpath(e)..';') end
local function posa(x,y,z,d) local X,Y=A.P(x,y,z); A.item(d<0 and -4e5 or d+0.5,f('\\path[draw=ciano,line width=1.2,opacity=0.9] (%.1f,%.1f) ellipse (22 and 12.5);\\path[draw=ciano,line width=0.8,opacity=0.5] (%.1f,%.1f) ellipse (32 and 18);\\path[fill=chiaro] (%.1f,%.1f) circle (3.6);',X,Y,X,Y,X,Y)); return X,Y end
for k=1,4 do local X,Y=A.P(0,0,gz+110); A.raw(f('\\path[draw=accento,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%d);',0.9-0.17*k,X,Y,62+16*k)) end
local at=A.persona{x=0,y=0,z=gz,s=2.8,dir=45,veste='c',t=1.2,capo='tiara',oro='e',chioma='e',tc=-2,fascia='e',dx={9,19,40},sx={9,-19,40},d=240}
do local p=at(9,20,40); local q=at(9,-20,40); local X,Y=A.P(p[1],p[2],p[3]); local U,V=A.P(q[1],q[2],q[3])
  local x1,y1=posa(-D+4,D-14,2,150); luce({{X,Y},{X-44,Y+26},{X-34,Y+84},{x1+6,y1-60},{x1,y1}},2,11,236)
  local x2,y2=posa(D,-D,72,151); luce({{U,V},{U+46,V+14},{U+44,V+62},{x2+4,y2-40},{x2,y2}},2,10,236)
  local x3,y3=posa(-32,-100,1,-200); luce({{338,262},{346,286},{366,290},{374,300},{x3,y3}},5,8,-150)
  local x4,y4=posa(D-8,D-22,74,320); luce({{312,262},{296,300},{334,330},{x4,y4}},6,11,238) end
-- Indra, who finds the places
A.nube(4,240,-26,0.9,{d=300}); A.persona{x=4,y=240,z=-22,s=1.75,dir=-62,veste='e',t=0.9,capo='corona',oro='c',fascia='c',dx={13,5,48},sx={8,-6,30},d=340}
A.flush(); A.fine()
