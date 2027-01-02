-- 640 588
local A=ars; A.cx,A.cy=320,396; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(60,640,360)
-- light round the god
for k=0,4 do A.raw(f('\\path[draw=ciano,line width=0.8,opacity=%.2f] (432,214) circle (%d);',0.55-0.08*k,92+24*k)) end
for i=0,47 do local a=i*pi/24; local r1=(i%2==0) and 188 or 170; A.raw(f('\\path[draw=ciano,line width=0.9,line cap=round,opacity=0.35] (%.1f,%.1f) -- (%.1f,%.1f);',432+100*cos(a),214+100*sin(a),432+r1*cos(a),214+r1*sin(a))) end
A.isola(208,208,{fondo=90,seme=12})
-- the hermitage, and the path that leads to it
do local t={} local P={{356,566},{318,520},{250,470},{230,410},{170,372},{126,352}} local L={} for i,p in ipairs(P) do local x,y=G(p[1],p[2]); L[i]={x,y,0.2} end L=A.liscia(L,8); local a,b={}, {} for i,p in ipairs(L) do local w=11-5*i/#L; local X,Y=A.P(p[1],p[2],0.2); a[i]={X-w,Y+w*0.4}; b[i]={X+w,Y-w*0.4} end for i=#b,1,-1 do a[#a+1]=b[i] end A.item(-8e5,A.pezzo(a,'p4')) end
local hx,hy=G(108,334); A.capanna(hx,hy,0,1.9,{luce=true,porta=40}); local tx,ty=G(200,290); A.albero(tx,ty,0,1.9,{storto=4,t=-1.2}); local qx,qy=G(44,372); A.cedro(qx,qy,0,1.5,{t=-1.2})
A.prato(195,195,38,{no={{-81,-142,14},{0,0,70},{80,0,90},{100,-60,80},{40,-40,60},{40,90,60},{hx,hy,50}}})
-- Indra, seen through the jackal: every path of the figure is pale
local ix,iy=G(432,470); local vera=A.item; A.item=function(d,s) vera(d,(s:gsub('\\path%[','\\path[opacity=0.5,'))) end
local it=A.persona{x=ix,y=iy,s=4.9,dir=130,veste='c',t=0.9,pelle='c',capo='corona',oro='c',chioma='c',tc=0,fascia='c',dx={10,11,50},sx={8,-12,24},d=-300}
A.nastro({it(8,11,41),it(13,11,52),it(18,11,63)},function(u) return 7*(0.55+2.4*math.abs(math.abs(u-0.5)-0.3)) end,'c',{t=2.4,d=-290,curva=false}); A.item=vera
-- the jackal, and Kāśyapa with joined hands
local jx,jy=G(428,520); A.sciacallo{x=jx,y=jy,s=3.9,dir=145,t=0.2,d=300}
local kx,ky=G(226,516); A.persona{x=kx,y=ky,s=3.3,dir=-35,veste='c',t=0.4,capo='crocchia',posa='ginocchio',fascia='e',dx={13,3,46},sx={13,-3,46},d=310}
A.flush(); A.fine()
