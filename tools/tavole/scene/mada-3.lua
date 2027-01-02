-- 640 524
local A=ars; A.cx,A.cy=320,322; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(44,640,300)
A.luna(320,112,58)
A.isola(204,204,{fondo=84,seme=8})
A.prato(190,190,44,{no={{0,0,110},{70,70,70},{110,-60,60},{-60,110,60}}})
A.albero(-150,20,0,1.9,{storto=-5}); A.albero(10,-150,0,2.0,{storto=5})
-- behind, Cyavana frees the arm of Indra
local ix,iy=G(362,306); A.persona{x=ix,y=iy,s=1.75,dir=135,veste='e',t=0.6,capo='corona',fascia='c',dx={13,5,34},sx={4,-8,22}}
local cx,cy=G(276,306); A.persona{x=cx,y=cy,s=1.75,dir=-45,veste='c',t=0.2,capo='crocchia',fascia='e',dx={19,4,34},sx={17,-4,37}}
-- the vessel of soma on its stool
local vx,vy=G(320,428); A.box(vx-24,vy-24,0,48,48,12,'e',{t=-1}); A.vaso(vx,vy,12,3.0,{m='c',t=0.3,pieno='c5'})
-- the twins, each the mirror of the other, drink
local function coppa(c,s,d) A.tornio(c[1],c[2],c[3],{{4.5*s,0},{2.6*s,3*s},{7.5*s,9*s},{9.5*s,18*s}},'e',{t=1.6,orli={1,4},d=d}); local g={} for w=0,354,12 do local u=w*pi/180; g[#g+1]={c[1]+9.5*s*cos(u),c[2]+9.5*s*sin(u),c[3]+18*s} end A.item(d+1,A.pezzo(g,'c5','linea',0.8)) end
for _,k in ipairs{-1,1} do local x,y=G(320+k*158,420); local at=A.persona{x=x,y=y,s=3.3,dir=k<0 and -45 or 135,veste='c',t=1.0,pelle='e',capo='tiara',fascia='e',dx={16,3,51},sx={14,-4,48}}
  coppa(at(16,1,49),1.15,x+y+110) end
A.flush(); A.fine()
