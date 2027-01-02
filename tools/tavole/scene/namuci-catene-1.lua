-- 640 570
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,356
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.stelle(54,640,210); A.luna(320,92,46)
-- the sea without wind
A.raw('\\path[fill=c2] (320,378) ellipse (306 and 178); \\path[draw=ciano,line width=1,opacity=0.9] (320,378) ellipse (306 and 178); \\path[draw=ciano,line width=0.8,opacity=0.45] (320,378) ellipse (290 and 167);')
for i=0,17 do local Y=216+i*18.5; local w=306*math.sqrt(math.max(0,1-((Y-378)/178)^2))*0.86; local a=((i*53)%40)/40; local l=26+((i*31)%50); A.raw(string.format('\\path[draw=c4,line width=1,line cap=round,opacity=0.75] (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f);',320-w+w*0.55*a,Y,320-w+w*0.55*a+l,Y,320+w-w*0.5*a-l,Y+7,320+w-w*0.5*a,Y+7)) end
for i=0,6 do local w=44-4*i+((i*7)%5)*3; A.raw(string.format('\\path[draw=c5,line width=4,line cap=round,opacity=%.2f] (%.1f,%.1f) -- (%.1f,%.1f);',0.9-0.06*i,320-w/2+((i*11)%7)-3,212+i*9,320+w/2+((i*11)%7)-3,212+i*9)) end
-- a chain between two points of space, link by link
local function catena(p,q,sag,r,d) local X1,Y1=A.P(p[1],p[2],p[3]); local X2,Y2=A.P(q[1],q[2],q[3]); local L=math.sqrt((X2-X1)^2+(Y2-Y1)^2)+sag*0.9; local n=math.max(3,math.floor(L/(r*1.45))); local g='' local function pt(u) return X1+(X2-X1)*u,Y1+(Y2-Y1)*u+4*sag*u*(1-u) end
  for i=0,n-1 do local u=(i+0.5)/n; local X,Y=pt(u); local Xa,Ya=pt(u-0.01); local Xb,Yb=pt(u+0.01); local a=math.atan(Yb-Ya,Xb-Xa)*180/pi; g=g..string.format('\\path[draw=%s,line width=%.1f,rotate around={%.0f:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',i%2==0 and 'c5' or 'c4',r*0.36,a,X,Y,X,Y,r,i%2==0 and r*0.62 or r*0.2) end A.item(d,g) end
-- the rock
A.isola(146,124,{fondo=22,seme=27,n=26}); for k=1,2 do A.item(-9.6e5-k,string.format('\\path[draw=c5,line width=1,opacity=%.2f] (320,%d) ellipse (%d and %d);',0.9-0.3*k,376+2*k,198+14*k,108+9*k)) end
local nx,ny=-34,30
A.tornio(-104,2,0,{{11,0},{10,5},{8,9},{8,104},{11,110},{11,118},{0,122}},'p',{t=1.1,orli={1,5,6}}); A.tornio(-12,-82,0,{{11,0},{10,5},{8,9},{8,104},{11,110},{11,118},{0,122}},'p',{t=1.1,orli={1,5,6}})
-- Namuci, seated, in chains
local at=A.persona{x=nx,y=ny,s=3.2,dir=45,veste='e',t=0.3,capo='capelli',chioma='p',tc=-1,posa='seduto',dx={11,10,28},sx={11,-10,28},d=40}
local h1,h2=at(11,10,7.5),at(11,-10,7.5)
catena({-104,2,92},h1,24,7,60); catena({-12,-82,92},h2,24,7,60); catena(h1,h2,13,6,61)
for _,h in ipairs{h1,h2} do local X,Y=A.P(h[1],h[2],h[3]); A.item(62,string.format('\\path[draw=c5,line width=3.4] (%.1f,%.1f) ellipse (7 and 4.4);',X,Y)) end
-- Indra asks his question
A.persona{x=112,y=-34,s=2.5,dir=158,veste='c',t=0.7,capo='corona',dx={14,5,42},sx={5,-7,24},fascia='e',d=150}
A.sasso(40,100,0,8); A.sasso(54,92,0,5)
A.flush(); A.fine()
