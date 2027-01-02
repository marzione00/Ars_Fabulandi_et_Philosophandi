-- 640 606
local A=ars; A.cx,A.cy=320,415; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.stelle(36,640,300); A.luna(84,92,30,{fase=0.4})
A.isola(208,208,{fondo=80,seme=6})
-- the forest all round
for i,t in ipairs{{564,330,2.1},{112,322,2.3}} do local x,y=G(t[1],t[2]); if i%2==0 then A.cedro(x,y,0,t[3],{t=-1.2}) else A.albero(x,y,0,t[3]*0.9,{t=-1.5,storto=3}) end end
-- the great tree and its long branch
local tx,ty=G(332,352)
A.nastro({{tx,ty,-2},{tx+10,ty-6,60},{tx-4,ty+4,130},{tx+2,ty,210}},function(u) return 22-13*u+10*math.max(0,0.15-u)*5 end,'e',{t=-1.4,d=-60})
for _,k in ipairs{{26,-6,-61},{-4,28,-59},{18,18,-58}} do A.nastro({{tx+k[1]*0.2,ty+k[2]*0.2,22},{tx+k[1]*0.7,ty+k[2]*0.7,4},{tx+k[1]*1.35,ty+k[2]*1.35,-3}},function(u) return 11-9*u end,'e',{t=-1.4,d=k[3],line=false}) end
A.nastro({{tx,ty,150},{tx+40,ty-36,176},{tx+96,ty-92,172},{tx+124,ty-120,186}},function(u) return 8.5-6.5*u end,'e',{t=-1.2,d=-58})
A.nastro({{tx,ty,160},{tx-40,ty+36,196},{tx-80,ty+76,206}},function(u) return 8-6*u end,'e',{t=-1.2,d=-61})
local X,Y=A.P(tx,ty,0)
A.chioma({{tx-70,ty+66,236,46},{tx-30,ty+26,262,50},{tx+14,ty-20,276,54},{tx-50,ty+44,206,36},{tx+2,ty+2,232,44},{tx+46,ty-50,250,42}},'c',{t=-1.0,d=-50})
for _,l in ipairs{{104,-100,178,-10,12},{120,-116,186,14,16},{70,-66,178,-8,-18},{128,-122,186,20,-6}} do A.foglia({tx+l[1],ty+l[2],l[3]},{tx+l[1]+l[4],ty+l[2]-l[4],l[3]+l[5]},5,'c3',{d=-49,nervo='c5'}) end
-- the golden bird in its light
local bx,by,bz=tx+84,ty-80,182; local BX,BY=A.P(bx,by,bz+26)
for k=1,4 do A.item(-48,f('\\path[draw=accento,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%d);',0.75-0.15*k,BX,BY,46+13*k)) end
A.uccello{x=bx,y=by,z=bz,s=3.1,dir='+y',cresta=true,t=1.9,d=40}
A.prato(195,195,32,{no={{30,30,120},{tx,ty,50}}})
-- the boys eat what has fallen
local function ragazzo(X,Y,s,dir,v,t,posa,dx,sx,capo) local x,y=G(X,Y); return A.persona{x=x,y=y,s=s,dir=dir,veste=v,t=t,capo=capo or 'crocchia',posa=posa,dx=dx,sx=sx,fascia=posa=='ritto' and 'p' or nil},x,y end
local at=ragazzo(186,470,2.2,-30,'c',0.5,'seduto',{13,4,40},{12,-5,28}); local p=at(15,4,20); A.palla(p[1],p[2],p[3],4.2,'e',{t=1.5,d=400})
local b2=ragazzo(328,520,2.3,-100,'e',0.3,'seduto',{11,7,31},{12,-5,29})
local b3=ragazzo(462,470,2.2,170,'c',0.9,'ginocchio',{15,5,24},{14,-4,26})
local b4=ragazzo(262,414,2.0,-20,'e',0.6,'ritto',{9,7,58},{6,-7,24})
-- peelings, scraps, fallen fruit, a bowl
local function buccia(X,Y,r,t) local x,y=G(X,Y); A.nastro({{x-r,y,1},{x,y+r*0.8,3},{x+r,y,1}},1.6,'e',{t=t,d=x+y}) end
buccia(392,486,9,1.4); buccia(260,488,8,0.6); buccia(410,520,7,1.8); buccia(236,520,7,1.2)
for _,q in ipairs{{374,470,5,'e'},{290,472,4,'c'},{420,494,4.5,'e'},{300,566,4,'e'},{396,552,4.5,'c'}} do local x,y=G(q[1],q[2]); A.palla(x,y,q[3],q[3],q[4],{t=1}) end
do local x,y=G(352,464); A.tornio(x,y,0,{{5,0},{12,5},{15,10}},'p',{t=1.6,orli={1,3}}); local g={} for w=0,354,12 do local u=w*pi/180; g[#g+1]={x+15*cos(u),y+15*sin(u),10} end A.item(x+y+12,A.pezzo(g,'e2','linea',0.8)) end
A.flush(); A.fine()
