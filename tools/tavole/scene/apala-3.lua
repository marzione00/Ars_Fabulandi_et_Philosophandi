-- 640 580
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,380
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
-- her skin is rough like a lizard's: scales run over the dress
local function squame(at,x,y,s,d,col) local R={{0,11.8},{14,9.6},{26,7.6},{31,8},{37,9.3},{41,9}}; local t={} for k=0,8 do local u=3+k*4.4; local r=9 for i=1,#R-1 do if u>=R[i][1] and u<=R[i+1][1] then r=R[i][2]+(R[i+1][2]-R[i][2])*(u-R[i][1])/(R[i+1][1]-R[i][1]) end end
    for j=0,6 do local w=(-28+(j+(k%2)*0.5)*22)*math.pi/180; if w<2.2 then local X,Y=A.P(x+r*s*math.cos(w),y+r*s*math.sin(w),s*u); local q=1.7*s*math.max(0.4,math.cos(w-math.pi/4)); t[#t+1]=string.format('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f)',X-q,Y,X-q*0.7,Y+1.7*s,X+q*0.7,Y+1.7*s,X+q,Y) end end end
  A.item(d,'\\path[draw='..(col or 'c5')..',line width=0.9,line cap=round,opacity=0.7] '..table.concat(t,' ')..';') end
A.stelle(60,640,290); A.sole(104,110,28)
A.isola(208,208,{fondo=110,seme=10})
-- the field where nothing grows: furrows, cracks, dry stubs
local function gr(x,y) local X,Y=A.P(x,y,0); return {X,Y} end
local fx,fy,fw,fh=-44,20,186,142; A.item(-9e5,A.pezzo({gr(fx,fy),gr(fx+fw,fy),gr(fx+fw,fy+fh),gr(fx,fy+fh)},'p2','linea',1.1))
for i=1,8 do local b=fy+fh*i/9; A.item(-8.9e5,'\\path[draw=p4,line width=2.4,line cap=round] '..A.tikzpath{gr(fx+7,b),gr(fx+fw-7,b)}..';') end
for k=0,8 do local a,b=fx+14+(k*67)%(fw-34),fy+12+(k*43)%(fh-30); local p={} for i=0,5 do p[i+1]=gr(a+i*5+((i*7+k*3)%5)*1.6,b+((i*11+k*5)%7)*3) end A.item(-8.8e5,'\\path[draw=p1,line width=2] '..A.tikzpath(p)..';') end
for k=0,17 do local a,b=fx+10+(k*53)%(fw-20),fy+fh*((k%8)+1)/9; local X,Y=A.P(a,b,0); A.item(-8.7e5,string.format('\\path[draw=linea,line width=1.3,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f);',X,Y,X+(k%3)-1,Y-7,X+(k%2==0 and 5 or -5),Y-9-(k%3))) end
A.prato(200,200,30,{seme=2,no={{60,100,120},{-20,-30,60},{100,-60,60}}})
local x,y=G(150,286); A.capanna(x,y,0,2.1,{porta=35,luce=true})
-- the bald father sits on the edge of his field
x,y=G(206,410); A.persona{x=x,y=y,s=2.9,dir=30,veste='p',t=1.1,capo='rasato',posa='seduto',tp=2,fascia='e',dx={9,4,42},sx={12,-5,29},d=300}
-- Apālā names what must grow; the god listens
local s=3.1; x,y=G(352,330); local at=A.persona{x=x,y=y,s=s,dir=-10,veste='c',t=-0.1,capo='lunghi',tp=1.8,sx={13,-5,46},d=200}; squame(at,x,y,s,201)
A.nastro({at(0,6.4,38),at(1,13,37.5),at(4,21,41)},function(u) return s*(2.5-0.9*u) end,'p',{t=1.8,d=207})
x,y=G(498,354); A.persona{x=x,y=y,s=3.1,dir=130,veste='e',t=0.6,capo='corona',tp=1.8,fascia='c',dx={10,6,30},sx={11,-5,40},d=210}
A.flush(); A.fine()
