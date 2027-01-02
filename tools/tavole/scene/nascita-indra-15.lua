-- 640 512
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,306
A.stelle(30,640,150); A.luna(566,66,24,{fase=0.6})
A.isola(214,206,{fondo=92,seme=41}); A.prato(196,190,34,{seme=12,no={{-124,30,80},{130,16,80},{0,10,80}}}); A.albero(40,-160,0,1.6,{storto=4}); A.sasso(20,150,0,8); A.cespo(40,146,0,1.6)
-- an enclosure: posts, two ropes, the opening towards the other
local function recinto(cx,cy,r,ap) A.item(-8e5,A.pezzo((function() local t={} for i=0,35 do local a=i*pi/18; t[#t+1]={cx+r*cos(a),cy+r*sin(a),0.4} end return t end)(),'p4','linea',0.8))
  local n=13; local P={} for i=0,n do local a=(ap+44+(272/n)*i)*pi/180; P[i]={cx+r*cos(a),cy+r*sin(a)} end
  for i=0,n do local p=P[i]; local d=p[1]+p[2]+4; A.nastro({{p[1],p[2],0},{p[1],p[2],26}},2.4,'p',{t=0.9,curva=false,d=d}); if i<n then local q=P[i+1]; for _,h in ipairs{11,21} do local X,Y=A.P(p[1],p[2],h); local U,V=A.P(q[1],q[2],h); A.item((d+q[1]+q[2]+4)/2+0.5,f('\\path[draw=tenue,line width=3] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);\\path[draw=linea,line width=1.4] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',X,Y,(X+U)/2,(Y+V)/2+3,U,V,X,Y,(X+U)/2,(Y+V)/2+3,U,V)) end end end end
recinto(-122,24,70,-14); recinto(128,0,70,176)
A.fuoco(-146,56,0,2); A.fuoco(146,-38,0,2)
-- the two singers raise their cups
local a=A.persona{x=-124,y=4,s=2.1,dir=0,veste='c',t=0.9,capo='turbante',chioma='e',fascia='e',dx={12,6,57},sx={12,-5,58}}; local p=a(13.5,0.5,58); A.ciotola(p[1],p[2],p[3],1.4,{pieno='c5',d=60})
local b=A.persona{x=130,y=18,s=2.1,dir=178,veste='p',t=0.9,capo='crocchia',chioma='e',barba='c',fascia='e',dx={12,6,57},sx={12,-5,58}}; local q=b(13.5,0.5,58); A.ciotola(q[1],q[2],q[3],1.4,{pieno='c5',d=230})
-- their songs meet in the middle
local function canto(X,Y,g,col) for k=1,4 do A.item(-50,f('\\path[draw=%s,line width=%.1f,line cap=round,opacity=%.2f] (%.1f,%.1f) ++(%d:%d) arc[start angle=%d,end angle=%d,radius=%d];',col,2-0.25*k,0.95-0.16*k,X,Y,g-24,16+14*k,g-24,g+24,16+14*k)) end end
do local X,Y=A.P(a(6,0,54)[1],a(6,0,54)[2],a(6,0,54)[3]); canto(X+14,Y,-4,'ciano'); local U,V=A.P(b(6,0,54)[1],b(6,0,54)[2],b(6,0,54)[3]); canto(U-14,V,184,'accento') end
-- Indra half way, the broken thongs still about him
local x,y,s=26,36,2.85; local at=A.persona{x=x,y=y,s=s,dir=12,veste='c',t=0.9,capo='corona',fascia='e',dx={14,6,42},sx={-11,-9,44},d=120}
for i,g in ipairs{96,112,128,146,164,186} do local a=g*pi/180; local function q(r,h,k) local b=a+(k or 0); return {x+r*s*cos(b),y+r*s*sin(b),h*s} end local L=20+((i*5)%9); A.nastro({q(8.4,28),q(10.6,16,0.06),q(13.2,3),q(L,0.4,0.04),q(L+8,0.4,-0.14),q(L+14,0.4,-0.04)},function(u) return 2.1-0.8*u end,'e',{t=i%2==0 and 2 or 0.8,d=(g<170) and 130+i or 112}) end
for i,r in ipairs{{-112,58,-84,64},{-104,76,-82,84}} do A.nastro({{r[1],r[2],1},{(r[1]+r[3])/2,(r[2]+r[4])/2+5,1},{r[3],r[4],1}},1.7,'e',{t=1.6,d=-100}) end
A.flush(); A.fine()
