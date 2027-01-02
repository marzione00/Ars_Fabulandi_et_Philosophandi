-- 640 580
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,378
local function inclina(g,X,Y,fn) local old=A.item; A.item=function(d,s) old(d,f('\\begin{scope}[rotate around={%.1f:(%.1f,%.1f)}]',g,X,Y)..s..'\\end{scope}') end; fn(); A.item=old end
-- a running cow
local function vacca(o) local s=o.s; local h=A.verso(o.dir); local lat={-h[2],h[1]}; if lat[1]+lat[2]<0 then lat={h[2],-h[1]} end local m,t=o.m,o.t; local g={}
  local function at(a,l,u) return {o.x+s*(a*h[1]+l*lat[1]),o.y+s*(a*h[2]+l*lat[2]),(o.z or 0)+s*u} end
  local function uo(a,l,u,p,q,r,mm,tt,su) local c=at(a,l,u); g[#g+1]=A.uovo(c[1],c[2],c[3],p*s,q*s,r*s,mm,{dir=o.dir,su=su,t=tt,solo=true}) end
  local function na(p,w,mm,tt) local r={} for i,v in ipairs(p) do r[i]=at(v[1],v[2],v[3]) end g[#g+1]=A.nastro(r,function(u) return s*w(u) end,mm,{solo=true,t=tt,n=4}) end
  local function gamba(u) return 3-1.5*u end
  local function tratto(p,w,tone) local r={} for i,v in ipairs(p) do r[i]=at(v[1],v[2],v[3]) end r=A.tikzpath(A.liscia(r,4)); g[#g+1]=f('\\path[draw=linea,line width=%.1f] %s;\\path[draw=%s,line width=%.1f] %s;',w*s+1.4,r,tone,w*s,r) end
  tratto({{-13,-5,18},{-21,-5,12},{-29,-5,8}},5,m..'2'); tratto({{12,-5,18},{21,-5,14},{24,-5,5}},5,m..'2'); tratto({{-18,0,25},{-27,0,28},{-34,1,23}},2.4,m..'4')
  uo(0,0,22,19,8.4,8.6,m,t,4); uo(10,0,29,7,5,5.5,m,t); na({{-13,5,18},{-17,5,10},{-26,5,4}},gamba,m,t); na({{13,5,18},{23,5,16},{31,5,11}},gamba,m,t)
  na({{13,0,26},{20,0,30},{25,0,32}},function(u) return 6.4-2*u end,m,t); uo(29,0,31,7.4,4.2,4.5,m,t,-18); uo(35,0,28.6,2.4,2.8,2.6,'p',1); for _,l in ipairs{-1,1} do tratto({{25,l*2,35},{23.5,l*6.5,38},{24,l*7,43},{26.5,l*5,48}},2,'p5') end uo(22.5,5.6,33.6,1.6,3.4,1.5,m,t-0.6)
  A.item(o.d or (o.x+o.y+12*s),table.concat(g)) end
A.isola(214,214,{fondo=84,seme=22}); A.monte(-120,-150,0,44,66,{seme=7,n=7,d=-905})
A.prato(196,196,26,{seme=6,no={{0,0,70},{0,120,90},{70,-110,80}}})
-- the pillar: from the earth to the sky
for k=1,4 do A.item(-6e5+k,f('\\path[draw=ciano,line width=%.1f,opacity=%.2f] (338,361) ellipse (%.1f and %.1f);',1.6-0.25*k,1-0.2*k,44+22*k,25+12.7*k)) end
for i=0,4 do local a=i*pi/2.5+0.3; local r=46+6*(i%3); A.sasso(3.5+r*cos(a),-17+r*sin(a),0,5+2*(i%3)) end
A.tornio(3.5,-17,0,{{40,0},{40,7},{31,10},{31,16},{22,20},{20.5,28},{20,312}},'c',{t=1.1,orli={1,2,3,4,5,6},d=10})
for i=0,6 do local z=60+i*36; local function q(a,zz) return {3.5+20.4*cos(a),-17+20.4*sin(a),zz} end local t={} for j=0,10 do local a=-pi/4+pi*j/10; t[#t+1]=q(a,z+22*j/10) end A.item(11,'\\path[draw=chiaro,line width=1.6,opacity=0.75] '..A.tikzpath(t)..';') end
-- the asuras who do not pass
for _,g in ipairs{{78,-150,1.6,'e',-0.3,9},{34,-92,1.95,'e',0.2,9},{112,-88,1.9,'p',1.1,11}} do local x,y,s=g[1],g[2],g[3]; local X,Y=A.P(x,y,0)
  inclina(-g[6],X,Y,function() local at=A.persona{x=x,y=y,s=s,dir=100,veste=g[4],t=g[5],capo='turbante',chioma=g[4]=='e' and 'p' or 'e',dx={4,9,58},sx={10,-7,50},}; local a,b=at(4,9,34),at(4,9,92); A.nastro({a,b},0.9*s,'e',{t=0.8,curva=false,d=x+y+20*s+1}); A.foglia(b,{b[1],b[2],b[3]+13*s},2.6*s,'c5',{d=x+y+20*s+1.1}) end) end
for _,g in ipairs{{6,-158,1.35,'p',4},{44,-176,1.2,'e',3},{-34,-150,1.2,'e',2}} do A.figurina(g[1],g[2],0,g[3],{veste=g[4],t=g[5],capo='capelli'}) end
-- Indra and Uśanas run with the cows before them
do local X,Y=A.P(-92,56,0); inclina(7,X,Y,function() local at=A.persona{x=-92,y=56,s=2.2,dir=96,veste='p',t=0.9,capo='crocchia',chioma='c',barba='c',fascia='e',dx={12,6,40},sx={-3,-12,56},d=150}; A.foglia(at(-5,3,36),at(-27,6,24),6,'p5',{piega=4,d=149}); A.foglia(at(-5,0,30),at(-25,2,12),5,'p4',{piega=-4,d=148}) end) end
do local X,Y=A.P(4,84,0); inclina(7,X,Y,function() local at=A.persona{x=4,y=84,s=2.45,dir=96,veste='c',t=0.9,capo='corona',fascia='e',dx={14,6,42},sx={12,-7,48},d=200}; A.foglia(at(-5,4,37),at(-29,10,26),7,'c4',{piega=5,d=199}); A.foglia(at(-5,1,31),at(-27,5,13),6,'c3',{piega=-4,d=198}) end) end
vacca{x=-112,y=122,s=1.8,dir=92,m='c',t=1.7}; vacca{x=-46,y=158,s=1.9,dir=94,m='p',t=2.6}; vacca{x=42,y=172,s=1.9,dir=92,m='e',t=1.6}
for _,p in ipairs{{-46,112},{42,126},{-80,26}} do for k=0,1 do local X,Y=A.P(p[1]+k*8,p[2]-k*3,4); A.item(-5e5,f('\\path[fill=p5,opacity=0.55] (%.1f,%.1f) circle (%.1f);',X,Y,7-2*k)) end end
A.flush()
-- the clouds it goes through
for i=0,10 do local a=pi*(0.06+0.088*i); A.raw(f('\\path[draw=ciano,line width=1.1,line cap=round,opacity=0.6] (%.1f,%.1f) -- (%.1f,%.1f);',332+96*cos(a),66+60*sin(a),332+(i%2==0 and 138 or 118)*cos(a),66+(i%2==0 and 96 or 80)*sin(a))) end
A.nuvola(254,62,1.1); A.nuvola(418,58,1.2); A.nuvola(336,62,1.5); A.nuvola(96,110,0.8); A.nuvola(566,96,0.8)
A.fine()
