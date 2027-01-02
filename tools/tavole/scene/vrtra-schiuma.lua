-- 640 600
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,330
-- the half sun on the line of the sea
A.stelle(26,640,120); local hx,hy=430,214
for i=0,12 do local a=pi+i*pi/12; A.raw(string.format('\\path[draw=accento,line width=1.2,line cap=round,opacity=0.75] (%.1f,%.1f) -- (%.1f,%.1f);',hx+72*cos(a),hy+72*sin(a),hx+(92+(i%2)*18)*cos(a),hy+(92+(i%2)*18)*sin(a))) end
A.raw(string.format('\\path[fill=e5,draw=accento,line width=1.1] (%.1f,%.1f) arc (180:360:62) -- cycle;',hx-62,hy))
-- the sea, a slab, and the beach upon it
local B=196; local function h(x,y) return 5*sin(x*0.045+y*0.03)+3*sin(y*0.06-x*0.02) end
A.box(-B,-B,-60,2*B,2*B,58,'c',{dz=-9e5,left='c1',right='c2',top='c2',line='c4'})
for k=0,13 do local p={} for i=0,40 do local t=-B+2*B*i/40; local c=-B+12+k*28; p[#p+1]={t,c,h(t,c)*0.5} end A.item(-8.9e5+k,'\\path[draw=c4,line width=0.9,opacity=0.75] '..A.tikzpath(p)..';') end
local sp={{-B,60}} for i=0,20 do local t=-B+2*B*i/20; sp[#sp+1]={t,26+20*sin(t*0.021+1)+8*sin(t*0.06)} end sp[#sp+1]={B,B}; sp[#sp+1]={-B,B}; local q={} for i,v in ipairs(sp) do q[i]={v[1],v[2],1} end table.remove(q,1)
A.item(-8e5,A.pezzo(q,'p3','linea',1)); A.item(-7.9e5,A.pezzo({{-B,B,1},{B,B,1},{B,B,-60},{-B,B,-60}},'p2','linea',0.9)); local qb=26+20*sin(B*0.021+1)+8*sin(B*0.06); A.item(-7.9e5,A.pezzo({{B,qb,1},{B,B,1},{B,B,-60},{B,qb,-60}},'p4','linea',0.9))
A.prato(150,40,16,{y=140,seme=3})
-- the hill of foam on the water's edge
local l={} for i=1,26 do local a,b=-30+((i*47)%150),-10-((i*29)%70); l[#l+1]={a,b,4+((i*13)%34)*math.max(0.2,1-math.abs(a-45)/110),9+(i%5)*3} end A.chioma(l,'c',{t=2.2,line='ciano',d=-60})
for i=0,22 do local t=-180+i*16; local y=30+20*sin(t*0.021+1)+8*sin(t*0.06); A.uovo(t,y,2,7+(i%3)*2,5,3,'c',{t=2.4,line='ciano',w=0.5,d=-7e5+i}) end
-- Indra with a handful of it
local at=A.persona{x=76,y=70,s=2.3,dir='-x',veste='e',t=0.3,capo='corona',oro='e',dx={12,5,52},sx={13,-6,44},fascia='c',d=300}
local c=at(14,2,52); local m={} for i=0,6 do m[#m+1]={c[1]+6*cos(i),c[2]+6*sin(i),c[3]+5+3*sin(i*2),6+(i%3)*2} end A.chioma(m,'c',{t=2.6,line='ciano',d=310}); A.folgore({c[1]+6,c[2],c[3]-2},{c[1]-14,c[2]-2,c[3]+26},3.2,312)
-- Vṛtra, who walks on ahead and sees nothing
A.serpente({{-178,150,7},{-150,110,8},{-120,138,9},{-92,100,10},{-66,126,10},{-44,86,12},{-40,64,34},{-52,58,62},{-70,62,80}},{w=11,m='c',cappuccio=2.3,t=-0.3,d=200,pezzi=8})
A.flush(); A.fine()
