-- 640 650
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,452
A.stelle(70,640,330)
-- the Moon: a great crescent, and Soma seated in it
local MX,MY,MR=434,176,134
for k=4,1,-1 do A.raw(string.format('\\path[draw=ciano,line width=0.8,opacity=%.2f] (%d,%d) circle (%.1f);',0.5-0.1*k,MX,MY,MR+11*k)) end
A.raw(string.format('\\path[fill=c2,opacity=0.55] (%d,%d) circle (%d);',MX,MY,MR))
do local p={} local r,dx,dy=116,-10,-34; for i=0,360,4 do local a=i*pi/180; local X,Y=MX+MR*cos(a),MY+MR*sin(a); if (X-MX-dx)^2+(Y-MY-dy)^2>=r*r then p[#p+1]={X,Y,a=(i-76)%360} end end table.sort(p,function(a,b) return ((a.a+180)%360)<((b.a+180)%360) end)
  local q={} for i=0,360,4 do local a=i*pi/180; local X,Y=MX+dx+r*cos(a),MY+dy+r*sin(a); if (X-MX)^2+(Y-MY)^2<=MR*MR then q[#q+1]={X,Y,a=(i-76+180)%360} end end table.sort(q,function(a,b) return a.a>b.a end); for _,v in ipairs(q) do p[#p+1]=v end
  local t={} for i,v in ipairs(p) do t[i]={v[1],v[2]} end A.raw('\\path[fill=c5,draw=chiaro,line width=1,line join=round] '..A.tikzpath(t,true)..';') end
for _,c in ipairs{{404,286,9},{470,290,6},{510,262,11},{356,270,5},{540,220,6},{438,298,4}} do A.raw(string.format('\\path[fill=c4,opacity=0.8] (%d,%d) circle (%d);',c[1],c[2],c[3])) end
do local X,Y=426,266; local k=(Y-A.cy); A.persona{x=(X-320)/0.866/2,y=-(X-320)/0.866/2,z=A.cy-Y,s=2.35,dir=96,veste='e',t=0.6,capo='tiara',posa='seduto',dx={14,5,42},sx={12,-5,29},fascia='c',d=-2e6} end
-- the earth
A.isola(196,176,{fondo=90,seme=12}); A.prato(186,166,34,{no={{-60,70,110},{90,-20,60},{120,80,50},{20,110,40}}})
A.monte(-62,62,0,104,236,{seme=5,n=10,d=-60}); A.monte(-150,10,0,50,96,{seme=2,n=8,d=-200}); A.monte(-90,150,0,40,70,{seme=8,n=8,d=-20})
A.persona{x=-62,y=62,z=228,s=1.8,dir=-20,veste='c',t=0.4,capo='corona',dx={13,6,54},sx={12,-6,52},fascia='e',d=800}
-- the one who goes to study far away, and the hole that swallows the snake
local via={{52,128},{84,86},{96,40},{104,0},{128,-60},{126,-112}}; do local p={} for i=0,40 do local u=i/40*5; local k=math.min(4,math.floor(u)); local v=u-k; local a,b=via[k+1],via[k+2]; p[#p+1]={a[1]+(b[1]-a[1])*v,a[2]+(b[2]-a[2])*v,0.3} end A.item(-7.9e5,'\\path[draw=p5,line width=7,line cap=round,line join=round,opacity=0.6,dash pattern=on 9pt off 11pt] '..A.tikzpath(p)..';') end
A.capanna(18,120,0,1.15,{luce=true,porta=20}); A.capanna(120,-140,0,1.15,{luce=true,porta=100})
local at=A.persona{x=112,y=-22,s=1.55,dir='-y',veste='c',t=0.3,capo='crocchia',dx={10,6,40},fascia='e'}
A.nastro({at(10,7,0),at(10,7,58)},1.5,'e',{t=0.4,d=300,curva=false}); A.palla(at(-7,7,40)[1],at(-7,7,40)[2],at(-7,7,40)[3],8,'e',{t=0.4,d=301})
do local X,Y=A.P(140,96,0); A.item(-7e5,string.format('\\path[fill=p1,draw=linea,line width=1.1] (%.1f,%.1f) ellipse (17 and 9);',X,Y)) end
A.nastro({{140,96,-3},{138,92,13},{120,112,10},{104,126,4},{124,142,3},{100,158,2},{84,150,2}},function(u) return 7*(1-0.8*u^1.5) end,'c',{t=0.3,d=420})
A.flush(); A.fine()
