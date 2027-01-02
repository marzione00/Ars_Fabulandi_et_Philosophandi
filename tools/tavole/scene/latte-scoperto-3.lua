-- 640 556
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,362
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.sole(452,82,40); A.nuvola(96,84,0.8); A.nuvola(250,60,0.5)
A.isola(208,206,{fondo=92,seme=23})
A.capanna(-122,-40,0,2.3,{porta=30})
local function grani(cx,cy,n,r,d) local t='' for i=0,n-1 do local a=i*2.39996; local q=r*math.sqrt((i+0.5)/n)*(0.8+0.4*sin(i*3.1)); local X,Y=A.P(cx+q*cos(a),cy+q*sin(a),0.4); t=t..string.format('(%.1f,%.1f) ellipse (2.6 and 1.6) ',X,Y) end A.item(d,'\\path[fill=e5] '..t..';') end
-- the jar without its lid, and the milk on the ground
local jx,jy=terra(446,456); local pz={} for i=0,40 do local a=i*pi/20; local r=46+8*sin(a*3)+6*sin(a*5+1); pz[#pz+1]={jx-2+r*cos(a),jy+26+r*sin(a),0.4} end A.item(-7.9e5,'\\path[fill=chiaro,draw=c5,line width=1] '..A.tikzpath(pz,true)..';')
A.vaso(jx,jy,0,4.7,{m='c',pieno='chiaro',t=0.1}); local s=4.7; local g={} for i=0,8 do local a=(70+i*5)*pi/180; g[#g+1]={jx+5*s*cos(a),jy+5*s*sin(a),18*s} end
local X,Y=A.P(jx+2,jy+28,18*s-2); A.item(jx+jy+12*s+0.5,string.format('\\path[fill=chiaro,draw=c5,line width=0.8] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',X-9,Y-3,X-10,Y+16,X-6,Y+36,X-2,Y+46,X+1,Y+50,X+4,Y+44,X+3,Y+34,X+3,Y+20,X+9,Y+12,X+10,Y-3))
A.uccello{x=jx-16,y=jy+18,z=18*s-1,s=2.1,dir=128,m='p',t=-0.6,d=jx+jy+200}
-- grain on the ground, a crow and two mice
grani(-20,128,60,46,-7.8e5); A.uccello{x=-44,y=146,s=1.9,dir=-50,m='p',t=-0.2}
local function topo(x,y,a) local h={cos(a),sin(a)}; A.nastro({{x-h[1]*8,y-h[2]*8,3},{x-h[1]*18+5,y-h[2]*18,1},{x-h[1]*27,y-h[2]*27+5,2}},1,'p',{t=2,d=x+y+5}); A.uovo(x,y,5,10,6,5.6,'p',{dir=a*180/pi,t=1.6,d=x+y+10}); A.uovo(x+h[1]*9,y+h[2]*9,5,5,3.6,3.6,'p',{dir=a*180/pi,t=1.8,d=x+y+11}); A.palla(x+h[1]*7,y+h[2]*7,9,2.4,'e',{t=1,d=x+y+12}) end
topo(26,140,2.7); topo(8,98,1.9)
-- the hoe, the bronze vessel on its side, the clothes
A.nastro({{66,178,3},{0,190,3}},2.6,'e',{t=0.6,curva=false,d=-100}); A.foglia({68,178,3},{82,152,2},13,'c5',{line='chiaro',d=-99})
A.uovo(92,112,13,21,15,14,'e',{dir=35,t=0.9,d=210}); local vx,vy=A.P(92+17,112+12,13); A.item(211,string.format('\\path[fill=e1,draw=accento,line width=1.1,rotate around={-62:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (13 and 6.5);',vx,vy,vx,vy))
local function panno(X,Y,c,k) A.item(-7.7e5,string.format('\\begin{scope}[shift={(%.1f,%.1f)},scale=%.2f]\\path[fill=%s,draw=linea,line width=0.8] (-34,2) .. controls (-26,-14) and (-10,-8) .. (0,-14) .. controls (14,-20) and (22,-8) .. (36,-8) .. controls (30,2) and (38,8) .. (22,12) .. controls (8,16) and (0,8) .. (-12,14) .. controls (-24,18) and (-28,8) .. (-34,2) -- cycle;\\path[draw=linea,line width=0.7] (-20,2) .. controls (-8,-4) and (0,6) .. (14,0) (-4,-8) .. controls (4,-4) and (12,-10) .. (24,-4);\\end{scope}',X,Y,k,c)) end
panno(268,418,'c3',1.0); panno(398,352,'e3',0.9)
-- the mistress walks through the midst of it
A.persona{x=34,y=22,s=2.6,dir=40,veste='e',t=0.3,capo='velo',chioma='c',tc=0,dx={8,8,24},sx={9,-7,25},fascia='p'}
-- the old man enters, the young remain seated
local at=A.persona{x=108,y=-108,s=1.85,dir=178,veste='p',t=1.4,capo='capelli',chioma='c',tc=2,dx={12,4,34},sx={5,-5,24},barba='c'}; A.nastro({at(13,4,46),at(14,4,0)},1.7,'e',{t=0.6,d=60,curva=false})
A.box(-44,-176,0,46,74,16,'p',{t=0.8,dz=-60}); A.persona{x=-22,y=-112,z=12,s=1.45,dir=18,veste='c',t=0.2,capo='capelli',posa='seduto',dx={13,4,40},sx={12,-5,29}}; A.persona{x=-22,y=-152,z=12,s=1.45,dir=30,veste='e',t=-0.2,capo='capelli',posa='seduto',dx={12,5,29},sx={7,-5,50}}
-- the tethered ox waits for grass
A.bue{x=-128,y=84,s=1.7,dir=-38,magro=true,testa=18,t=1.6}; A.tornio(-62,36,0,{{4,0},{3.4,38},{4,40},{0,41}},'e',{t=-0.4}); A.nastro({{-97,58,32},{-80,50,14},{-62,36,32}},1.2,'e',{t=1.5,d=90})
A.flush(); A.fine()
