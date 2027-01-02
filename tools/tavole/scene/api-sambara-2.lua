-- 640 568
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,390
A.disco(318,206,196,{op=0.5,tinta='e1',line='accento'})
A.isola(200,190,{fondo=100,seme=11}); A.prato(190,180,28,{no={{0,0,70},{-70,100,40},{100,-70,40},{120,30,30},{30,120,30}}})
-- the tree and the branch that bears the comb
A.nastro({{60,-190,-6},{44,-170,90},{30,-150,190},{-6,-100,262},{-40,-20,286},{-50,60,290}},function(u) return 21-15*u end,'e',{t=-1,d=-400})
A.nastro({{50,-178,60},{76,-190,130},{110,-190,180}},function(u) return 12-8*u end,'e',{t=-1,d=-401})
A.chioma({{40,-160,236,30},{72,-176,196,26},{8,-190,246,32},{56,-220,236,28},{-16,-150,262,26},{90,-200,208,22}},'c',{t=-0.2,line='c4',d=-300})
A.chioma({{-60,70,300,24},{-40,100,290,22},{-76,40,318,20},{-30,60,322,20}},'c',{t=-0.2,line='c4',d=-300})
-- the comb
local hx,hy,R=318,142,13.5; local function esa(X,Y,r) local p={} for k=0,5 do local a=pi/6+k*pi/3; p[#p+1]={X+r*cos(a),Y+r*sin(a)} end return p end
local celle={} local wd={[0]=7,8,9,8,7,6,5,3} for riga=0,7 do local n=wd[riga]; for c=0,n-1 do celle[#celle+1]={hx+(c-(n-1)/2)*R*sqrt(3),hy-52+riga*R*1.5,riga,c} end end
do local g={} for _,c in ipairs(celle) do for _,p in ipairs(esa(c[1],c[2],R*1.35)) do g[#g+1]={p[1]-7,p[2]+5} end end A.item(0,A.pezzo(A.hull(g),'e1','linea',1)) end
do local tutte,vuote,piene,luci='','','','' for i,c in ipairs(celle) do local pieno=c[3]<3 or (c[3]<6 and (c[4]*5+c[3]*3)%7<5) or (c[3]==7 and c[4]==1); tutte=tutte..A.tikzpath(esa(c[1],c[2],R),true)..' '; local q=A.tikzpath(esa(c[1],c[2],R*0.7),true)..' '; if pieno then piene=piene..q; luci=luci..string.format('(%.1f,%.1f) ellipse (2.6 and 1.6) ',c[1]-3,c[2]-4) else vuote=vuote..q end end
  A.item(1,'\\path[fill=e3,draw=e1,line width=1.2] '..tutte..';\\path[fill=e1] '..vuote..';\\path[fill=e5] '..piene..';\\path[fill=chiaro,opacity=0.55] '..luci..';') end
-- Śambara awake beneath it, with the bowl
local s=2.5; A.persona{x=16,y=16,s=s,dir=45,veste='c',t=0.2,capo='corona',posa='seduto',dx={12,5,30},sx={12,-5,30},fascia='e',d=60}
A.tornio(16+11.5*s,16+11.5*s,10*s,{{2*s,0},{4.6*s,2*s},{5.6*s,4.6*s}},'e',{t=0.8,orli={1,3},d=90}); do local X,Y=A.P(16+11.5*s,16+11.5*s,14.6*s); A.item(91,string.format('\\path[fill=e5,draw=accento,line width=0.7] (%.1f,%.1f) ellipse (%.1f and %.1f);',X,Y,5.2*s*1.2,5.2*s*0.66)) end
-- the learned, who speak
local sag={{-62,114,-30,'p'},{114,-62,120,'e'},{38,148,-50,'e'},{148,38,140,'p'}}
for i,g in ipairs(sag) do A.persona{x=g[1],y=g[2],s=1.8,dir=g[3],veste=g[4],t=g[4]=='p' and 1 or 0.2,capo='crocchia',posa='seduto',dx={11,5,36},sx={12,-5,29},barba='p'} end
-- the bees, to and fro
local function ape(X,Y,a,k) A.item(900,string.format('\\begin{scope}[shift={(%.1f,%.1f)},rotate=%.0f,scale=%.2f]\\path[fill=c5,draw=ciano,line width=0.6,opacity=0.85] (-1,-6) ellipse (4 and 7) (5,-6) ellipse (3.4 and 6);\\path[fill=e5,draw=e1,line width=0.7] (0,2) ellipse (9 and 5.4);\\path[draw=e1,line width=2] (-4,-2.4) -- (-4,6.4) (0,-3) -- (0,7);\\path[fill=e1] (8,1.6) circle (3.6);\\end{scope}',X,Y,a,k)) end
local function volo(x0,y0,x1,y1,b) local p={} for i=0,24 do local u=i/24; p[#p+1]={x0+(x1-x0)*u+b*sin(pi*u),y0+(y1-y0)*u-12*sin(3*pi*u)} end A.item(890,'\\path[draw=accento,line width=1.1,dash pattern=on 1pt off 5pt,line cap=round,opacity=0.9] '..A.tikzpath(p)..';'); return function(u) local i=math.floor(u*24)+1; local a,c=p[i],p[math.min(25,i+1)]; return a[1],a[2],math.deg(math.atan(c[2]-a[2],c[1]-a[1])) end end
local f1=volo(176,338,246,170,-50); local f2=volo(466,336,392,170,50); local f3=volo(238,404,262,222,-34); local f4=volo(410,404,376,222,40)
for _,v in ipairs{{f1,0.3},{f1,0.72},{f2,0.2},{f2,0.62},{f3,0.5},{f4,0.5}} do local X,Y,a=v[1](v[2]); local rov=math.abs(a)>90; ape(X,Y,a,1.05) end
ape(284,120,20,1); ape(350,176,200,1); ape(330,98,160,0.9)
A.flush(); A.fine()
