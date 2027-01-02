-- 640 556
local A=ars; A.cx,A.cy=320,324; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
A.sole(108,92,36); A.nuvola(262,70,0.8); A.nuvola(566,58,0.6)
A.isola(212,212,{fondo=90,seme=11})
A.monte(-150,-150,0,62,104,{seme=2,n=9,d=-900}); A.monte(-185,-88,0,48,66,{seme=5,n=8,d=-890}); A.monte(-90,-186,0,46,58,{seme=8,n=8,d=-895})
-- the road crosses the plain from the lower left to the upper right
local function px(y) return 26+22*sin(y/70) end
local st={} for i=0,24 do local y=196-i*16.4; st[#st+1]={px(y)-(30-i*0.45),y,0.2} end for i=24,0,-1 do local y=196-i*16.2; st[#st+1]={px(y)+(30-i*0.45),y,0.2} end
A.item(-8e5,A.pezzo(st,'p4','linea',0.9))
for _,k in ipairs{-12,12} do local t={} for i=0,30 do local y=188-i*12; t[#t+1]={px(y)+k*(1-i*0.012),y,0.4} end A.item(-7.9e5,'\\path[draw=p2,line width=1.6,opacity=0.9] '..A.tikzpath(t)..';') end
A.prato(200,200,44,{seme=3,no={{26,130,44},{26,60,40},{26,0,40},{30,-60,38},{20,-130,38},{70,110,66}}})
-- the merchant's chariot is already far
local cx,cy=px(-112),-112; A.carro(cx,cy,0,1.0,'-y'); A.cavallo{x=cx,y=cy-58,s=0.95,dir='-y',corsa=true,t=0.7}
A.persona{x=cx,y=cy-2,z=15,s=1.0,dir='-y',veste='c',t=0.8,capo='turbante',chioma='e',fascia='e',dx={12,4,33},sx={12,-4,33},d=cx+cy+44}; A.palla(cx-4,cy+13,20,6,'e',{t=1.2,d=cx+cy+46}); A.palla(cx+9,cy+14,20,5,'p',{t=2,d=cx+cy+47})
-- the dust it raised
local function polvere(x,y,r,t) local X,Y=A.P(x,y,0); local c={{0,0,r},{-r*1.15,r*0.25,r*0.72},{r*1.15,r*0.2,r*0.78},{r*0.35,-r*0.7,r*0.66},{-r*0.6,-r*0.5,r*0.6}}; local u={} for _,q in ipairs(c) do u[#u+1]=f('(%.1f,%.1f) circle (%.1f)',X+q[1],Y-r*0.5+q[2],q[3]) end local p=table.concat(u,' '); A.item(x+y+10,'\\path[draw=linea,line width=2] '..p..';\\path[fill='..t..'] '..p..';'..f('\\path[draw=linea,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-r*0.6,Y-r*0.4,X-r*0.5,Y-r*1.1,X+r*0.5,Y-r*1.1,X+r*0.6,Y-r*0.3)) end
polvere(px(-74)-4,-74,8,'p5'); polvere(px(-50)+6,-50,11,'p5'); polvere(px(-22)-8,-20,13,'p4'); polvere(px(12)+12,12,15,'p4')
-- Kāśyapa sits where he fell; his staff and his water pot lie in the dust
local kx,ky=G(262,436); local at=A.persona{x=kx,y=ky,s=3.3,dir=28,veste='c',t=0.5,capo='crocchia',posa='seduto',fascia='e',dx={11,6,31},sx={4,-15,26}}
local a,b=G(372,392); local c,d=G(474,436); A.nastro({{a,b,3},{c,d,3}},2.3,'e',{t=0.3,curva=false})
local vx,vy=G(396,452); A.uovo(vx,vy,9,17,12,12,'e',{dir=-30,t=1.1}); A.nastro({{vx+13,vy-7,9},{vx+24,vy-13,9}},5,'e',{t=1.1,curva=false,d=vx+vy+12}); do local X,Y=A.P(vx+25,vy-14,9); A.item(vx+vy+13,f('\\path[fill=p1,draw=linea,line width=0.8] (%.1f,%.1f) ellipse (3.6 and 6);',X+4,Y-1)); A.item(-6e5,f('\\path[fill=c2,draw=c4,line width=0.9] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',X+2,Y+8,X+20,Y-4,X+62,Y+2,X+58,Y+16,X+50,Y+28,X+14,Y+24,X+2,Y+8)) end
local tx,ty=G(104,392); A.albero(tx,ty,0,2.3,{storto=5})
A.flush(); A.fine()
