-- 640 580
local A=ars; local pi,cos,sin,abs=math.pi,math.cos,math.sin,math.abs; A.cx,A.cy=320,366
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
-- the bitch: salto (leaps) or passo (walks)
local function cagna(o) local x,y,z,s=o.x,o.y,o.z or 0,o.s; local h=A.verso(o.dir); local l={-h[2],h[1]}; if l[1]+l[2]<0 then l={h[2],-h[1]} end local g={}; local m,t=o.m or 'e',o.t or 0.7; local k=(o.su or 0)*math.pi/180; local c0,s0=math.cos(k),math.sin(k)
  local function at(f,r,u) local f2,u2=f*c0-(u-16)*s0,f*s0+(u-16)*c0+16; return {x+s*(f2*h[1]+r*l[1]),y+s*(f2*h[2]+r*l[2]),z+s*u2} end
  local function N(p,w,t2) local r={} for i,v in ipairs(p) do r[i]=at(v[1],v[2],v[3]) end g[#g+1]=A.nastro(r,function(u) return s*(w[1]+(w[2]-w[1])*u) end,m,{solo=true,t=t2 or t,n=6}) end
  local function U(f,r,u,a,b,c,su,t2) local p=at(f,r,u); g[#g+1]=A.uovo(p[1],p[2],p[3],a*s,b*s,c*s,m,{solo=true,dir=o.dir,su=(su or 0)+(o.su or 0),t=t2 or t}) end
  local z1=o.salto and {{{9,-3.5,16},{19,-4,15},{29,-4,12}},{{-11,-3.5,16},{-19,-4,11},{-30,-4,9}}} or {{{9,-3.5,16},{12,-3.5,8},{11,-3.5,1}},{{-11,-3.5,16},{-14,-3.5,9},{-9,-3.5,1}}}
  local z2=o.salto and {{{10,3.5,15},{20,4,11},{30,4,7}},{{-10,3.5,15},{-20,4,8},{-29,4,2}}} or {{{9,3.5,15},{8,3.5,8},{5,3.5,1}},{{-10,3.5,15},{-15,3.5,9},{-18,3.5,1}}}
  for _,p in ipairs(z1) do N(p,{2.7,1.4},t-1) end
  N(o.coda or (o.salto and {{-14,0,20},{-23,0,24},{-31,0,23},{-37,0,27}} or {{-14,0,19},{-20,1,12},{-18,2,5}}),{2.4,1.1})
  U(-3,0,17.5,14,5.2,5.8); U(7,0,18,8.5,5.8,7.2)
  for _,p in ipairs(z2) do N(p,{3.1,1.5}) end
  local q=o.testa or 0; N({{11,0,20},{16,0,25+q*0.6},{19,0,28+q}},{5,3.6}); U(21,0,29+q,5,4.1,4.2,-10); N({{23,0,28.4+q},{30.5,0,26+q}},{2.9,1.4})
  for _,e in ipairs{-2.4,2.6} do g[#g+1]=A.foglia(at(18.5,e,32+q),at(o.salto and 11 or 15.5,e*1.5,o.salto and 37+q or 39+q),2.3*s*1.2,m..(e>0 and 3 or 2),{solo=true}) end
  local X,Y=A.P(table.unpack(at(30.8,0,26.4+q))); g[#g+1]=string.format('\\path[fill=p1] (%.1f,%.1f) circle (%.1f);',X,Y,1.35*s)
  A.item(o.d or x+y+z,table.concat(g)); return at end
A.stelle(50,640,300); A.luna(536,96,32,{fase=0.3}); A.nuvola(120,92,1)
local sd,r0=3,212; A.isola(r0,r0,{fondo=100,seme=sd})
local function E(a,k) a=a*pi/180; local c,s=abs(cos(a)),abs(sin(a)); local r=r0*(k or 1)*(c^2.6+s^2.6)^(-1/2.6)*(1+0.05*sin(3*a+sd)+0.035*sin(7*a+sd*2.3)+0.02*sin(13*a+sd*5)); return {r*cos(a),r*sin(a),0} end
-- the Rasā: it has drawn back from its banks, so as not to be leapt over
local function g(X,Y) local a,b=G(X,Y); return {a,b,0} end
local function fiume(a0,a1,b0,b1,q,tinta,d) local P={} for i=0,8 do P[#P+1]=E(a0+(a1-a0)*i/8) end for _,p in ipairs(A.liscia({E(a1),g(232+q,430),g(262+q,350),g(292+q*0.7,280),E(b0)},6)) do P[#P+1]=p end for i=0,4 do P[#P+1]=E(b0+(b1-b0)*i/4) end for _,p in ipairs(A.liscia({E(b1),g(352-q*0.7,280),g(372-q,350),g(402-q,430),E(a0)},6)) do P[#P+1]=p end A.item(d,A.pezzo(P,tinta,tinta=='c2' and 'ciano' or 'c3',1.1)) end
fiume(20,68,214,235,0,'c1',-9.1e5); fiume(27,61,218,231,15,'c2',-9e5)
do local t,e={}, {} for i=0,10 do local p=E(27+34*i/10); local X,Y=A.P(p[1],p[2],0); e[#e+1]={X,Y}; t[#t+1]={X,Y} end for i=11,1,-1 do t[#t+1]={e[i][1],e[i][2]+40+4*sin(i*2.2)} end A.item(-8.9e5,A.pezzo(t,'c2','ciano',0.9)); for i=2,10 do A.item(-8.8e5,string.format('\\path[draw=c%d,line width=1.1,line cap=round,opacity=0.85] (%.1f,%.1f) -- (%.1f,%.1f);',4+i%2,e[i][1],e[i][2]+4+(i%3)*5,e[i][1],e[i][2]+16+5*(i%4))) end end
for i=0,15 do local u=(i*0.381)%1; local Y=262+i*15; local w=(Y-200)*0.16; local X=320+(u-0.5)*2*w; A.item(-8e5,string.format('\\path[draw=c5,line width=1,line cap=round,opacity=0.85] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-9,Y,X-3,Y-4,X+3,Y+4,X+9,Y)) end
A.prato(200,200,44,{seme=4,no={{0,0,70},{70,70,80},{130,130,90},{-80,-80,50},{100,-90,70}}})
-- this bank, with Indra who sends her, and the other, where the world ends
local x,y=G(104,318); A.albero(x,y,0,2.3,{storto=6}); x,y=G(176,300); A.cespo(x,y,0,1.6,'c4')
x,y=G(132,392); A.persona{x=x,y=y,s=1.95,dir=-45,veste='c',t=0.5,capo='corona',tp=1.8,fascia='e',dx={15,4,42},sx={6,-5,26}}
x,y=G(520,306); A.monte(x,y,0,66,138,{seme=5,n=9}); x,y=G(440,284); A.monte(x,y,0,36,64,{seme=2,n=8})
x,y=G(520,372); A.sasso(x,y,0,20); x,y=G(480,420); A.sasso(x,y,0,9); x,y=G(556,350); A.sasso(x,y,0,12)
-- Saramā in the air
x,y=G(312,392); cagna{x=x,y=y,z=104,s=3.3,dir=-45,salto=true,su=6,m='e',t=1,d=900}
A.flush(); A.fine()
