-- 640 640
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,478
A.nuvola(566,66,0.9); A.nuvola(58,210,0.8); A.nuvola(330,40,0.6)
A.isola(190,170,{fondo=80,seme=7}); A.prato(180,160,24,{no={{-60,60,120}}})
A.monte(-70,56,0,118,300,{seme=9,n=11,neve=true,d=-80}); A.monte(-130,-60,0,76,170,{seme=3,n=9,d=-300}); A.monte(40,-150,0,62,96,{seme=4,n=8,d=-250}); A.monte(-20,156,0,40,62,{seme=6,n=8,d=100})
for _,t in ipairs{{150,-64,1.35},{70,126,1.45},{128,44,1.6}} do A.albero(t[1],t[2],0,t[3],{m='e',t=0.2}) end
A.persona{x=-70,y=56,z=292,s=1.95,dir=-35,veste='c',t=0.5,capo='corona',dx={15,5,40},sx={15,-5,46},fascia='e',d=700}
-- the way he has fallen
for i,o in ipairs{{0,0},{16,-10},{-14,14}} do A.item(800,string.format('\\path[draw=accento,line width=%.1f,line cap=round,opacity=0.8,dash pattern=on 16pt off 9pt] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',2-0.3*i,262+o[1],118+o[2],330+o[1],112+o[2],396+o[1],140+o[2],424+o[1],204+o[2])) end
A.flush()
-- Śambara, head down, and his crown
local function giu(X,Y,a,f) A.raw(string.format('\\begin{scope}[rotate around={%d:(%d,%d)}]',a,X,Y)); f((X-320)/1.732,-(X-320)/1.732,A.cy-Y); A.flush(); A.raw('\\end{scope}') end
giu(440,296,152,function(x,y,z) A.persona{x=x,y=y,z=z-72,s=2.6,dir=50,veste='e',t=0.3,capo='capelli',dx={4,21,53},sx={4,-20,58},fascia='c'}
  local X,Y=A.P(x,y,z-72); A.item(900,string.format('\\path[fill=e1,draw=linea,line width=0.9] (%.1f,%.1f) ellipse (36.9 and 21.3);',X,Y)); for _,k in ipairs{-12,12} do A.nastro({{x+k*0.7,y-k*0.7,z-72},{x+k*0.8,y-k*0.8,z-94},{x+k*0.8+6,y-k*0.8+6,z-101}},function(u) return 7-2.4*u end,'p',{t=1.3,d=901+k*0.01}) end end)
giu(392,404,118,function(x,y,z) A.tornio(x,y,z-16,{{14,0},{15.4,5.7},{10.4,15.6},{5.7,24.7},{2.4,29},{4,33},{0,37}},'e',{t=1.6,orli={1,2}}) end)
-- forty leaves, as many as the autumns
local function caso(i,k) local v=math.sin(i*12.9898+k*78.233)*43758.5453; return v-math.floor(v) end
local messe={} local i=0; while #messe<40 do i=i+1; local X,Y=250+365*caso(i,1),140+350*caso(i,2); local ok=((X-440)^2/76^2+(Y-292)^2/128^2)>1 and not (Y>404 and X>480 and X<560) and not (Y<170 and X<300); for _,m in ipairs(messe) do if (X-m[1])^2+(Y-m[2])^2<32^2 then ok=false end end
  if ok then messe[#messe+1]={X,Y}; local a=caso(i,3)*6.28; local r=6.5+3.5*caso(i,4); local ux,uy=r*cos(a),r*sin(a); A.raw(string.format('\\path[fill=%s,draw=linea,line width=0.5] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',(#messe%3==0) and 'e4' or 'e5',X-ux,Y-uy,X-uy*0.8,Y+ux*0.8,X+ux,Y+uy,X+uy*0.8,Y-ux*0.8,X-ux,Y-uy)) end end
A.flush(); A.fine()
