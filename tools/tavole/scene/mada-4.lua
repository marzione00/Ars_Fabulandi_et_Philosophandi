-- 640 600
local A=ars; A.cx,A.cy=320,350; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(64,640,600); A.luna(320,56,26,{fase=0.4})
local function terra(X,Y,r,sd,d) local x,y=G(X,Y); A.isola(r,r,{x=x,y=y,fondo=44,seme=sd,d=d}); A.prato(r,r,9,{x=x,y=y,seme=sd,no={{x,y,r*0.5}}}); return x,y end
local mx,my=terra(320,386,66,2,-2e5)
-- wine
local wx,wy=terra(124,214,80,3,-3e5); A.vaso(wx-12,wy-12,0,3.9,{m='e',t=0.5,pieno='e3'}); A.vaso(wx-48,wy+22,0,2.1,{m='p',t=1.2,pieno='e2'})
do local c={wx+40,wy+8,0}; A.tornio(c[1],c[2],0,{{7,0},{3.4,4},{10,12},{13,24}},'c',{t=1.0,orli={1,4}}); local g={} for w=0,354,12 do local u=w*pi/180; g[#g+1]={c[1]+13*cos(u),c[2]+13*sin(u),24} end A.item(c[1]+c[2]+40,A.pezzo(g,'e3','linea',0.8)) end
-- women
local dx,dy=terra(516,214,80,5,-3e5); local at=A.persona{x=dx,y=dy,s=2.5,dir=62,veste='c',t=0.6,capo='velo',chioma='e',fascia='e',dx={9,11,36},sx={6,-13,50}}; local q=at(8,-14,53); A.loto(q[1],q[2],q[3]-2,0.8)
-- dice
local ax,ay=terra(124,478,80,7,-1e5)
local function dado(x,y,z,a,su,dx,sx,d) local function F(c,t) A.item(d,A.pezzo(c,t,'linea',1.1)) end
  F({{x,y,z+a},{x+a,y,z+a},{x+a,y+a,z+a},{x,y+a,z+a}},'c5'); F({{x+a,y,z},{x+a,y+a,z},{x+a,y+a,z+a},{x+a,y,z+a}},'c4'); F({{x,y+a,z},{x+a,y+a,z},{x+a,y+a,z+a},{x,y+a,z+a}},'c3')
  local r=a*0.095; local L={[1]={{.5,.5}},[2]={{.27,.27},{.73,.73}},[3]={{.25,.25},{.5,.5},{.75,.75}},[4]={{.27,.27},{.73,.73},{.27,.73},{.73,.27}},[5]={{.25,.25},{.75,.75},{.25,.75},{.75,.25},{.5,.5}},[6]={{.27,.22},{.27,.5},{.27,.78},{.73,.22},{.73,.5},{.73,.78}}}
  local function punti(n,g) for _,p in ipairs(L[n]) do local t={} for i=0,15 do local u=i*pi/8; t[#t+1]=g(p[1]*a+r*cos(u),p[2]*a+r*sin(u)) end A.item(d+0.5,A.pezzo(t,'e1')) end end
  punti(su,function(u,v) return {x+u,y+v,z+a} end); punti(dx,function(u,v) return {x+a,y+u,z+v} end); punti(sx,function(u,v) return {x+u,y+a,z+v} end) end
dado(ax-62,ay-26,0,46,5,3,1,300); dado(ax+6,ay-4,0,46,4,6,2,310)
-- hunting
local hx,hy=terra(516,478,80,4,-1e5); A.cervo{x=hx+8,y=hy+24,s=2.0,dir='+y',corsa=true,t=0.9}; A.cespo(hx-52,hy+6,0,2); A.cespo(hx-30,hy-34,0,1.6,'c4')
local bt=A.persona{x=hx+12,y=hy-48,s=1.65,dir='+y',veste='c',t=0.7,capo='corona',fascia='e',dx={5,5,40},sx={15,-3,38}}; A.arco(bt(16,-2,38),1.7,'+y',hx+hy+20); A.nastro({bt(4,1,39),bt(25,1,38)},0.7,'p',{t=3,d=hx+hy+22,curva=false})
-- in the middle Cyavana sends the four parts to their places: a fang at the end of each stream of fire
A.persona{x=mx,y=my,s=2.9,dir=45,veste='c',t=0.3,capo='crocchia',fascia='e',dx={5,18,46},sx={5,-18,46},d=900}
local function zanna(a,b,q) local dx,dy=b[1]-a[1],b[2]-a[2]; local n=math.sqrt(dx*dx+dy*dy); local ux,uy=-dy/n,dx/n; local function lato(k) local t={} for i=0,12 do local u=i/12; local o=q*sin(pi*u*0.5)^2*(-1)+q*u*1.6+k*15*(1-u)^0.7; t[i+1]={a[1]+dx*u+ux*o,a[2]+dy*u+uy*o} end return t end
  local function unito(k0,k1) local t=lato(k0); local r=lato(k1); for i=#r,1,-1 do t[#t+1]=r[i] end return t end
  A.item(1200,A.pezzo(unito(-1,1),'p5','accento',1.1)); A.item(1201,A.pezzo(unito(-0.9,0),'p4')) end
local function scia(p) for k=-1,1 do local q={} for i,v in ipairs(p) do local u=(i-1)/(#p-1); q[i]={v[1]+k*9*u,v[2]+k*4*u} end q=A.liscia(q,6); A.item(1100,f('\\path[draw=%s,line width=%.1f,line cap=round,opacity=%.2f] ',k==0 and 'e5' or 'accento',k==0 and 2 or 1.1,k==0 and 0.9 or 0.7)..A.tikzpath(q)..';') end end
scia{{250,254},{232,190},{206,110},{160,62},{112,62}}; zanna({112,58},{110,136},6)
scia{{390,254},{396,210},{400,160},{412,112}}; zanna({410,112},{480,146},-8)
scia{{250,264},{206,258},{164,278},{136,318}}; zanna({136,314},{130,388},8)
scia{{390,264},{432,258},{470,272},{496,312}}; zanna({494,308},{504,380},-8)
A.flush(); A.fine()
