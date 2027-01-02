-- 640 600
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,388
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(46,640,300); A.disco(206,176,146,{op=0.34}); A.disco(206,176,104,{op=0.6})
A.isola(200,196,{fondo=110,seme=7})
A.prato(190,190,30,{seme=5,no={{40,-10,90},{70,100,70}}})
-- a bare tree, a pot on a small fire, the god alone
local tx,ty=G(540,346); local function T(f,g,u) return {tx+f,ty+g,u} end
local function ramo(p,w) A.nastro(p,function(u) return w*(1-0.75*u) end,'p',{t=0.9,d=-130}) end
ramo({T(0,0,0),T(4,-3,46),T(-2,4,94),T(6,-4,152)},12); ramo({T(2,0,58),T(-18,20,94),T(-22,28,136)},6); ramo({T(0,2,84),T(16,-18,114),T(20,-26,152)},5.5); ramo({T(-14,16,86),T(-32,38,104),T(-48,50,110)},3.4); ramo({T(2,0,126),T(-12,10,156),T(-14,10,178)},3.4)
local s=4.1; local x,y=G(418,438)
A.persona{x=x,y=y,s=s,dir='+y',veste='c',t=-0.2,capo='corona',posa='seduto',tp=1.8,d=300,sx={14,-7,52},dx={11,7,27},fascia='e'}
local fx,fy=G(236,484); A.fuoco(fx,fy,0,2.6)
for k=0,2 do local a=(k*120+75)*pi/180; A.nastro({{fx+36*cos(a),fy+36*sin(a),0},{fx-1,fy-1,108}},2.4,'p',{t=1.6,curva=false,d=fx+fy+(k==0 and 160 or 20)}) end
A.tornio(fx,fy,44,{{8,0},{20,7},{24,18},{17,30},{20,34}},'c',{t=0.2,orli={5},d=fx+fy+130})
for k,q in ipairs{{-6,0},{5,-10},{-2,-24}} do local X,Y=A.P(fx,fy,92); A.item(fx+fy+131,string.format('\\path[draw=grigio,line width=1.1,line cap=round,opacity=%.2f] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',0.75-0.15*k,X+q[1],Y+q[2],X+q[1]-7,Y+q[2]-7,X+q[1]+7,Y+q[2]-12,X+q[1],Y+q[2]-20)) end
-- the falcon brings down the sweet drink
local bx,by=G(196,250); local at=A.uccello{x=bx,y=by,z=66,s=4.1,dir='+x',ali=true,m='e',t=1.2,zampe=false,d=800}
for _,l in ipairs{-2,2} do A.nastro({at(1,l,4),at(3,l,-3),at(5,l*1.3,-7)},3.4,'p',{t=2,d=799}) end
local c=at(5,0,-15); A.tornio(c[1],c[2],c[3],{{5,0},{7,2},{15,10},{19,22},{20,26}},'e',{t=1,orli={1,5},d=801}); local X,Y=A.P(c[1],c[2],c[3]+26); A.item(802,string.format('\\path[fill=c5,draw=chiaro,line width=0.9] (%.1f,%.1f) ellipse (%.1f and %.1f);',X,Y,20*1.2247,20*0.7071))
for k=0,2 do local a,b=X+27+k*17,Y+10+k*24; A.item(803,string.format('\\path[fill=c5,draw=ciano,line width=0.9] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',a,b,a+2,b+5,a+5,b+8,a,b+13,a-5,b+8,a-2,b+5)) end
A.flush(); A.fine()
