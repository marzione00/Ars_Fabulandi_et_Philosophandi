-- 640 580
local A=ars; local pi,cos,sin,abs=math.pi,math.cos,math.sin,math.abs; A.cx,A.cy=320,380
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
A.stelle(64,640,300); A.luna(524,104,42)
A.isola(208,204,{fondo=110,seme=27})
-- the path, from the chariot up to the mountain
local C=A.liscia({{134,486},{180,460},{290,398},{392,374},{492,352},{486,314},{400,300},{322,300},{262,290}},8); local N=#C; local L,R={}, {}
for i,p in ipairs(C) do local a,b=C[math.max(1,i-1)],C[math.min(N,i+1)]; local dx,dy=b[1]-a[1],b[2]-a[2]; local n=math.sqrt(dx*dx+dy*dy); local w=(34-26*(i-1)/(N-1)); L[i]={p[1]-dy/n*w,p[2]+dx/n*w*0.62}; R[i]={p[1]+dy/n*w,p[2]-dx/n*w*0.62} end
local P={} for _,q in ipairs(L) do P[#P+1]=q end for i=N,1,-1 do P[#P+1]=R[i] end A.item(-9e5,A.pezzo(P,'p4','linea',0.9))
A.prato(190,190,44,{seme=5,no={{-30,110,80},{20,20,60},{100,-60,70},{0,-100,70},{-80,-80,50}}})
local function M(X,Y,r,h,s,d) local a,b=G(X,Y); A.monte(a,b,0,r,h,{seme=s,n=9,d=d}) end
M(330,246,50,96,2,-520); M(214,258,82,182,8,-500)
-- the cave, still shut
do local X,Y=238,300; local t={} for i=0,12 do local u=pi*i/12; t[#t+1]={X+25*cos(u),Y-8-32*sin(u)} end t[#t+1]={X-26,Y+2}; t[#t+1]={X+26,Y+2}; A.item(-300,A.pezzo(t,'accento','chiaro',1)); local a,b=G(X,Y-14); A.uovo(a,b,0,18,18,17.5,'p',{t=0.2,d=-299}) end
-- white drops on the path, between her and the wheels
for i=21,38 do local p=C[i]; if p then local r=6.2-0.09*i; local k=(i%2==0) and 1 or -1; A.item(-8e5,string.format('\\path[fill=chiaro,draw=linea,line width=0.9] (%.1f,%.1f) ellipse (%.1f and %.1f) (%.1f,%.1f) ellipse (%.1f and %.1f);',p[1]+k*4,p[2]+k*3,r,r*0.62,p[1]-k*r*2.4,p[2]+r*1.2,r*0.5,r*0.34)) end end
-- Saramā goes back, trembling
local x,y=G(486,350); cagna{x=x,y=y,s=1.9,dir=-62,m='e',t=1,d=300,testa=-7}
for k=-1,1,2 do for j=0,1 do local X=486+k*(50+j*7); A.item(301,string.format('\\path[draw=accento,line width=1.2,line cap=round,opacity=%.2f] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',0.9-0.35*j,X,300,X-4,305,X+4,309,X,314,X-4,319,X+4,323,X,328)) end end
-- Indra follows in his chariot
local s=2; x,y=G(168,468); A.carro(x,y,0,s,'-y'); local at=A.persona{x=x,y=y+4,z=15*s,s=2.15,dir='-y',veste='c',t=0.6,capo='corona',tp=1.8,fascia='e',dx={13,5,34},sx={13,-5,34},d=x+y+50}
local hx,hy=x,y-58*s; A.cavallo{x=hx,y=hy,s=2.2,dir='-y',corsa=true,t=0.7,d=hx+hy+40}
for _,l in ipairs{-5,5} do local a=at(13,l,34); local X,Y=A.P(a[1],a[2],a[3]); local X2,Y2=A.P(hx+l*0.4,hy-28*2.2,45*2.2); A.item(hx+hy+(l<0 and 39 or 41),string.format('\\path[draw=accento,line width=1] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X,Y,X+30,Y+8,X2-40,Y2+40,X2,Y2)) end
x,y=G(436,478); A.cedro(x,y,0,1.6); x,y=G(394,496); A.cedro(x,y,0,1.1); x,y=G(480,462); A.sasso(x,y,0,10)
A.flush(); A.fine()
