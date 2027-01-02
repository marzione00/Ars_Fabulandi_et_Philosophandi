-- 640 512
local A=ars; A.cx,A.cy=320,318; local pi,cos,sin=math.pi,math.cos,math.sin
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(16,640,120); A.sole(112,118,34); A.nuvola(540,86,0.9); A.nuvola(250,60,0.6)
A.isola(205,205,{fondo=90,seme=5})
A.monte(-170,-40,0,44,80,{seme=3,n=8,d=-400}); A.monte(-150,-90,0,40,58,{seme=6,n=8,d=-390})
-- the ground prepared for the sacrifice: a pavilion of four posts with its roof of straw, garlands between the posts
local function palo(x,y,h) A.tornio(x,y,0,{{3.4,0},{2.8,h}},'e',{t=-0.6,d=x+y-60}) end
local P={{-150,-20},{-20,-150}}
for _,p in ipairs{{-128,8},{-64,-64},{8,-128}} do palo(p[1],p[2],150) end
for k=0,1 do local a=({{-128,8},{-64,-64}})[k+1]; local b=({{-64,-64},{8,-128}})[k+1]
  local g={} for i=0,8 do local u=i/8; g[i+1]={a[1]+(b[1]-a[1])*u,a[2]+(b[2]-a[2])*u,146-26*math.sin(pi*u)} end A.nastro(g,1,'c',{t=0.6,d=-110})
  for i=1,7 do local p=g[i+1]; A.foglia(p,{p[1],p[2],p[3]-15},4,i%2==0 and 'e4' or 'c4',{d=-109}) end end
A.prato(195,195,40,{no={{0,0,110},{120,60,40}}})
-- the altar with its fire
local fx,fy=G(322,456); A.box(fx-32,fy-32,0,64,64,10,'e',{t=-1}); A.box(fx-24,fy-24,10,48,48,7,'p',{t=1}); A.fuoco(fx,fy,17,2.5)
-- Cyavana lifts the cup, Indra stops his hand
local cx,cy=G(248,380); local cat=A.persona{x=cx,y=cy,s=2.75,dir=-38,veste='c',t=0.3,capo='crocchia',chioma='e',fascia='e',dx={15,5,45},sx={14,-4,43},d=cx+cy+40}
local c=cat(17,1,44); A.tornio(c[1],c[2],c[3],{{5,0},{3,4},{9,12},{12,24}},'e',{t=1.6,orli={1,4},d=900}); do local g={} for w=0,354,12 do local u=w*pi/180; g[#g+1]={c[1]+12*cos(u),c[2]+12*sin(u),c[3]+24} end A.item(901,A.pezzo(g,'c5','linea',0.8)) end
local ix,iy=G(396,374); A.persona{x=ix,y=iy,s=3.0,dir=135,veste='e',t=0.6,capo='corona',fascia='c',dx={25,5,40},sx={8,-9,22},d=ix+iy+45}
-- the twins wait apart; the king who prepared the ground
for k=0,1 do local x,y=G(106+56*k,346+12*k); A.persona{x=x,y=y,s=1.9,dir=-30,veste='c',t=1.3,pelle='e',capo='tiara',fascia='e',dx={8,4,31},sx={8,-4,31}} end
local sx,sy=G(532,362); A.trono(sx,sy,0,1.5,'+y'); A.persona{x=sx,y=sy,z=18,s=1.75,dir='+y',veste='p',t=1.4,capo='turbante',chioma='c',fascia='e',posa='seduto',dx={12,5,29},sx={12,-5,29},d=sx+sy+80}
A.flush(); A.fine()
