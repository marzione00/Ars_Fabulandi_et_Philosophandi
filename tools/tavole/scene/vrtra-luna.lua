-- 640 660
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,470
A.stelle(80,640,460)
-- the moon is a serpent that bites its way round
local X,Y,r=320,176,104; for k=4,1,-1 do A.raw(string.format('\\path[draw=ciano,line width=0.8,opacity=%.2f] (%d,%d) circle (%.1f);',0.62-0.11*k,X,Y,r+14+k*16)) end
A.raw(string.format('\\path[fill=c3,draw=ciano,line width=1] (%d,%d) circle (%.1f);',X,Y,r-4))
for _,c in ipairs{{-0.3,-0.25,0.2},{0.32,0.1,0.15},{-0.1,0.42,0.12},{0.12,-0.52,0.09}} do A.raw(string.format('\\path[fill=c4] (%.1f,%.1f) circle (%.1f);',X+c[1]*r,Y+c[2]*r,c[3]*r)) end
for j=0,11 do local p={} for i=0,8 do local a=(-60+(j+i/8)*27)*pi/180; p[#p+1]={X+r*cos(a),Y+r*sin(a)} end A.nastro(p,function(u) return math.min(11,2+(j+u)*3) end,'c',{curva=false,t=0.9,d=-1e7+j}) end
A.flush(); local a=(-60+12*27)*pi/180; local hx,hy=X+r*cos(a),Y+r*sin(a); A.raw(string.format('\\begin{scope}[shift={(%.1f,%.1f)},rotate=%.1f]\\path[fill=c4,draw=ciano,line width=1] (0,-20) .. controls (14,-16) and (24,-8) .. (30,4) .. controls (20,8) and (10,12) .. (0,20) .. controls (-14,10) and (-14,-10) .. (0,-20) -- cycle;\\path[fill=accento] (10,-3) circle (3);\\end{scope}',hx,hy,-60+12*27+90+8))
-- the earth, with those who are hungry
A.isola(186,186,{fondo=104,seme=9}); A.prato(174,174,46,{no={{0,20,64},{-100,20,46},{90,-60,54}}})
-- the other half goes down, a river of light towards the bellies
local function filo(x,y,z) local P={A.P(x,y,z)}; A.raw('') A.item(-9e5,string.format('\\path[draw=c5,line width=1.1,opacity=0.55,dash pattern=on 1.5 off 5,line cap=round] (%d,%d) .. controls (%d,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X,Y+r+16,X,Y+r+70,P[1],P[2]-80,P[1],P[2]-8)) end
A.capanna(-130,-60,0,1.5,{luce=true,porta=40}); A.albero(70,-140,0,1.8)
A.fuoco(6,26,0,1.6); A.tornio(6,26,20,{{8,0},{17,7},{18,13},{13,18}},'e',{t=-0.4,orli={1,4},d=60})
local g={{-58,24,'+x','e','velo'},{10,-38,'+y','p','capelli'},{62,40,'-x','c','crocchia'},{4,88,'-y','e','capelli'}}
for i,q in ipairs(g) do A.persona{x=q[1],y=q[2],s=i==4 and 1.25 or 1.7,dir=q[3],veste=q[4],t=0.6,capo=q[5],chioma=i==1 and 'c' or 'e',posa='seduto',dx={11,4,31},sx={11,-4,31}}; filo(q[1],q[2],40) end
A.bue{x=118,y=-40,s=1.35,dir='+y',testa=14}; filo(118,-40,44); A.sciacallo{x=-112,y=86,s=1.25,dir='+x'}; filo(-112,86,42)
A.flush(); A.fine()
