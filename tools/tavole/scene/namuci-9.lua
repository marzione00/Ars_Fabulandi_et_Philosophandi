-- 640 580
local A=ars; A.cx,A.cy=320,330; local f=string.format
A.luna(530,92,26,{fase=0.3}); A.stelle(30,640,200)
A.isola(212,212,{fondo=88,seme=31}); A.acqua({{-62,-218},{-40,-170},{-6,-122},{34,-84},{74,-52},{112,-8},{150,44},{176,92},{186,134},{420,-100},{260,-540},{100,-380}},{curva=false}); A.onde(170,-150,110,14,{keep=function(a,b) return a-b>170 end})
A.prato(195,195,34,{seme=31,no={{-10,40,110},{130,-100,120}}}); A.sasso(-150,-40,0,13); A.sasso(-172,0,0,9)
-- the fugitive
A.persona{x=78,y=96,s=2.5,dir='+x',veste='c',t=0.9,capo='corona',fascia='e',dx={6,9,54},sx={6,-9,54}}
-- the track of the head, and the head at his shoulders
do local g={} for i=0,16 do local x=-170+i*14; g[#g+1]={x,40+18*math.sin(i*0.55)+i*2,0.4} end A.item(-5e5,'\\path[draw=p1,line width=7,line cap=round,opacity=0.55] '..A.tikzpath(g)..';') end
for i=0,3 do local X,Y=A.P(-140+i*26,50+i*5,14); A.item(-50+i*20,f('\\path[draw=accento,line width=1,opacity=%.2f] (%.1f,%.1f) arc[start angle=200,end angle=330,radius=15];',0.3+0.15*i,X-12,Y)) end
local hx,hy=-34,76; A.palla(hx,hy,20,20,'p',{t=1.3}); A.palla(hx-7,hy-2,28,18,'e',{t=-1.4,d=hx+hy+40}); A.tornio(hx-2,hy-1,36,{{17.5,0},{18.5,5}},'e',{t=1.6,orli={1,2},d=hx+hy+41}); for _,k in ipairs{-1,1} do A.nastro({{hx-2,hy+k*14,42},{hx-4,hy+k*23,53},{hx,hy+k*19,65}},function(u) return 3-2.4*u end,'p',{t=3,d=hx+hy+42+k}) end
-- its voice
do local X,Y=A.P(-8,84,24); for k=1,3 do A.item(120,f('\\path[draw=stella,line width=1.2,opacity=%.2f] (%.1f,%.1f) arc[start angle=-40,end angle=30,radius=%d];',1-0.22*k,X+4+k*9,Y+2+k*3,10+k*6)) end end
A.flush(); A.fine()
