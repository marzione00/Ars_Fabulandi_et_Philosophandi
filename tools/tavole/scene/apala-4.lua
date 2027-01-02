-- 640 550
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,392
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
local function f(...) return string.format(...) end
A.stelle(44,640,250); A.raw('\\begin{scope}[shift={(0,-48)}]')
A.isola(208,208,{fondo=110,seme=10})
-- a hoop that stands across the way, with the hole in the middle left open
local function cerchio(x,y,z,r) local t={} for i=0,40 do local u=i*pi/20; local X,Y=A.P(x,y+r*cos(u),z+r*sin(u)); t[#t+1]={X,Y} end return t end
local function ruota(x,y,R,h,n,d) local z=R; local function anello(r,w,a,b,c) local s='' for _,q in ipairs{{-5,w+2.4,'linea'},{-5,w+1,a},{0,w+2.4,'linea'},{0,w,b},{1.5,w*0.35,c}} do s=s..f('\\path[draw=%s,line width=%.1f] %s;',q[3],q[2],A.tikzpath(cerchio(x+q[1],y,z,r),true)) end return s end
  local s=anello(R,11,'e1','e3','e5'); for k=0,n-1 do local u=k*2*pi/n+0.2; local a={x,y+h*cos(u),z+h*sin(u)}; local b={x,y+R*cos(u),z+R*sin(u)}; s=s..f('\\path[draw=linea,line width=7,line cap=round] %s;\\path[draw=e4,line width=5,line cap=round] %s;',A.tikzpath{a,b},A.tikzpath{a,b}) end A.item(d,s..anello(h,8,'e2','e4','chiaro')) end
-- the way she goes, through the three
local function gr(x,y) local X,Y=A.P(x,y,0); return {X,Y} end
A.item(-9e5,A.pezzo({gr(-178,-18),gr(50,-18),gr(170,-58),gr(182,-16),gr(70,26),gr(-178,26)},'p4','linea',0.8))
ruota(-146,4,78,32,8,-100); ruota(-60,4,60,28,6,0)
-- the yoke, on its two posts
for _,k in ipairs{-44,44} do A.box(20-5,k+4-5,0,10,10,92,'p',{dz=k<0 and -30 or 60}) end
local yx,yy=20,4; A.nastro({{yx,yy-64,84},{yx,yy-46,92},{yx,yy-24,104},{yx,yy,96},{yx,yy+24,104},{yx,yy+46,92},{yx,yy+64,84}},7.5,'e',{t=0.4,d=150})
for _,k in ipairs{-25,25} do A.nastro({{yx,yy+k,98},{yx,yy+k*1.05,60},{yx,yy+k*0.5,30},{yx,yy,24}},3.2,'e',{t=1,d=k<0 and 20 or 145}) end
-- Apālā comes out with a skin of the colour of the sun
local x,y=154,-32; local X,Y=A.P(x,y,96)
for k=0,27 do local u=k*pi/14; local r0,r1=78,(k%2==0) and 108 or 93; A.item(200,f('\\path[draw=accento,line width=%.1f,line cap=round,opacity=0.9] (%.1f,%.1f) -- (%.1f,%.1f);',k%2==0 and 2 or 1.3,X+r0*cos(u),Y+r0*sin(u),X+r1*cos(u),Y+r1*sin(u))) end
A.item(201,f('\\path[fill=e1,draw=accento,line width=1.2] (%.1f,%.1f) circle (70);\\path[fill=e2] (%.1f,%.1f) circle (55);',X,Y,X,Y))
A.persona{x=x,y=y,s=3.2,dir=-15,veste='e',t=1.9,capo='lunghi',chioma='e',tc=-2.2,pelle='e',tp=2,fascia='c',dx={10,9,37},sx={13,-8,42},d=320}
-- Indra beside the yoke
x,y=G(572,352); A.persona{x=x,y=y,s=2.1,dir=150,veste='e',t=0,capo='corona',tp=1.6,fascia='c',dx={10,5,30},sx={12,-5,44},d=250}
-- the first skin: a porcupine
local function T(t) A.item(500,t) end
local X,Y=112,420; for k=0,24 do local u=(-96+(k%13)*8.6)*pi/180; local L=34+(k*7)%9; local a,b=X+4+(k%5)*2+(k>12 and 5 or 0),Y-3+(k>12 and 3 or 0); local c,d=a+L*cos(u),b+L*sin(u)*0.86; T(f('\\path[draw=linea,line width=3,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);\\path[draw=grigio,line width=1.8,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);\\path[draw=chiaro,line width=1.8,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);',a,b,c,d,a,b,c,d,a+(c-a)*0.7,b+(d-b)*0.7,c,d)) end
for _,q in ipairs{{-12,13},{2,15},{14,13}} do T(A.nastro({{X+q[1],Y+4},{X+q[1]-2,Y+q[2]}},3,'p',{solo=true,t=1,curva=false})) end
T(A.nastro({{X+16,Y+1},{X,Y},{X-14,Y+1},{X-26,Y+5},{X-35,Y+9}},function(u) return 11*(1-u)^0.5+2 end,'p',{solo=true,t=1.4})); T(f('\\path[fill=p1] (%.1f,%.1f) circle (2.2) (%.1f,%.1f) circle (1.9);',X-20,Y+1,X-37,Y+9))
-- the second: a monitor lizard
X,Y=196,466; for _,q in ipairs{{{-22,2},{-30,10},{-40,10}},{{18,2},{26,12},{18,18}},{{-18,0},{-10,-13},{-18,-18}},{{22,-2},{34,-12},{44,-10}}} do local t={} for i,v in ipairs(q) do t[i]={X+v[1],Y+v[2]} end T(A.nastro(t,function(u) return 4-1.8*u end,'e',{solo=true,t=0.2})) end
T(f('\\path[draw=ciano,line width=1.3,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f);',X-56,Y+8,X-68,Y+11,X-74,Y+9,X-68,Y+11,X-73,Y+15))
T(A.nastro({{X+84,Y-10},{X+66,Y-22},{X+44,Y-12},{X+20,Y+2},{X-4,Y},{X-24,Y-1},{X-40,Y+3},{X-56,Y+8}},function(u) return u<0.5 and 1+u*16 or u<0.66 and 9 or 9-(u-0.66)*16 end,'e',{solo=true,t=0.9})); for k=0,4 do T(f('\\path[fill=e2] (%.1f,%.1f) ellipse (2.6 and 1.7);',X+28-k*13,Y-3+(k%2)*3)) end T(f('\\path[fill=p1] (%.1f,%.1f) circle (1.9);',X-46,Y+1))
-- the third: a chameleon on a twig
X,Y=292,508; T(A.nastro({{X+44,Y+16},{X+20,Y+8},{X-10,Y+10},{X-44,Y+2},{X-60,Y-8}},function(u) return 3.6-2*u end,'p',{solo=true,t=1.8}))
local sp={} for i=0,22 do local u=i*0.42; local r=15-i*0.6; sp[i+1]={X+36+r*cos(u-2.2),Y-2+r*sin(u-2.2)} end table.insert(sp,1,{X+12,Y-14}); T(A.nastro(sp,function(u) return 4.6-3.2*u end,'c',{solo=true,t=0.8,curva=false}))
for _,q in ipairs{{-16,-4},{10,-4}} do T(A.nastro({{X+q[1],Y-10},{X+q[1]-6,Y-3},{X+q[1]-2,Y+7}},function(u) return 3.4-1.2*u end,'c',{solo=true,t=0.4})) end
T(A.nastro({{X+18,Y-12},{X+4,Y-19},{X-12,Y-18},{X-24,Y-15}},function(u) return 7+5*sin(pi*u)^0.8 end,'c',{solo=true,t=1})); T(f('\\path[fill=c4,draw=linea,line width=0.8,line join=round] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',X-22,Y-27,X-16,Y-42,X-38,Y-26,X-52,Y-15,X-46,Y-9)..f('\\path[fill=c5,draw=linea,line width=0.8] (%.1f,%.1f) circle (5);\\path[fill=p1] (%.1f,%.1f) circle (1.8);',X-33,Y-19,X-35,Y-19))
-- barley comes up in the field
for k=0,17 do local X=k<13 and 352+(k*37)%92 or 520+(k*23)%62; local Y=k<13 and 526-(X-352)*0.2+((k*13)%5)*4-8 or 462-(X-520)*0.5+((k*13)%5)*3; local h=30+(k*7)%12; local b=((k*5)%7-3)*1.2; A.item(600+Y,f('\\path[draw=e3,line width=1.6,line cap=round] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);\\path[draw=e5,line width=0.8,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f);\\path[fill=e5,draw=linea,line width=0.5] (%.1f,%.1f) ellipse (3 and 7.5);',X,Y,X,Y-h*0.6,X+b,Y-h,X+b,Y-h-4,X+b-6,Y-h-19,X+b,Y-h-4,X+b+6,Y-h-19,X+b,Y-h-4,X+b+1,Y-h-22,X+b,Y-h-4)) end
A.flush(); A.raw('\\end{scope}'); A.fine()
