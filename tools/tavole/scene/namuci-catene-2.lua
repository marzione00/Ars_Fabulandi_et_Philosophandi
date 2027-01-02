-- 640 556
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,370
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.nuvola(330,60,0.9); A.nuvola(520,120,1); A.nuvola(70,80,0.6)
A.isola(206,204,{fondo=92,seme=35})
-- a chain between two points of space, link by link
local function catena(p,q,sag,r,d) local X1,Y1=A.P(p[1],p[2],p[3]); local X2,Y2=A.P(q[1],q[2],q[3]); local L=math.sqrt((X2-X1)^2+(Y2-Y1)^2)+sag*0.9; local n=math.max(3,math.floor(L/(r*1.45))); local g='' local function pt(u) return X1+(X2-X1)*u,Y1+(Y2-Y1)*u+4*sag*u*(1-u) end
  for i=0,n-1 do local u=(i+0.5)/n; local X,Y=pt(u); local Xa,Ya=pt(u-0.01); local Xb,Yb=pt(u+0.01); local a=math.atan(Yb-Ya,Xb-Xa)*180/pi; g=g..string.format('\\path[draw=%s,line width=%.1f,rotate around={%.0f:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',i%2==0 and 'c5' or 'c4',r*0.36,a,X,Y,X,Y,r,i%2==0 and r*0.62 or r*0.2) end A.item(d,g) end
-- the slope: a mountain in terraces, and the water that comes down
A.monte(-118,-52,0,112,262,{neve=true,seme=13,n=10,d=-500}); A.monte(-30,-160,0,54,90,{seme=6,n=8,d=-510}); A.monte(-178,64,0,36,58,{seme=8,n=7,d=-480})
local c={{262,118},{270,160},{246,196},{268,232},{240,272},{262,312},{318,338},{330,378},{262,408},{214,436},{206,478}}
local function spl(l,n) local o={} for i=1,#l-1 do local a,b,c2,d=l[math.max(1,i-1)],l[i],l[i+1],l[math.min(#l,i+2)]; for k=0,n-1 do local t=k/n; local q={} for j=1,2 do q[j]=0.5*(2*b[j]+(c2[j]-a[j])*t+(2*a[j]-5*b[j]+4*c2[j]-d[j])*t*t+(3*b[j]-a[j]-3*c2[j]+d[j])*t^3) end o[#o+1]=q end end o[#o+1]=l[#l]; return o end
local p=spl(c,6); local n=#p; local L,R={}, {} for i=1,n do local u=(i-1)/(n-1); local w=3+30*u^1.25; L[i]={p[i][1]-w,p[i][2]}; R[i]={p[i][1]+w,p[i][2]} end
-- width across the run, flattened on the ground
for i=1,n do local a,b=p[math.max(1,i-1)],p[math.min(n,i+1)]; local dx,dy=b[1]-a[1],b[2]-a[2]; local m=math.sqrt(dx*dx+dy*dy); local w=3.5+24*((i-1)/(n-1))^1.15; L[i]={p[i][1]-dy/m*w,p[i][2]+dx/m*w*0.62}; R[i]={p[i][1]+dy/m*w,p[i][2]-dx/m*w*0.62} end
local g={} for _,q in ipairs(L) do g[#g+1]=q end for i=n,1,-1 do g[#g+1]=R[i] end A.item(-470,'\\path[fill=c3,draw=c5,line width=1,line join=round] '..A.tikzpath(g,true)..';')
for k,f in ipairs{-0.45,0.05,0.5} do local o={} for i=3+k*2,n do o[#o+1]={p[i][1]+(R[i][1]-p[i][1])*f,p[i][2]+(R[i][2]-p[i][2])*f} end A.item(-469,'\\path[draw=c5,line width=1,opacity=0.85,dash pattern=on '..(14+5*k)..'pt off '..(6+2*k)..'pt] '..A.tikzpath(o)..';') end
local a,b=L[n],R[n]; if a[1]>b[1] then a,b=b,a end A.item(-468,string.format('\\path[fill=c3,draw=c5,line width=1] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',a[1],a[2],b[1],b[2],b[1]+2,b[2]+66,a[1]-2,a[2]+66)); for i=1,4 do local X=a[1]+(b[1]-a[1])*i/5; A.item(-467,string.format('\\path[draw=c5,line width=1,opacity=0.8] (%.1f,%.1f) -- (%.1f,%.1f);',X,a[2]+6,X,a[2]+40+(i*13)%20)) end
-- Namuci shows it with his bound hand
local x,y=terra(414,428); local at=A.persona{x=x,y=y,s=2.7,dir=172,veste='e',t=0.5,capo='capelli',chioma='p',tc=-1,posa='seduto',dx={12,5,29},sx={17,-4,41}}
local px,py=terra(516,424); A.tornio(px,py,0,{{9,0},{8,4},{6.5,8},{6.5,62},{9,66},{9,72},{0,75}},'p',{t=1.1,orli={1,5,6}}); local h1,h2=at(12,5,8.5),at(17,-4,20.5); catena({px,py,54},at(3,8,9),20,6,x+y+120); catena(at(3,8,9),h1,7,5.4,x+y+121); catena(h1,h2,12,5.4,x+y+122)
-- Indra waits
x,y=terra(446,318); A.persona{x=x,y=y,s=1.9,dir=118,veste='c',t=0.5,capo='corona',dx={6,6,24},sx={8,-5,27},fascia='e'}
A.cedro(112,-116,0,1.6); A.cedro(142,-84,0,1.25); A.cespo(70,140,0,1.3)
A.prato(190,190,30,{no={{-60,-30,120},{20,40,60},{-20,120,70},{130,40,70},{60,-80,50},{-60,140,60}},seme=9})
A.flush(); A.fine()
